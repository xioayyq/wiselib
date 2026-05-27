package com.xioay.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Category {
    private Long id; //主键
    private String name; //分类名称
    private Integer sort; //排序
    private LocalDateTime createTime; //创建时间
    private LocalDateTime updateTime; //更新时间
}