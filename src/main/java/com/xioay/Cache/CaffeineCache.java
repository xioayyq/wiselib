package com.xioay.Cache;

import com.github.benmanes.caffeine.cache.Cache;
import com.github.benmanes.caffeine.cache.Caffeine;
import com.xioay.mapper.BookMapper;
import com.xioay.pojo.BookPage;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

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
        List<BookPage> ISBNAndAuthorList = bookMapper.getISBNAndAuthor();
        Set<String> isbnSet = ISBNAndAuthorList.stream()
                .map(BookPage::getIsbn)  // 提取ISBN
                .collect(Collectors.toSet());
        Set<String> authorSet = ISBNAndAuthorList.stream()
                .map(BookPage::getAuthor)  // 提取author
                .collect(Collectors.toSet());
        cache.put("ISBN", isbnSet);
        cache.put("author", authorSet);
        return cache;
    }
}
