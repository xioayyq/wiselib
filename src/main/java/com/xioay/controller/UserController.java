package com.xioay.controller;

import com.xioay.pojo.Result;
import com.xioay.pojo.User;
import com.xioay.service.UserService;
import jakarta.mail.MessagingException;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.io.UnsupportedEncodingException;

@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
public class UserController {

    private final UserService userService;

    @PostMapping("/login")
    public Result login(@RequestBody User user) throws MessagingException, UnsupportedEncodingException {
        return userService.login(user);
    }
}
