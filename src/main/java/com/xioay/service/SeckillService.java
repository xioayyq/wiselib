package com.xioay.service;

import com.xioay.pojo.Result;
import com.xioay.pojo.SeckillBook;

import java.util.List;

public interface SeckillService {
    Result list();

    Result buy(SeckillBook seckillBook);

    Result stock(List<Long> bookIds);
}
