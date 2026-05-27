package com.xioay.service.Impl;

import com.xioay.service.MailSendService;
import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;

import java.io.UnsupportedEncodingException;

@Service
@RequiredArgsConstructor
public class MailSendServiceImpl implements MailSendService {
    // 静态变量
    private final JavaMailSender mailSender;

    private static final String from = "m18546376755@163.com";

    public void sendMail(String to, String subject, String content) throws MessagingException, UnsupportedEncodingException {
        MimeMessage message = mailSender.createMimeMessage();
        MimeMessageHelper helper = new MimeMessageHelper(message);
//        收件人
        helper.setTo(to);
//        发件人
        helper.setFrom(from, "WiseLib");
//        邮件主题
        helper.setSubject(subject);
//        邮件内容
        helper.setText(content);

        mailSender.send(message);
    }
}
