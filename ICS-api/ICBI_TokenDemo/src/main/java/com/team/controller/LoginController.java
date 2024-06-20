package com.team.controller;

import com.team.domain.Admin;
import com.team.domain.ResponseResult;
import com.team.service.LoginService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class LoginController {

    @Autowired
    private LoginService loginService;

    @PostMapping("/api/admin/login")
    public ResponseResult login(@RequestBody Admin admin){
        //登录
        return loginService.login(admin);
    }
}
