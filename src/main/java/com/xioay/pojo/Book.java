package com.xioay.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Book {
    private Long id; //主键
    private String title; //书名
    private String author; //作者
    private Integer price; //售价
    private Integer originalPrice; //原价
    private Long categoryId; //分类ID
    private String publisher; //出版社
    private Integer publishYear; //出版年份
    private Integer pages; //页数
    private String isbn; //ISBN编号
    private BigDecimal rating; //评分
    private String description; //书籍简介
    private Integer stock; //库存
    private String bookCondition; //品相
    private String image; //封皮
    private LocalDateTime createTime; //创建时间
    private LocalDateTime updateTime; //更新时间
}