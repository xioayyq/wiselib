package com.xioay.service;

import com.xioay.pojo.Order;
import com.xioay.pojo.OrderPage;
import com.xioay.pojo.Result;

public interface OrderService {
    Result checkout(Order order);

    Result pay(Order order);

    Result query(OrderPage orderPage);

    Result cancel(Order order);
}
