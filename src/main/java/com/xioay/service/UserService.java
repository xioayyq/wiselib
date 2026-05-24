package com.xioay.service;

import com.xioay.pojo.Result;
import com.xioay.pojo.User;
import jakarta.mail.MessagingException;

import java.io.UnsupportedEncodingException;

public interface UserService {
    Result login(User user) throws MessagingException, UnsupportedEncodingException;
}
