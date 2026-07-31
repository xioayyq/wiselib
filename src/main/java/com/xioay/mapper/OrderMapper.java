package com.xioay.mapper;

import com.xioay.pojo.Order;
import com.xioay.pojo.OrderDetail;
import com.xioay.pojo.OrderPage;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface OrderMapper {
    Integer countAmount(Long id);

    void createOrder(Order order);

    void addOrderDet(List<OrderDetail> list);

    void setOrderStatus(Order order);

    List<OrderPage> query(OrderPage orderPage);

    List<OrderDetail> queryDet(OrderPage orderPage);

    Integer getSeckill(Long userId, Long bookId);
}
