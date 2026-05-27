package com.xioay.mapper;

import com.xioay.pojo.Book;
import com.xioay.pojo.Category;
import com.xioay.pojo.Page;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface BookMapper {
     List<Book> query(Page page);

     List<Category> categories();

     List<Page> getISBNAndAuthor();
}
