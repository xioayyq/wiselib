package com.xioay.mapper;

import com.xioay.pojo.Book;
import com.xioay.pojo.Category;
import com.xioay.pojo.BookPage;
import com.xioay.pojo.ShoppingCart;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface BookMapper {
     List<Book> query(BookPage bookPage);

     List<Category> categories();

     List<BookPage> getISBNAndAuthor();

     int reStock(ShoppingCart s);

     Book getById(Long bookId);

     void updateBook(Book book);
}
