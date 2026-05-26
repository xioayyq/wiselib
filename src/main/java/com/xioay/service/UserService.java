package com.xioay.service;

import com.xioay.pojo.RegisterTable;
import com.xioay.pojo.Result;
import com.xioay.pojo.User;
import jakarta.mail.MessagingException;

import java.io.UnsupportedEncodingException;

public interface UserService {
    Result login(User user) throws MessagingException, UnsupportedEncodingException;

    Result sendCode(RegisterTable register) throws MessagingException, UnsupportedEncodingException;

    Result verifyCode(RegisterTable register);

    Result registerOrEdit(RegisterTable register);

    Result profile();
}
