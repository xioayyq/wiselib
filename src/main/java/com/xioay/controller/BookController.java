package com.xioay.controller;

import com.xioay.pojo.BookPage;
import com.xioay.pojo.Result;
import com.xioay.pojo.ShoppingCart;
import com.xioay.service.BookService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequiredArgsConstructor
@RequestMapping("/book")
public class BookController {
    private final BookService bookService;

    @GetMapping("/query")
    public Result query(BookPage bookPage) {
        return bookService.query(bookPage);
    }

    @GetMapping("/categories")
    public Result categories() {
        return bookService.categories();
    }

    @PostMapping("/cart")
    public Result cart(@RequestBody ShoppingCart shoppingCart) {
        return bookService.cart(shoppingCart);
    }

    @GetMapping("/cart")
    public Result cartList() {
        return bookService.cartList();
    }
    @PutMapping("/cart")
    public Result cartEdit(@RequestBody ShoppingCart shoppingCart){
        return bookService.cartEdit(shoppingCart);
    }
    @DeleteMapping("/cart/{id}")
    public Result cartDel(@PathVariable Long id){
        return bookService.cartDel(id);
    }
}
