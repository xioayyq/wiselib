package com.xioay.service.Impl;

import com.github.benmanes.caffeine.cache.Cache;
import com.xioay.mapper.BookMapper;
import com.xioay.mapper.ShoppingCartMapper;
import com.xioay.pojo.*;
import com.xioay.service.BookService;
import com.xioay.util.JsonUtil;
import com.xioay.util.TLUtil;
import lombok.RequiredArgsConstructor;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import tools.jackson.core.type.TypeReference;

import java.util.*;
import java.util.concurrent.TimeUnit;

@Service
@RequiredArgsConstructor
public class BookServiceImpl implements BookService {
    private final BookMapper bookMapper;
    private final Cache<String, Set<String>> caffeineCache;
    private final StringRedisTemplate redisTemplate;
    private final ShoppingCartMapper shoppingCartMapper;

    @Override
    public Result query(BookPage page) {
        //caffeineCache存储了数据库中全部书籍的ISBN和作者,当Keyword不为空时,对照keyword,实现精准匹配
        Set<String> ISBNset = caffeineCache.getIfPresent("ISBN");
        Set<String> authorset = caffeineCache.getIfPresent("author");
        //拼接redis中存储的key值
        StringJoiner sj = new StringJoiner(",");
        sj.add("cache:Book:List:page=" + page.getPage());
        sj.add("pageSize=" + page.getPageSize());
        sj.add("sort=" + page.getSort());
        sj.add("categoryId="+page.getCategoryId());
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
                return Result.success("Redis中获取书籍列表成功", new PageResult<>(list.size(), list));
            }
        }

        System.out.println(page);
        page.setOffset((page.getPage() - 1) * page.getPageSize());
        List<Book> list = bookMapper.query(page);
        if (page.getKeyword() == null) {
            redisTemplate.delete(bookPage);
            redisTemplate.opsForValue().set(bookPage, JsonUtil.ObjToStr(list), 1, TimeUnit.HOURS);
        }
        return Result.success("获取书籍列表成功", new PageResult<>(list.size(), list));
    }

    @Override
    public Result categories() {
        String BookCategories = "cache:Book:categories";
        String BookList = redisTemplate.opsForValue().get(BookCategories);
        if (BookList != null && !BookList.isEmpty()) {
            List<Category> list = JsonUtil.StrTOObj(BookList, new TypeReference<>() {
            });
            return Result.success("Redis中获取分类列表成功", list);
        }
        List<Category> list = bookMapper.categories();
        redisTemplate.delete(BookCategories);
        redisTemplate.opsForValue().set(BookCategories, JsonUtil.ObjToStr(list), 1, TimeUnit.HOURS);
        return Result.success("获取分类列表成功", list);
    }

    @Override
    public Result cart(ShoppingCart shoppingCart) {
        int suf = shoppingCartMapper.stockSuf(shoppingCart);
        if (suf==0){
            return Result.error("库存不足");
        }
        shoppingCart.setUserId(TLUtil.getId());
        shoppingCartMapper.addCart(shoppingCart);
        return Result.success("添加成功");
    }

    @Override
    public Result cartList() {
        List<ShoppingCart> cartList = shoppingCartMapper.cartList(TLUtil.getId());
        return Result.success("获取购物车列表成功",cartList);
    }

    @Override
    public Result cartEdit(ShoppingCart shoppingCart) {
        shoppingCartMapper.edit(shoppingCart);
        return Result.success("修改购物车中物品数量成功");
    }

    @Override
    public Result cartDel(Long id) {
        ShoppingCart shoppingCart = new ShoppingCart();
        shoppingCart.setId(id);
        shoppingCartMapper.del(shoppingCart);
        return Result.success("移除购物车中商品成功");
    }

}
