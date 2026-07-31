package com.xioay.pojo;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class SeckillBook {
    private Long id; // 主键
    private Long bookId; // 图书ID
    private Integer seckillPrice; // 秒杀价格
    private Integer stock; // 秒杀库存
    private LocalDateTime startTime; // 开始时间
    private LocalDateTime endTime; // 结束时间
    private LocalDateTime createTime; // 创建时间
    private LocalDateTime updateTime; // 更新时间
    private Long userId;
    private Book book;//书籍数据
}
