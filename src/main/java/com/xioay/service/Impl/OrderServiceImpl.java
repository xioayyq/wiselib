package com.xioay.service.Impl;

import com.xioay.mapper.AddressMapper;
import com.xioay.mapper.BookMapper;
import com.xioay.mapper.OrderMapper;
import com.xioay.mapper.ShoppingCartMapper;
import com.xioay.pojo.*;
import com.xioay.service.OrderService;
import com.xioay.util.Snowflake;
import com.xioay.util.TLUtil;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.BeanUtils;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.interceptor.TransactionAspectSupport;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.StringJoiner;

@Service
@RequiredArgsConstructor
public class OrderServiceImpl implements OrderService {
    private final ShoppingCartMapper shoppingCartMapper;
    private final BookMapper bookMapper;
    private final OrderMapper orderMapper;
    private final AddressMapper addressMapper;
    private final StringRedisTemplate stringRedisTemplate;

    @Override
    @Transactional
    public Result checkout(Order order) {
        List<ShoppingCart> cartList = shoppingCartMapper.cartList(TLUtil.getId());
        if (cartList.isEmpty()) {
            return Result.error("购物车为空");
        }
        Long orderId = Snowflake.nextId();
        //扣减库存
        for (ShoppingCart c : cartList) {
            int rows = bookMapper.reStock(c);
            if (rows == 0) {
                // 手动回滚事务
                TransactionAspectSupport.currentTransactionStatus().setRollbackOnly();
                return Result.error("商品库存不足，下单失败");
            }
        }
        //创建订单
        Address address = addressMapper.getById(order.getAddressId());
        BeanUtils.copyProperties(address, order);
        order.setId(orderId);
        order.setOrderNum(orderId.toString());
        order.setTotalAmount(orderMapper.countAmount(TLUtil.getId()));
        order.setStatus(1);
        //拼接地址
        StringJoiner addressStr = new StringJoiner("-");
        addressStr.add(address.getProvince());
        addressStr.add(address.getCity());
        addressStr.add(address.getDistrict());
        addressStr.add(address.getDetail());
        order.setAddress(addressStr.toString());
        orderMapper.createOrder(order);
        //添加订单详情
        List<OrderDetail> orderDetList = new ArrayList<>();
        for (ShoppingCart cart : cartList) {
            OrderDetail detail = new OrderDetail();
            BeanUtils.copyProperties(cart, detail);
            detail.setOrderId(orderId);
            orderDetList.add(detail);
        }
        orderMapper.addOrderDet(orderDetList);
        //清空购物车
        shoppingCartMapper.del(cartList.getFirst());
        // 下单完成后，删除 Redis 图书缓存
        Set<String> keys = stringRedisTemplate.keys("cache:Book:List:*");
        if (keys != null && !keys.isEmpty()) {
            stringRedisTemplate.delete(keys);
        }
        return Result.success("订单生成成功", order);
    }

    @Override
    public Result pay(Order order) {
        order.setId(Long.parseLong(order.getOrderNum()));
        order.setStatus(2);
        orderMapper.setOrderStatus(order);
        return Result.success("订单支付成功");
    }

    @Override
    public Result query(OrderPage orderPage) {
        orderPage.setOffset((orderPage.getPage() - 1) * orderPage.getPageSize());
        List<OrderPage> list = orderMapper.query(orderPage);
        for (OrderPage o :list){
            o.setOrderNum(o.getId().toString());
            o.setItems(orderMapper.queryDet(o));
        }
        return Result.success("订单列表查询成功",new PageResult<>(list.size(),list));
    }

    @Override
    public Result cancel(Order order) {
        order.setId(Long.parseLong(order.getOrderNum()));
        order.setStatus(4);
        orderMapper.setOrderStatus(order);
        return Result.success("订单取消成功");
    }
}
