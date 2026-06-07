package com.xioay.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class BookPage {
    private Integer offset;
    private String title; //书名
    private String author; //作者
    private String isbn; //ISBN编号
    private Long categoryId; //分类ID
    private Integer page; //页号
    private Integer pageSize; //页大小
    private String sort; //排序方式
    private String keyword; //搜索关键字
}
