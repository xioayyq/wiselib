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
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class SeckillServiceImpl implements SeckillService {
    private final SeckillMapper seckillMapper;
    private final BookMapper bookMapper;
    private final AddressMapper addressMapper;
    private final OrderMapper orderMapper;

    @Override
    public Result list() {
        //TODO使用redis缓存
        List<SeckillBook> seckillBookList = seckillMapper.list();
        for (SeckillBook sBook : seckillBookList) {
            Book book = bookMapper.getById(sBook.getBookId());
            sBook.setBook(book);
        }
        System.out.println(seckillBookList);
        return Result.success("获取秒杀列表成功", seckillBookList);
    }

    @Transactional
    @Override
    public Result buy(SeckillBook seckillBook) {
        seckillBook = seckillMapper.getById(seckillBook.getId());
        if (seckillBook.getStartTime().isAfter(LocalDate.now().atStartOfDay())) {
            return Result.error("秒杀活动尚未开始");
        }
        if (seckillBook.getEndTime().isBefore(LocalDate.now().atStartOfDay())) {
            return Result.error("秒杀活动已经结束");
        }
        if (seckillBook.getStock() <= 0) {
            return Result.error("库存不足");
        }
        //扣减库存
        int rows = seckillMapper.reStock(seckillBook.getId());
        if (rows == 0) {
            return Result.error("库存不足");
        }
        //创建订单直接使用默认地址进行下单
        Address address = addressMapper.def(TLUtil.getId());
        if (address == null) {
            return Result.error("先添加一个默认地址再来抢购吧");
        }
        Long orderId = Snowflake.nextId();
        Order order = new Order();
        BeanUtils.copyProperties(address, order);
        Book book = bookMapper.getById(seckillBook.getBookId());
        order.setId(orderId);
        order.setTotalAmount(seckillBook.getSeckillPrice());
        order.setStatus(2);
        order.setOrderType(2);
        //拼接地址
        order.setAddress(JsonUtil.AddressToStr(address));
        orderMapper.createOrder(order);
        //添加订单详情
        List<OrderDetail> orderDetList = new ArrayList<>();
        OrderDetail detail = new OrderDetail();
        detail.setOrderId(orderId);
        detail.setBookId(book.getId());
        detail.setTitle(book.getTitle());
        detail.setPrice(seckillBook.getSeckillPrice());
        detail.setQuantity(1);
        orderDetList.add(detail);
        orderMapper.addOrderDet(orderDetList);
        return Result.success("抢购成功");
    }

    @Override
    public Result stock(List<Long> bookIds) {
        //TODO使用redis缓存
        Map<Long,Integer> stock = new HashMap<>();
        for (Long id : bookIds){
            SeckillBook s = seckillMapper.getById(id);
            stock.put(id,s.getStock());
        }
        return Result.success("库存查询成功",stock);
    }
}
