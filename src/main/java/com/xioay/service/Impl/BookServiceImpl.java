package com.xioay.service.Impl;

import com.github.benmanes.caffeine.cache.Cache;
import com.xioay.mapper.BookMapper;
import com.xioay.pojo.*;
import com.xioay.service.BookService;
import com.xioay.util.JsonUtil;
import lombok.RequiredArgsConstructor;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import tools.jackson.core.type.TypeReference;

import java.util.List;
import java.util.Objects;
import java.util.Set;
import java.util.StringJoiner;
import java.util.concurrent.TimeUnit;

@Service
@RequiredArgsConstructor
public class BookServiceImpl implements BookService {
    private final BookMapper bookMapper;
    private final Cache<String, Set<String>> caffeineCache;
    private final StringRedisTemplate redisTemplate;

    @Override
    public Result query(Page page) {
        //caffeineCache存储了数据库中全部书籍的ISBN和作者,当Keyword不为空时,对照keyword,实现精准匹配
        Set<String> ISBNset = caffeineCache.getIfPresent("ISBN");
        Set<String> authorset = caffeineCache.getIfPresent("author");
        //拼接redis中存储的key值
        StringJoiner sj = new StringJoiner(",");
        sj.add("Book:page=" + page.getPage());
        sj.add("pageSize=" + page.getPageSize());
        sj.add("sort=" + page.getSort());
        String bookPage = sj.toString();
        if (page.getKeyword() != null) {
            if (Objects.requireNonNull(ISBNset).contains(page.getKeyword())) {
                page.setIsbn(page.getKeyword());
            } else if (Objects.requireNonNull(authorset).contains(page.getKeyword())) {
                page.setAuthor(page.getKeyword());
            } else page.setTitle(page.getKeyword());
        } else {
            String BookList = redisTemplate.opsForValue().get(bookPage);
            if (BookList != null && !BookList.isEmpty()) {
                List<Book> list = JsonUtil.StrTOObj(BookList, new TypeReference<>() {
                });
                return Result.success("成功", new PageResult(list.size(), list));
            }
        }

        System.out.println(page);
        page.setOffset((page.getPage() - 1) * page.getPageSize());
        List<Book> list = bookMapper.query(page);
        if (page.getKeyword() == null) {
            redisTemplate.opsForValue().set(bookPage, JsonUtil.ObjToStr(list), 1, TimeUnit.HOURS);
        }
        return Result.success("成功", new PageResult(list.size(), list));
    }

    @Override
    public Result categories() {
        String BookCategories = "Book:categories";
        String BookList = redisTemplate.opsForValue().get(BookCategories);
        if (BookList != null && !BookList.isEmpty()) {
            List<Category> list = JsonUtil.StrTOObj(BookList, new TypeReference<>() {
            });
            return Result.success("成功", list);
        }
        List<Category> list = bookMapper.categories();
        redisTemplate.opsForValue().set(BookCategories, JsonUtil.ObjToStr(list), 1, TimeUnit.HOURS);
        return Result.success("成功", list);
    }
}
