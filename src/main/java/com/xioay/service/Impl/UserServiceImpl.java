package com.xioay.service.Impl;

import com.xioay.mapper.ChatMessageMapper;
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
import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DataAccessException;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;

import java.io.UnsupportedEncodingException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.LocalDateTime;
import java.util.Map;
import java.util.Objects;
import java.util.Random;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

@Service
@RequiredArgsConstructor
@Slf4j
public class UserServiceImpl implements UserService {
    //    构造器注入
    private final UserMapper userMapper;
    private final StringRedisTemplate redisTemplate;
    private final MailSendService mailSendService;
    private final ChatMessageMapper chatMessageMapper;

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
    private static String SHA256(String password) {
        MessageDigest messageDigest;
        try {
            messageDigest = MessageDigest.getInstance("SHA-256");
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(e);
        }
        byte[] bytes = messageDigest.digest(password.getBytes());
        StringBuilder stringBuilder = new StringBuilder();
        for (byte b : bytes) {
            stringBuilder.append(String.format("%02x", b));
        }
        return stringBuilder.toString();
    }

    //登录验证
    @Override
    public Result login(User user) throws MessagingException, UnsupportedEncodingException {
        //判断邮箱格式是否正确
        if (!isValidEmail(user.getEmail())) return Result.error("邮箱格式错误");
        //密码不能为空
        if (user.getPassword() == null) return Result.error("参数异常");
        //判断密码是否正确
        user.setPassword(SHA256(user.getPassword()));
        User sqluser = userMapper.getUserByEmailAndPassword(user);
        if (sqluser == null) return Result.error("账户或密码错误");
        //账户登录通知
        String content = "此邮箱" + sqluser.getEmail() + "在" + LocalDateTime.now() + "登录了WiseLib网站";
//        mailSendService.sendMail(user.getEmail(), "邮箱登录通知", content);//TODO关闭了发送登录通知功能
        //校验成功,创建jwt令牌并保存到redis中
        String token = JwtUtil.createJWT(sqluser);
        String key = "auth:JWT:" + sqluser.getId();
        redisTemplate.opsForValue().set(key, token, 7, TimeUnit.HOURS);
        // 登录成功后清理当前用户的聊天记录和所有超期记录
        try {
            chatMessageMapper.deleteHistoryOnLogin(sqluser.getId());
        } catch (DataAccessException e) {
            log.warn("清理登录用户 {} 的聊天记录失败", sqluser.getId(), e);
        }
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
    public Boolean verifyCode(RegisterTable register) {
        String key = "auth:Code:" + register.getEmail();
        //校验验证码
        String redisCode = Objects.requireNonNull(redisTemplate.opsForValue().get(key));
        if (register.getCode().equals(redisCode)) {
            //删除redis中存储的验证码
            redisTemplate.delete(key);
            return true;
        }
        return false;

    }

    //注册
    @Override
    public Result register(RegisterTable register) {
        //账户密码及昵称不能为空
        if (register.getEmail() == null
                || register.getPassword() == null
                || register.getConfirmPassword() == null
                || register.getName() == null
                || register.getCode() == null) return Result.error("参数错误");
        //判断两次密码输入是否一致
        if (!register.getPassword().equals(register.getConfirmPassword())) return Result.error("两次密码输入不一致");
        //判断密码长度是否合规
        if (register.getPassword().length() < 6) return Result.error("密码长度必须大于5位");
        //根据邮箱判断账户是否已注册
        User user = userMapper.getUserByEmail(register.getEmail());
        if (user != null) return Result.error("此邮箱已被注册,若想修改密码,请点击忘记密码");
        //校验验证码是否正确
        if (!verifyCode(register)) return Result.error("验证码错误");
        //首次创建为普通用户
        register.setRole(0);
        register.setPassword(SHA256(register.getPassword()));
        userMapper.createUser(register);
        return Result.success("注册成功");
    }

    @Override
    public Result sendResetCode(RegisterTable register)
            throws MessagingException, UnsupportedEncodingException {
        String email = register.getEmail();
        if (!isValidEmail(email)) return Result.error("邮箱格式错误");
        if (userMapper.getUserByEmail(email) == null) return Result.error("此邮箱尚未注册");

        String key = "auth:ResetCode:" + email;
        if (redisTemplate.opsForValue().get(key) != null) return Result.error("请勿重复发送验证码");

        String code = createCode();
        String content = "[WiseLib]验证码:" + code + "用于重置密码，5分钟内有效。请勿将验证码提供给他人。";
        System.out.println(email + "重置密码验证码为" + code);
//        mailSendService.sendMail(email, "重置密码", content);//TODO关闭了发送验证码功能
        redisTemplate.opsForValue().set(key, code, 5, TimeUnit.MINUTES);
        return Result.success("发送成功,验证码5分钟之内有效");
    }

    @Override
    public Result verifyResetCode(RegisterTable register) {
        String email = register.getEmail();
        String code = register.getCode();
        if (!isValidEmail(email) || code == null || !code.matches("\\d{6}")) {
            return Result.error("参数错误");
        }
        if (userMapper.getUserByEmail(email) == null) {
            return Result.error("此邮箱尚未注册");
        }

        String codeKey = "auth:ResetCode:" + email;
        //校验验证码
        String redisCode = Objects.requireNonNull(redisTemplate.opsForValue().get(codeKey));
        if (register.getCode().equals(redisCode)) {
            //删除redis中存储的验证码
            redisTemplate.delete(codeKey);
            String resetToken = createCode();
            String tokenKey = "auth:ResetToken:" + resetToken;
            redisTemplate.opsForValue().set(tokenKey, email, 5, TimeUnit.MINUTES);
            return Result.success("验证成功",
                    Map.of("resetToken", resetToken));
        }
        return Result.error("验证失败");
    }

    @Override
    public Result resetPassword(RegisterTable register) {
        String email = register.getEmail();
        String password = register.getPassword();
        String confirmPassword = register.getConfirmPassword();
        String resetToken = register.getResetToken();

        if (!isValidEmail(email) || password == null || confirmPassword == null ||
                resetToken == null || resetToken.isBlank()) {
            return Result.error("参数错误");
        }
        if (password.length() < 6) return Result.error("密码长度必须大于5位");
        if (!password.equals(confirmPassword)) return Result.error("两次密码输入不一致");

        User user = userMapper.getUserByEmail(email);
        if (user == null) return Result.error("重置凭证错误或已失效");

        String tokenEmail = redisTemplate.opsForValue()
                .getAndDelete("auth:ResetToken:" + resetToken);
        if (!email.equals(tokenEmail)) return Result.error("重置凭证错误或已失效");

        user.setPassword(SHA256(password));
        user.setUpdateTime(LocalDateTime.now());
        userMapper.editUserById(user);
        redisTemplate.delete("auth:JWT:" + user.getId());
        return Result.success("密码修改成功");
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
