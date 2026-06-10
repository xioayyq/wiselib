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
public class Order {
    @JsonSerialize(using = ToStringSerializer.class)
    private Long id; //订单号
    private Long userId; //用户id
    private Integer orderType; //订单类型
    private Integer totalAmount; //总金额
    private Integer status; //订单状态
    private Long addressId; //地址id
    private String address; //收货地址
    private String consignee; //收货人
    private String phone; //手机号
    private String trackingNumber; //物流单号
    private String paymentMethod; // 支付方式 wechat / alipay
    private LocalDateTime createTime; //创建时间
    private LocalDateTime updateTime; //更新时间
}