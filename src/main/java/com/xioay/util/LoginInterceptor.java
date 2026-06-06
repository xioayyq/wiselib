package com.xioay.util;

import com.xioay.pojo.User;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import java.util.Objects;

@Component
@RequiredArgsConstructor
public class LoginInterceptor implements HandlerInterceptor {
    private final StringRedisTemplate stringRedisTemplate;

    // 1. 请求进入Controller之前执行
    @Override
    public boolean preHandle(HttpServletRequest request,
                             HttpServletResponse response,
                             Object handler) throws Exception {
//        获取token
        String authHeader = request.getHeader("Authorization");
        if (authHeader == null || !authHeader.startsWith("Bearer ")) {
            response.setStatus(401);
            return false;
        }
//        截取掉 "Bearer " 前缀，拿到真正的 token
        String token = authHeader.substring(7);

//        验证token是否合法
        try {
            User user = JwtUtil.parseJWT(token);
            TLUtil.setId(user.getId());
            String key = "auth:JWT:" + user.getId();
            String JWT = stringRedisTemplate.opsForValue().get(key);
            if (!Objects.equals(JWT, token)) return false;
        } catch (Exception e) {
            response.setStatus(401);
            return false;
        }

        return true;
    }

    @Override
    public void afterCompletion(HttpServletRequest request,
                                HttpServletResponse response,
                                Object handler, Exception ex) throws Exception {
        //清理TreadLocal
        TLUtil.clear();
    }

}