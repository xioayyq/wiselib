package com.xioay.service.Impl;

import com.xioay.mapper.UserMapper;
import com.xioay.pojo.Result;
import com.xioay.pojo.User;
import com.xioay.service.UserService;
import com.xioay.util.JwtUtil;
import jakarta.mail.MessagingException;
import lombok.RequiredArgsConstructor;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Service;

import java.io.UnsupportedEncodingException;
import java.time.LocalDateTime;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

@Service
@RequiredArgsConstructor
public class UserServiceImpl implements UserService {
    //    构造器注入
    private final UserMapper userMapper;
    private final RedisTemplate<String, Object> redisTemplate;

    //对邮箱格式进行判断
    public static boolean isValidEmail(String email) {
        String regex = "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$";
        return email != null && Pattern.matches(regex, email);
    }

    @Override
    public Result login(User user) throws MessagingException, UnsupportedEncodingException {
        //判断邮箱格式是否正确
        if (!isValidEmail(user.getEmail())) return Result.error("邮箱格式错误");
        //判断密码是否正确
        User sqluser = userMapper.getUserByEmailAndId(user);
        if (sqluser == null) return Result.error("账户或密码错误");
        //账户登录通知
        String content = "此邮箱" + sqluser.getEmail() + "在" + LocalDateTime.now() + "登录了WiseLib网站";
//      MailSendUtil.sendMail(user.getEmail(), "邮箱登录通知", content);//TODO关闭了发送登录通知功能
        //校验成功,创建jwt令牌并保存到redis中
        String token = JwtUtil.createJWT(sqluser);
        redisTemplate.opsForValue().set("auth:JWT:" + sqluser.getEmail(), token,7, TimeUnit.HOURS);
        return Result.success("登录成功", token);
    }
}
