package com.xioay.mapper;

import com.xioay.pojo.SeckillBook;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface SeckillMapper {
    List<SeckillBook> list();

    SeckillBook getById(Long id);

    int reStock(Long id);
}
