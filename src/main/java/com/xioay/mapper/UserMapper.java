package com.xioay.mapper;

import com.xioay.pojo.RegisterTable;
import com.xioay.pojo.User;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface UserMapper {
    User getUserByEmailAndPassword(User user);

    User getUserByEmail(String email);

    void editUserById(User user);

    void createUser(RegisterTable register);

    User profile(Long id);
}
