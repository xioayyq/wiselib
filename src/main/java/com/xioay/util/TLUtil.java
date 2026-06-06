package com.xioay.util;

public class TLUtil {
    public static final ThreadLocal<Long> UserId = new ThreadLocal<>();
    public static void setId(Long id){
        UserId.set(id);
    }
    public static Long getId(){
        return UserId.get();
    }
    public static void clear() {
        UserId.remove();
    }
}
