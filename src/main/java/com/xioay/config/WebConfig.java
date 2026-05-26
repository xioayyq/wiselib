package com.xioay.config;

import com.xioay.util.LoginInterceptor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebConfig implements WebMvcConfigurer {
    @Autowired
    private LoginInterceptor loginInterceptor;

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(loginInterceptor).addPathPatterns("/**")
                .excludePathPatterns("/auth/**");   // 放行 /auth/ 下的路径

        // 单独给 /auth/profile 加上强制拦截（优先级最高）
        registry.addInterceptor(loginInterceptor)
                .addPathPatterns("/auth/profile");
    }

}