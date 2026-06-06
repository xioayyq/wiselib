package com.xioay.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Address {
    private Long id; //主键
    private Long userId; //用户id
    private String consignee; //收货人
    private String phone; //手机号
    private String province; //省
    private String city; //市
    private String district; //区
    private String detail; //详细地址
    private Integer isDefault; //是否默认 0否 1是
    private LocalDateTime createTime; //创建时间
    private LocalDateTime updateTime; //更新时间
}