package com.xioay.controller;

import com.xioay.pojo.Result;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.client.RestClient;

import java.util.Map;

@RestController
@RequiredArgsConstructor
@RequestMapping("/chat")
public class ChatController {
    private final RestClient.Builder restClientBuilder;

    @Value("${wiselib.chat.base-url:http://127.0.0.1:8200}")
    private String chatBaseUrl;

    @PostMapping(consumes = MediaType.APPLICATION_JSON_VALUE)
    public Result chat(@RequestBody Map<String, Object> request) {
        try {
            Map<?, ?> response = restClientBuilder.baseUrl(chatBaseUrl).build()
                    .post()
                    .uri("/v1/chat")
                    .contentType(MediaType.APPLICATION_JSON)
                    .body(request)
                    .retrieve()
                    .body(Map.class);
            return Result.success("对话成功", response);
        } catch (Exception e) {
            return Result.error("AI 服务暂时不可用，请稍后重试");
        }
    }
}
