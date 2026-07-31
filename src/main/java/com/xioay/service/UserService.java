package com.xioay.service;

import com.xioay.pojo.RegisterTable;
import com.xioay.pojo.Result;
import com.xioay.pojo.User;
import jakarta.mail.MessagingException;

import java.io.UnsupportedEncodingException;

public interface UserService {
    Result login(User user) throws MessagingException, UnsupportedEncodingException;

    Result sendCode(RegisterTable register) throws MessagingException, UnsupportedEncodingException;

    Result register(RegisterTable register);

    Result sendResetCode(RegisterTable register) throws MessagingException, UnsupportedEncodingException;

    Result verifyResetCode(RegisterTable register);

    Result resetPassword(RegisterTable register);

    Result profile();
}
