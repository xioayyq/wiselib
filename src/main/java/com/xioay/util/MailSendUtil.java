package com.xioay.util;

import jakarta.annotation.Resource;
import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;

import java.io.UnsupportedEncodingException;

public class MailSendUtil {
    // 静态变量
    private static JavaMailSender mailSender;

    // 关键：给静态变量赋值
    @Resource
    public void setMailSender(JavaMailSender mailSender) {
        MailSendUtil.mailSender = mailSender;
    }
    @Value("${spring.mail.username}")
    private static String from;

    public static String sendMail(String to, String subject, String content) throws MessagingException, UnsupportedEncodingException {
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
        return "ok";
    }
}
