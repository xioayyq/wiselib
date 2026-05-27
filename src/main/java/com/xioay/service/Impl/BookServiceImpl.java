package com.xioay.service.Impl;

import com.github.benmanes.caffeine.cache.Cache;
import com.xioay.mapper.BookMapper;
import com.xioay.pojo.*;
import com.xioay.service.BookService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Objects;
import java.util.Set;

@Service
@RequiredArgsConstructor
public class BookServiceImpl implements BookService {
    private final BookMapper bookMapper;
    private final Cache<String, Set<String>> caffeineCache;
    @Override
    public Result query(Page page) {
        Set<String> ISBNset = caffeineCache.getIfPresent("ISBN");
        Set<String> authorset = caffeineCache.getIfPresent("author");
        if (page.getKeyword()!=null&& Objects.requireNonNull(ISBNset).contains(page.getKeyword())){
               page.setIsbn(page.getKeyword());
        }
        else if (page.getKeyword()!=null&&Objects.requireNonNull(authorset).contains(page.getKeyword())){
            page.setAuthor(page.getKeyword());
        }
        else page.setTitle(page.getKeyword());
        System.out.println(page);
        page.setOffset((page.getPage()-1)* page.getPageSize());
        List<Book> list = bookMapper.query(page);
        return Result.success("成功",new PageResult(list.size(),list));
    }

    @Override
    public Result categories() {
        List<Category> list = bookMapper.categories();
        return Result.success("成功",list);
    }
}
