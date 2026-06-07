package com.xioay.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class OrderDetail {
    private Long id; // 主键
    private String orderNum; //订单号
    private Long orderId; // 订单id
    private Long bookId; // 图书id
    private String title; // 书名
    private Integer price; // 单价
    private Integer quantity; // 数量
    private LocalDateTime createTime; // 创建时间
    private LocalDateTime updateTime; // 更新时间
}