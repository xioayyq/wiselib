package com.xioay.service;

import com.xioay.pojo.Page;
import com.xioay.pojo.Result;
import com.xioay.pojo.ShoppingCart;

public interface BookService {
    Result query(Page page);

    Result categories();

    Result cart(ShoppingCart shoppingCart);

    Result cartList();

    Result cartEdit(ShoppingCart shoppingCart);

    Result cartDel(Long id);
}
