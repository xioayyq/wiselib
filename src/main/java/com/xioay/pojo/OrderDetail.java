package com.xioay.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import tools.jackson.databind.annotation.JsonSerialize;
import tools.jackson.databind.ser.std.ToStringSerializer;

import java.time.LocalDateTime;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class OrderDetail {
    private Long id; // 主键
    @JsonSerialize(using = ToStringSerializer.class)
    private Long orderId; // 订单id
    private Long bookId; // 图书id
    private String title; // 书名
    private Integer price; // 单价
    private Integer quantity; // 数量
    private LocalDateTime createTime; // 创建时间
    private LocalDateTime updateTime; // 更新时间
}