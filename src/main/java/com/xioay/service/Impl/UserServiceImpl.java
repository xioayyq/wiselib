package com.xioay.service.Impl;

import com.xioay.mapper.UserMapper;
import com.xioay.pojo.RegisterTable;
import com.xioay.pojo.Result;
import com.xioay.pojo.User;
import com.xioay.service.MailSendService;
import com.xioay.service.UserService;
import com.xioay.util.JwtUtil;
import com.xioay.util.TLUtil;
import jakarta.mail.MessagingException;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.BeanUtils;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;

import java.io.UnsupportedEncodingException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.LocalDateTime;
import java.util.Objects;
import java.util.Random;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

@Service
@RequiredArgsConstructor
public class UserServiceImpl implements UserService {
    //    构造器注入
    private final UserMapper userMapper;
    private final StringRedisTemplate redisTemplate;
    private final MailSendService mailSendService;

    //对邮箱格式进行判断
    private static boolean isValidEmail(String email) {
        String regex = "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$";
        return email != null && Pattern.matches(regex, email);
    }

    // 生成6位数字验证码
    private static String createCode() {
        StringBuilder sb = new StringBuilder();
        Random random = new Random();
        for (int i = 0; i < 6; i++) {
            sb.append(random.nextInt(10));
        }
        return sb.toString();
    }

    //SHA256加密
    private static String SHA256(String password) throws NoSuchAlgorithmException {
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        byte[] bytes = messageDigest.digest(password.getBytes());
        StringBuilder stringBuilder = new StringBuilder();
        for (byte b: bytes){
            stringBuilder.append(String.format("%02x",b));
        }
        return stringBuilder.toString();
    }

    //登录验证
    @Override
    public Result login(User user) throws MessagingException, UnsupportedEncodingException {
        //判断邮箱格式是否正确
        if (!isValidEmail(user.getEmail())) return Result.error("邮箱格式错误");
        //判断账户是否存在
        if (userMapper.getUserByEmail(user.getEmail()) == null) return Result.error("该邮箱未注册");
        //判断密码是否正确
        try {
            user.setPassword(SHA256(user.getPassword()));
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(e);
        }
        User sqluser = userMapper.getUserByEmailAndPassword(user);
        if (sqluser == null) return Result.error("账户或密码错误");
        //账户登录通知
        String content = "此邮箱" + sqluser.getEmail() + "在" + LocalDateTime.now() + "登录了WiseLib网站";
//        mailSendService.sendMail(user.getEmail(), "邮箱登录通知", content);//TODO关闭了发送登录通知功能
        //校验成功,创建jwt令牌并保存到redis中
        String token = JwtUtil.createJWT(sqluser);
        String key = "auth:JWT:" + sqluser.getId();
        redisTemplate.opsForValue().set(key, token, 7, TimeUnit.HOURS);
        return Result.success("登录成功", token);
    }

    //生成验证码
    @Override
    public Result sendCode(RegisterTable register) throws MessagingException, UnsupportedEncodingException {
        String key = "auth:Code:" + register.getEmail();
        //判断邮箱格式是否正确
        if (!isValidEmail(register.getEmail())) return Result.error("邮箱格式错误");
        if (redisTemplate.opsForValue().get(key) != null) return Result.error("请勿重复发送验证码");
        //生成验证码并发送验证码
        String code = createCode();
        System.out.println(register.getEmail() + "验证码为" + code);
        String content = "[WiseLib]验证码:" + code + "用于创建或修改密码，5分钟内有效。验证码提供给他人可能导致账号被盗，请勿泄露，谨防被骗。";
//        mailSendService.sendMail(register.getEmail(), "验证消息", content);//TODO关闭了发送验证码功能
        //将验证码存储到redis中
        redisTemplate.opsForValue().set(key, code, 5, TimeUnit.MINUTES);
        return Result.success("发送成功,验证码5分钟之内有效");
    }

    //校验验证码
    @Override
    public Result verifyCode(RegisterTable register) {
        String key = "auth:Code:" + register.getEmail();
        //校验验证码
        String redisCode = Objects.requireNonNull(redisTemplate.opsForValue().get(key));
        if (register.getCode().equals(redisCode)) {
            //删除redis中存储的验证码
            redisTemplate.delete(key);
            return Result.success("验证成功");
        }
        return Result.error("验证失败");
    }

    //注册或修改密码
    @Override
    public Result registerOrEdit(RegisterTable register) {
        //判断两次密码输入是否一致
        if (!register.getPassword().equals(register.getConfirmPassword())) return Result.error("两次密码输入不一致");
        //判断密码长度是否合规
        if (register.getPassword().length() < 6) return Result.error("密码长度必须大于5位");
        //根据邮箱判断账户是否已注册,已注册修改密码和昵称
        //首次创建为普通用户
        register.setRole(0);
        try {
            register.setPassword(SHA256(register.getPassword()));
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(e);
        }
        User user = userMapper.getUserByEmail(register.getEmail());
        if (user != null) {
            BeanUtils.copyProperties(register, user);
            userMapper.editUserById(user);
            return Result.success("修改密码成功");
        }
        userMapper.createUser(register);
        //未注册添加新账户
        return Result.success("注册成功");
    }

    //回显个人信息
    @Override
    public Result profile() {
            String key = "auth:JWT:" + TLUtil.getId();
            String JWT = redisTemplate.opsForValue().get(key);
            User user = JwtUtil.parseJWT(JWT);
            return Result.success("加载个人信息", user);
    }
}
