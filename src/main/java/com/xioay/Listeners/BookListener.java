package com.xioay.Listeners;

import com.xioay.mapper.BookMapper;
import com.xioay.mapper.OrderMapper;
import com.xioay.pojo.Order;
import com.xioay.pojo.OrderDetail;
import com.xioay.pojo.OrderPage;
import com.xioay.pojo.ShoppingCart;
import lombok.RequiredArgsConstructor;
import org.springframework.amqp.rabbit.annotation.Exchange;
import org.springframework.amqp.rabbit.annotation.Queue;
import org.springframework.amqp.rabbit.annotation.QueueBinding;
import org.springframework.amqp.rabbit.annotation.RabbitListener;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
@RequiredArgsConstructor
public class BookListener {
    private final OrderMapper orderMapper;
    private final BookMapper bookMapper;
    private final StringRedisTemplate stringRedisTemplate;

    @RabbitListener(bindings = @QueueBinding(
            value = @Queue(name = "direct.queueBook"),
            exchange = @Exchange(name = "Book.direct"),
            key = {"stock"}
    ))
    public void Stock(Order order) {
        order.setStatus(4);
        orderMapper.setOrderStatus(order);
        OrderPage orderPage = new OrderPage();
        orderPage.setId(order.getId());
        List<OrderDetail> orderDetailList = orderMapper.queryDet(orderPage);
        ShoppingCart shoppingCart = new ShoppingCart();
        for (OrderDetail orderDetail : orderDetailList) {
            shoppingCart.setBookId(orderDetail.getBookId());
            shoppingCart.setQuantity(-orderDetail.getQuantity());
            bookMapper.reStock(shoppingCart);
        }
        stringRedisTemplate.delete("lock:order:id:" + order.getId());
    }

}
