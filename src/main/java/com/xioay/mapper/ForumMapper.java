package com.xioay.mapper;

import com.xioay.pojo.ForumPost;
import com.xioay.pojo.ForumReply;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Options;

import java.util.List;

@Mapper
public interface ForumMapper {
    List<ForumPost> list(@Param("category") String category,
                         @Param("offset") int offset,
                         @Param("pageSize") int pageSize);

    int count(@Param("category") String category);

    ForumPost getById(@Param("id") Long id);

    @Options(useGeneratedKeys = true, keyProperty = "id")
    int createPost(ForumPost post);

    int incrementViews(@Param("id") Long id);

    List<ForumReply> listReplies(@Param("postId") Long postId);

    @Options(useGeneratedKeys = true, keyProperty = "id")
    int createReply(ForumReply reply);
}
