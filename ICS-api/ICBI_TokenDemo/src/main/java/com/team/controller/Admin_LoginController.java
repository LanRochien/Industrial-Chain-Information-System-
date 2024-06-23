package com.team.controller;

import com.team.domain.Admin;
import com.team.domain.ResponseResult;
import com.team.domain.User;
import com.team.service.Admin_LoginService;
import com.team.service.User_LoginService;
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
