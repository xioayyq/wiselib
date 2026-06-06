package com.xioay.service;

import com.xioay.pojo.Address;
import com.xioay.pojo.Result;

public interface AddressService {
    Result list();

    Result def();

    Result create(Address address);

    Result edit(Address address);

    Result del(Long id);

    Result setDef(Long id);
}
