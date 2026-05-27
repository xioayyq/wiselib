package com.xioay.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Result {

    private int code; //状态码

    private String msg; //消息

    private Object data; //数据

    public static Result success() {
        Result result = new Result();
        result.setCode(200);
        return result;
    }

    public static Result success(String msg) {
        Result result = success();
        result.setMsg(msg);
        return result;
    }

    public static Result success(String msg, Object data) {
        Result result = success(msg);
        result.setData(data);
        return result;
    }

    public static Result error(String msg) {
        Result result = new Result();
        result.setCode(403);
        result.setMsg(msg);
        return result;
    }


}