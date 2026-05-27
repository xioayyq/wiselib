package com.xioay.Cache;

import com.github.benmanes.caffeine.cache.Cache;
import com.github.benmanes.caffeine.cache.Caffeine;
import com.xioay.mapper.BookMapper;
import com.xioay.pojo.Page;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Configuration
@RequiredArgsConstructor
public class CaffeineCache {
    private final BookMapper bookMapper;
    @Bean
    public Cache<String, Set<String>> caffeineCacheManager() {
        Cache<String, Set<String>> cache = Caffeine.newBuilder().build();
        List<Page> ISBNAndAuthorList = bookMapper.getISBNAndAuthor();
        Set<String> isbnSet = ISBNAndAuthorList.stream()
                .map(Page::getIsbn)  // 提取ISBN
                .collect(Collectors.toSet());
        Set<String> authorSet = ISBNAndAuthorList.stream()
                .map(Page::getAuthor)  // 提取author
                .collect(Collectors.toSet());
        cache.put("ISBN",isbnSet);
        cache.put("author",authorSet);
        return cache;
    }
}
