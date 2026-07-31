package com.xioay.controller;

import com.xioay.pojo.ForumPost;
import com.xioay.pojo.ForumReply;
import com.xioay.pojo.Result;
import com.xioay.service.ForumService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequiredArgsConstructor
@RequestMapping("/forum")
public class ForumController {
    private final ForumService forumService;

    @GetMapping("/posts")
    public Result list(@RequestParam(required = false) String category,
                       @RequestParam(required = false) Integer page,
                       @RequestParam(required = false) Integer pageSize) {
        return forumService.list(category, page, pageSize);
    }

    @GetMapping("/posts/{id}")
    public Result detail(@PathVariable Long id) {
        return forumService.detail(id);
    }

    @PostMapping("/posts")
    public Result createPost(@RequestBody ForumPost post) {
        return forumService.createPost(post);
    }

    @PostMapping("/posts/{postId}/replies")
    public Result createReply(@PathVariable Long postId, @RequestBody ForumReply reply) {
        return forumService.createReply(postId, reply);
    }
}
