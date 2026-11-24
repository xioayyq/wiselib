package com.xioay.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface ChatMessageMapper {
    void deleteHistoryOnLogin(@Param("userId") Long userId);
}
