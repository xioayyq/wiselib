package com.xioay.controller;

import com.xioay.pojo.Address;
import com.xioay.pojo.Result;
import com.xioay.service.AddressService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequiredArgsConstructor
@RequestMapping("/address")
public class AddressController {
    private final AddressService addressService;
    @GetMapping("list")
    public Result list(){
        return addressService.list();
    }
    @GetMapping("/default")
    public Result def(){
        return addressService.def();
    }
    @PostMapping
    public Result address(@RequestBody Address address){
        return addressService.create(address);
    }
    @PutMapping()
    public Result edit(@RequestBody Address address){
        return addressService.edit(address);
    }
    @DeleteMapping("/{id}")
    public Result del(@PathVariable Long id){
        return addressService.del(id);
    }
    @PutMapping("/{id}/default")
    public Result setDef(@PathVariable Long id){
        return addressService.setDef(id);
    }
}
