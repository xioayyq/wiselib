package com.xioay.service.Impl;

import com.xioay.mapper.ForumMapper;
import com.xioay.pojo.ForumPost;
import com.xioay.pojo.ForumReply;
import com.xioay.pojo.PageResult;
import com.xioay.pojo.Result;
import com.xioay.service.ForumService;
import com.xioay.util.Snowflake;
import com.xioay.util.TLUtil;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Set;

@Service
@RequiredArgsConstructor
public class ForumServiceImpl implements ForumService {
    private static final Set<String> CATEGORIES = Set.of("书评", "讨论", "求助", "公告");
    private static final int DEFAULT_PAGE_SIZE = 20;
    private static final int MAX_PAGE_SIZE = 50;

    private final ForumMapper forumMapper;

    @Override
    public Result list(String category, Integer page, Integer pageSize) {
        String normalizedCategory = normalizeCategory(category);
        int safePage = page == null || page < 1 ? 1 : page;
        int safePageSize = pageSize == null || pageSize < 1
                ? DEFAULT_PAGE_SIZE
                : Math.min(pageSize, MAX_PAGE_SIZE);
        int offset = (safePage - 1) * safePageSize;
        return Result.success("获取帖子列表成功", new PageResult<>(
                forumMapper.count(normalizedCategory),
                forumMapper.list(normalizedCategory, offset, safePageSize)
        ));
    }

    @Override
    @Transactional
    public Result detail(Long id) {
        if (id == null) return Result.error("帖子参数错误");
        ForumPost post = forumMapper.getById(id);
        if (post == null) return Result.error("帖子不存在");

        forumMapper.incrementViews(id);
        post.setViews((post.getViews() == null ? 0 : post.getViews()) + 1);
        post.setReplyList(forumMapper.listReplies(id));
        return Result.success("获取帖子详情成功", post);
    }

    @Override
    @Transactional
    public Result createPost(ForumPost post) {
        if (post == null) return Result.error("帖子参数错误");
        String title = trim(post.getTitle());
        String content = trim(post.getContent());
        String category = normalizeCategory(post.getCategory());
        if (title == null || title.length() < 2 || title.length() > 100) {
            return Result.error("标题长度应为2到100个字符");
        }
        if (content == null || content.length() < 2 || content.length() > 5000) {
            return Result.error("正文长度应为2到5000个字符");
        }
        if (category == null) return Result.error("请选择有效的帖子分类");

        post.setId(Snowflake.nextId());
        post.setUserId(TLUtil.getId());
        post.setTitle(title);
        post.setContent(content);
        post.setCategory(category);
        forumMapper.createPost(post);
        return Result.success("发帖成功", post);
    }

    @Override
    @Transactional
    public Result createReply(Long postId, ForumReply reply) {
        String content = reply == null ? null : trim(reply.getContent());
        if (postId == null || forumMapper.getById(postId) == null) {
            return Result.error("帖子不存在");
        }
        if (content == null || content.length() < 1 || content.length() > 2000) {
            return Result.error("回复长度应为1到2000个字符");
        }

        reply.setId(Snowflake.nextId());
        reply.setPostId(postId);
        reply.setUserId(TLUtil.getId());
        reply.setContent(content);
        forumMapper.createReply(reply);
        return Result.success("回复成功", reply);
    }

    private String normalizeCategory(String category) {
        String value = trim(category);
        if (value == null || value.isEmpty() || "全部".equals(value)) return null;
        return CATEGORIES.contains(value) ? value : null;
    }

    private String trim(String value) {
        if (value == null) return null;
        String result = value.trim();
        return result.isEmpty() ? null : result;
    }
}
