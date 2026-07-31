package com.xioay.service;

import com.xioay.pojo.ForumPost;
import com.xioay.pojo.ForumReply;
import com.xioay.pojo.Result;

public interface ForumService {
    Result list(String category, Integer page, Integer pageSize);

    Result detail(Long id);

    Result createPost(ForumPost post);

    Result createReply(Long postId, ForumReply reply);
}
