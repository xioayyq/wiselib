package com.xioay.service.Impl;

import com.xioay.mapper.AddressMapper;
import com.xioay.mapper.BookMapper;
import com.xioay.mapper.OrderMapper;
import com.xioay.mapper.SeckillMapper;
import com.xioay.pojo.*;
import com.xioay.service.SeckillService;
import com.xioay.util.JsonUtil;
import com.xioay.util.Snowflake;
import com.xioay.util.TLUtil;
import lombok.RequiredArgsConstructor;
import org.redisson.api.RLock;
import org.redisson.api.RedissonClient;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.beans.BeanUtils;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tools.jackson.core.type.TypeReference;

import java.time.LocalDate;
import java.util.*;
import java.util.concurrent.TimeUnit;

@Service
@RequiredArgsConstructor
public class SeckillServiceImpl implements SeckillService {
    private final SeckillMapper seckillMapper;
    private final BookMapper bookMapper;
    private final AddressMapper addressMapper;
    private final OrderMapper orderMapper;
    private final StringRedisTemplate stringRedisTemplate;
    private final RedissonClient redissonClient;
    private final RabbitTemplate rabbitTemplate;

    @Override
    public Result list() {
        String key = "cache:Seckill:List";
        String listStr = stringRedisTemplate.opsForValue().get(key);
        if (listStr != null) {
            List<SeckillBook> seckillBookList = JsonUtil.StrTOObj(listStr, new TypeReference<>() {
            });
            return Result.success("获取秒杀列表成功", seckillBookList);
        }
        List<SeckillBook> seckillBookList = seckillMapper.list();
        for (SeckillBook sBook : seckillBookList) {
            Book book = bookMapper.getById(sBook.getBookId());
            sBook.setBook(book);
        }
        listStr = JsonUtil.ObjToStr(seckillBookList);
        stringRedisTemplate.opsForValue().set(key, listStr, 1, TimeUnit.HOURS);
        return Result.success("获取秒杀列表成功", seckillBookList);
    }

    @Override
    public Result stock(List<Long> bookIds) {
        String key = "cache:Seckill:stock:";
        Map<Long, Integer> stockMap = new HashMap<>();
        for (Long id : bookIds) {
            String stockStr = stringRedisTemplate.opsForValue().get(key + id);
            if (stockStr != null) {
                stockMap.put(id, Integer.parseInt(stockStr));
                continue;
            }
            SeckillBook s = seckillMapper.getById(id);
            stringRedisTemplate.opsForValue().set(key + id, s.getStock().toString(), 1, TimeUnit.HOURS);
            stockMap.put(id, s.getStock());
        }
        return Result.success("库存查询成功", stockMap);
    }

    @Transactional
    @Override
    public Result buy(SeckillBook seckillBook) {
        String stockKey = "cache:Seckill:stock:";
        String listKey = "cache:Seckill:List";
        //先从redis获取秒杀商品的数据,获取失败,再从数据库中获取商品数据
        // (在商家端,将商品添加为秒杀商品时,直接进行秒杀商品的预热,将商品添加到redis中)
        String listStr = stringRedisTemplate.opsForValue().get(listKey);
        if (listStr == null) {
            seckillBook = seckillMapper.getById(seckillBook.getId());
            System.err.println("下单时访问数据库查询商品信息");
        } else {
            List<SeckillBook> seckillBookList = JsonUtil.StrTOObj(listStr, new TypeReference<>() {
            });
            for (SeckillBook s : seckillBookList) {
                if (s.getId().equals(seckillBook.getId())) {
                    seckillBook = s;
                    break;
                }
            }
        }
        if (seckillBook.getStartTime().isAfter(LocalDate.now().atStartOfDay())) {
            return Result.error("秒杀活动尚未开始");
        }
        if (seckillBook.getEndTime().isBefore(LocalDate.now().atStartOfDay())) {
            return Result.error("秒杀活动已经结束");
        }

        //新增一人一单实现,查订单表和订单明细表实现
        RLock uLock = redissonClient.getLock("lock:seckill:userid:" + TLUtil.getId()+":bookId:" + seckillBook.getId());
        try {
            boolean isULock = uLock.tryLock();
            if (!isULock) return Result.error("下单失败一个用户只能下一单");
            int orderNum = orderMapper.getSeckill(TLUtil.getId(), seckillBook.getId());
            if (orderNum > 0) return Result.error("下单失败一个用户只能下一单");

            //扣减库存,TODO暂未实现数据库库存的扣减,可以在B端添加秒杀商品时同时向RabbitMQ中添加延迟消息,redis数据时间应比秒杀商品的限时时间稍大,这样只需一条请求即可同步库存
            RLock sLock = redissonClient.getLock("lock:seckill:stock"+seckillBook.getId());
            try {
                boolean isSLock = sLock.tryLock(3, TimeUnit.SECONDS);
                if (!isSLock) {
                    return Result.error("服务器压力过大,请稍后再试");
                }
                int stock = Integer.parseInt(Objects.requireNonNull(stringRedisTemplate.opsForValue().get(stockKey + seckillBook.getId())));
                if (stock <= 0) {
                    return Result.error("库存不足");
                }
                //redis扣减库存
                stringRedisTemplate.opsForValue().increment(stockKey + seckillBook.getId(), -1);
            } catch (InterruptedException e) {
                throw new RuntimeException(e);
            } finally {
                if (sLock.isHeldByCurrentThread()) {
                    sLock.unlock();
                }
            }
            //创建订单直接使用默认地址进行下单
            Address address = addressMapper.def(TLUtil.getId());
            if (address == null) {
                stringRedisTemplate.opsForValue().increment(stockKey + seckillBook.getId(), 1);
                return Result.error("先添加一个默认地址再来抢购吧");
            }
            seckillBook.setUserId(TLUtil.getId());
            rabbitTemplate.convertAndSend("Order.direct","seckill", seckillBook);
            return Result.success("抢购成功");
        } finally {
            if (uLock.isHeldByCurrentThread()) {
                uLock.unlock();
            }
        }
    }
}
