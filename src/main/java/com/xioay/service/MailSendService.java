package com.xioay.service;

import jakarta.mail.MessagingException;

import java.io.UnsupportedEncodingException;

public interface MailSendService {
    void sendMail(String to, String subject, String content) throws MessagingException, UnsupportedEncodingException;
}
