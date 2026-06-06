package com.xioay.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class ShoppingCart {
    private Long id; //主键
    private Long userId; //用户id
    private Long bookId; //书籍id
    private String title; //书名
    private String author; //作者
    private Integer price; //售价
    private Integer originalPrice; //原价
    private String image; //封皮
    private Integer quantity;// 数量
    private LocalDateTime createTime; //创建时间
    private LocalDateTime updateTime; //更新时间
}
