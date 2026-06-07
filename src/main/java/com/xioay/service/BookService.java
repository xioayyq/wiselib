package com.xioay.service;

import com.xioay.pojo.BookPage;
import com.xioay.pojo.Result;
import com.xioay.pojo.ShoppingCart;

public interface BookService {
    Result query(BookPage bookPage);

    Result categories();

    Result cart(ShoppingCart shoppingCart);

    Result cartList();

    Result cartEdit(ShoppingCart shoppingCart);

    Result cartDel(Long id);
}
