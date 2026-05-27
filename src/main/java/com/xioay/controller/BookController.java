package com.xioay.controller;

import com.xioay.pojo.Page;
import com.xioay.pojo.Result;
import com.xioay.service.BookService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
@RequestMapping("/book")
public class BookController {
    private final BookService bookService;
    @GetMapping("/query")
    public Result query(Page page) {
        return bookService.query(page);
    }
    @GetMapping("/categories")
    public Result categories(){
        return bookService.categories();
    }
}
