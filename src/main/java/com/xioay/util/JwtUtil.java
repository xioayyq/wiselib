package com.xioay.util;

import com.xioay.pojo.User;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;

import java.util.Date;
import java.util.HashMap;

public class JwtUtil {

    private static final byte[] key = "6416fa89040520d0766a54fd0a423aa4487c39bbc4338be9b58cf499e0bff743".getBytes();//SHA-256哈希算法

    //创建JWT令牌
    public static String createJWT(User user) {
        HashMap<String, Object> usrMap = new HashMap<>();
        usrMap.put("id", user.getId());
        usrMap.put("name", user.getName());
        usrMap.put("email", user.getEmail());
        usrMap.put("avatar", user.getAvatar());
        return Jwts.builder()
                .signWith(Keys.hmacShaKeyFor(key))
                .addClaims(usrMap)
                .setExpiration(new Date(System.currentTimeMillis() + 1000 * 60 * 60 * 7))
                .compact();
    }

    //解析JWT令牌
    public static User parseJWT(String jwt) {
        Claims claims = Jwts.parserBuilder()
                .setSigningKey(Keys.hmacShaKeyFor(key))//指定密钥
                .build()
                .parseClaimsJws(jwt)//解析JWT令牌
                .getBody();//获取自定义信息
        User user = new User();
        user.setId(claims.get("id", Long.class));
        user.setName(claims.get("name", String.class));
        user.setEmail(claims.get("email", String.class));
        user.setAvatar(claims.get("avatar", String.class));
        return user;
    }

}
