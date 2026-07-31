package com.xioay.Listeners;

import com.xioay.mapper.AddressMapper;
import com.xioay.mapper.BookMapper;
import com.xioay.mapper.OrderMapper;
import com.xioay.mapper.ShoppingCartMapper;
import com.xioay.pojo.*;
import com.xioay.util.JsonUtil;
import com.xioay.util.Snowflake;
import lombok.RequiredArgsConstructor;
import org.springframework.amqp.rabbit.annotation.Exchange;
import org.springframework.amqp.rabbit.annotation.Queue;
import org.springframework.amqp.rabbit.annotation.QueueBinding;
import org.springframework.amqp.rabbit.annotation.RabbitListener;
import org.springframework.beans.BeanUtils;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;

@Component
@RequiredArgsConstructor
public class OrderListener {
    private final OrderMapper orderMapper;
    private final ShoppingCartMapper shoppingCartMapper;
    private final StringRedisTemplate stringRedisTemplate;
    private final AddressMapper addressMapper;
    private final BookMapper bookMapper;

    @RabbitListener(bindings = @QueueBinding(
            value = @Queue(name = "direct.queueRegular"),
            exchange = @Exchange(name = "Order.direct"),
            key = {"regular"}
    ))
    public void Regular(Order order) {
        List<ShoppingCart> cartList = shoppingCartMapper.cartList(order.getUserId());
        //添加订单详情
        List<OrderDetail> orderDetList = new ArrayList<>();
        for (ShoppingCart cart : cartList) {
            OrderDetail detail = new OrderDetail();
            BeanUtils.copyProperties(cart, detail);
            detail.setOrderId(order.getId());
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
    }

    @RabbitListener(bindings = @QueueBinding(
            value = @Queue(name = "direct.queueSeckill"),
            exchange = @Exchange(name = "Order.direct"),
            key = {"seckill"}
    ))
    public void Seckill(SeckillBook seckillBook) {
        Address address = addressMapper.def(seckillBook.getUserId());
        Long orderId = Snowflake.nextId();
        Order order = new Order();
        Book book = bookMapper.getById(seckillBook.getBookId());
        order.setId(orderId);
        order.setUserId(seckillBook.getUserId());
        order.setTotalAmount(seckillBook.getSeckillPrice());
        order.setStatus(2);
        order.setOrderType(2);
        order.setConsignee(address.getConsignee());
        order.setPhone(address.getPhone());
        order.setPaymentMethod("wechat");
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
    }

}
