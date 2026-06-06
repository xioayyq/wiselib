package com.xioay.mapper;

import com.xioay.pojo.Address;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface AddressMapper {
    List<Address> list(Long id);

    Address def(Long id);

    void create(Address address);

    void edit(Address address);

    void del(Long id);
}
