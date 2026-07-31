package com.xioay.service.Impl;

import com.xioay.mapper.AddressMapper;
import com.xioay.mapper.BookMapper;
import com.xioay.mapper.OrderMapper;
import com.xioay.mapper.ShoppingCartMapper;
import com.xioay.pojo.*;
import com.xioay.service.OrderService;
import com.xioay.util.JsonUtil;
import com.xioay.util.Snowflake;
import com.xioay.util.TLUtil;
import lombok.RequiredArgsConstructor;
import org.springframework.amqp.AmqpException;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.interceptor.TransactionAspectSupport;

import java.util.List;

@Service
@RequiredArgsConstructor
public class OrderServiceImpl implements OrderService {
    private final ShoppingCartMapper shoppingCartMapper;
    private final BookMapper bookMapper;
    private final OrderMapper orderMapper;
    private final RabbitTemplate rabbitTemplate;
    private final AddressMapper addressMapper;

    @Override
    @Transactional
    public Result checkout(Order order) {
        List<ShoppingCart> cartList = shoppingCartMapper.cartList(TLUtil.getId());
        if (cartList.isEmpty()) {
            return Result.error("购物车为空");
        }
        //扣减库存
        for (ShoppingCart c : cartList) {
            int rows = bookMapper.reStock(c);
            if (rows == 0) {
                // 手动回滚事务
                TransactionAspectSupport.currentTransactionStatus().setRollbackOnly();
                return Result.error("商品库存不足，下单失败");
            }
        }
        Long orderId = Snowflake.nextId();
        //创建订单
        Address address = addressMapper.getById(order.getAddressId());
        order.setId(orderId);
        order.setUserId(address.getUserId());
        order.setStatus(1);
        order.setTotalAmount(orderMapper.countAmount(TLUtil.getId()));
        order.setAddress(JsonUtil.AddressToStr(address));
        order.setConsignee(address.getConsignee());
        order.setPhone(address.getPhone());
        orderMapper.createOrder(order);
//        使用RabbitMQ异步处理添加订单详细页,清空购物车,清除缓存
        try {
            rabbitTemplate.convertAndSend("Order.direct", "regular", order);
        } catch (AmqpException e) {
            e.printStackTrace();
        }
        return Result.success("订单生成成功", order);
    }

    @Override
    public Result pay(Order order) {
        order.setStatus(2);
        orderMapper.setOrderStatus(order);
        return Result.success("订单支付成功");
    }

    @Override
    public Result query(OrderPage orderPage) {
        orderPage.setUser_id(TLUtil.getId());
        orderPage.setOffset((orderPage.getPage() - 1) * orderPage.getPageSize());
        List<OrderPage> list = orderMapper.query(orderPage);
        for (OrderPage o : list) {
            o.setItems(orderMapper.queryDet(o));
        }
        return Result.success("订单列表查询成功", new PageResult<>(list.size(), list));
    }

    @Override
    @Transactional
    public Result cancel(Order order) {
//      使用RabbitMQ设置订单状态并将订单详细页书籍库存异步归还
        rabbitTemplate.convertAndSend("Book.direct", "stock", order);
        return Result.success("订单取消成功");
    }
}
