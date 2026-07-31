package com.xioay.controller;

import com.xioay.pojo.RegisterTable;
import com.xioay.pojo.Result;
import com.xioay.pojo.User;
import com.xioay.service.UserService;
import jakarta.mail.MessagingException;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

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

    @PostMapping("/send-code")
    public Result sendCode(@RequestBody RegisterTable register) throws MessagingException, UnsupportedEncodingException {
        return userService.sendCode(register);
    }

    @PostMapping("/register")
    public Result register(@RequestBody RegisterTable register) {
        return userService.register(register);
    }

    @PostMapping("/reset/send-code")
    public Result sendResetCode(@RequestBody RegisterTable register)
            throws MessagingException, UnsupportedEncodingException {
        return userService.sendResetCode(register);
    }

    @PostMapping("/reset/verify")
    public Result verifyResetCode(@RequestBody RegisterTable register) {
        return userService.verifyResetCode(register);
    }

    @PostMapping("/reset/password")
    public Result resetPassword(@RequestBody RegisterTable register) {
        return userService.resetPassword(register);
    }

    @GetMapping("/profile")
    public Result profile() {
        return userService.profile();
    }
}
