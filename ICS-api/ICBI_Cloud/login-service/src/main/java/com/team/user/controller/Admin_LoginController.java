package com.team.user.controller;


import com.team.user.domain.Admin;
import com.team.user.domain.ResponseResult;
import com.team.user.service.Admin_LoginService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("api/admin/")
public class Admin_LoginController {

    @Autowired
    private Admin_LoginService admin_loginService;

    //登录
    @PostMapping("login")
    public ResponseResult login(@RequestBody Admin admin){
        return admin_loginService.login(admin);
    }


    //退出
    @RequestMapping("logout")
    public ResponseResult logout(){
        return admin_loginService.logout();
    }


}
