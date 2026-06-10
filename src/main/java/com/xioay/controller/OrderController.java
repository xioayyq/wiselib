package com.xioay.controller;

import com.xioay.pojo.Order;
import com.xioay.pojo.OrderPage;
import com.xioay.pojo.Result;
import com.xioay.service.OrderService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequiredArgsConstructor
@RequestMapping("/order")
public class OrderController {
    private final OrderService orderService;

    @PostMapping("/checkout")
    public Result checkout(@RequestBody Order order) {
        return orderService.checkout(order);
    }
    @PostMapping("/pay")
    public Result pay(@RequestBody Order order){
        return orderService.pay(order);
    }
    @GetMapping("/query")
    public Result query(OrderPage orderPage){
        return orderService.query(orderPage);
    }
    @PutMapping("/cancel")
    public Result cancel(@RequestBody Order order){
        return orderService.cancel(order);
    }
}
