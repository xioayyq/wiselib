package com.xioay.controller;

import com.xioay.pojo.Result;
import com.xioay.pojo.SeckillBook;
import com.xioay.service.SeckillService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequiredArgsConstructor
@RequestMapping("/seckill")
public class SeckillController {
    private final SeckillService seckillService;
    @GetMapping("/list")
    public Result list(){
        return seckillService.list();
    }
    @PostMapping("/buy")
    public Result buy(@RequestBody SeckillBook seckillBook){
        return seckillService.buy(seckillBook);
    }
    @PostMapping("/stock")
    public Result stock(@RequestBody List<Long> bookIds){
        return seckillService.stock(bookIds);
    }
}
