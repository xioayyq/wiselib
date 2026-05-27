package com.xioay.service;

import com.xioay.pojo.Page;
import com.xioay.pojo.Result;

public interface BookService {
    Result query(Page page);

    Result categories();
}
