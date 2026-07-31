package com.xioay.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import tools.jackson.databind.annotation.JsonSerialize;
import tools.jackson.databind.ser.std.ToStringSerializer;

import java.time.LocalDateTime;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ForumPost {
    @JsonSerialize(using = ToStringSerializer.class)
    private Long id;
    private Long userId;
    private String author;
    private String avatar;
    private String title;
    private String category;
    private String content;
    private Integer replies;
    private Integer views;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
    private List<ForumReply> replyList;
}
