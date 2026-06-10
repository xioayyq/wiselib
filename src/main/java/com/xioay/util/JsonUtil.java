package com.xioay.util;

import com.xioay.pojo.Address;
import tools.jackson.core.JacksonException;
import tools.jackson.core.type.TypeReference;
import tools.jackson.databind.ObjectMapper;

import java.util.StringJoiner;

public class JsonUtil {
    private static final ObjectMapper objectMapper = new ObjectMapper();
    //Json转对象
    public static <T> T StrTOObj(String json, TypeReference<T> typeReference){
        if (json==null|| json.isEmpty())return null;
        try {
            return objectMapper.readValue(json, typeReference);
        } catch (Exception e) {
            System.err.println("JsonUtil转换失败");
            throw new RuntimeException(e);
        }
    }
    //对象转Json
    public static <T> String ObjToStr(T object){
        try {
            return objectMapper.writeValueAsString(object);
        } catch (JacksonException e) {
            System.err.println("JsonUtil转换失败");
            throw new RuntimeException(e);
        }
    }
    //拼接地址
    public static String AddressToStr(Address address){
        StringJoiner addressStr = new StringJoiner("-");
        addressStr.add(address.getProvince());
        addressStr.add(address.getCity());
        addressStr.add(address.getDistrict());
        addressStr.add(address.getDetail());
        return addressStr.toString();
    }
}
