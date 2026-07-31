package com.xioay.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class RegisterTable {
    private String name; //昵称
    private String email; //邮箱
    private String code; //验证码
    private String password; //首密码
    private String confirmPassword; //次密码
    private Integer role; //权限
    private String resetToken; //一次性密码重置凭证
}