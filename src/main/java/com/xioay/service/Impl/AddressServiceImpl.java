package com.xioay.service.Impl;

import com.xioay.mapper.AddressMapper;
import com.xioay.pojo.Address;
import com.xioay.pojo.Result;
import com.xioay.service.AddressService;
import com.xioay.util.TLUtil;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.StringJoiner;

@Service
@RequiredArgsConstructor
public class AddressServiceImpl implements AddressService {
    private final AddressMapper addressMapper;
    @Override
    public Result list() {
        List<Address> list = addressMapper.list(TLUtil.getId());
        return Result.success("成功获取用户地址列表",list);
    }

    @Override
    public Result def() {
        Address address = addressMapper.def(TLUtil.getId());
        return Result.success("成功获取用户默认地址",address);
    }

    @Override
    public Result create(Address address) {
        address.setUserId(TLUtil.getId());
        addressMapper.create(address);
        return Result.success("新增地址成功");
    }

    @Override
    public Result edit(Address address) {
        addressMapper.edit(address);
        return Result.success("编辑地址成功");
    }

    @Override
    public Result del(Long id) {
        if (id!=null){
        addressMapper.del(id);
        }
        return Result.success("删除地址成功");
    }

    @Override
    public Result setDef(Long id) {
        Address addressOld = addressMapper.def(TLUtil.getId());
        addressOld.setIsDefault(0);
        addressMapper.edit(addressOld);
        Address addressNew = new Address();
        addressNew.setId(id);
        addressNew.setIsDefault(1);
        addressMapper.edit(addressNew);
        return Result.success("默认地址设置成功");
    }
}
