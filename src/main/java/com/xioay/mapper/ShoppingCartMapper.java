package com.xioay.mapper;

import com.xioay.pojo.ShoppingCart;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface ShoppingCartMapper {
    void addCart(ShoppingCart shoppingCart);

    List<ShoppingCart> cartList(Long id);

    void edit(ShoppingCart shoppingCart);

    void del(ShoppingCart shoppingCart);

    int stockSuf(ShoppingCart shoppingCart);
}
