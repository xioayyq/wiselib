package com.xioay.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class User {
    private Long id; //ID,主键
    private String name; //昵称
    private String email; //邮箱
    private String password; //密码
    private String avatar; //头像地址
    private LocalDateTime createTime; //创建时间
    private LocalDateTime updateTime; //修改时间
    private Integer role; //权限
}
