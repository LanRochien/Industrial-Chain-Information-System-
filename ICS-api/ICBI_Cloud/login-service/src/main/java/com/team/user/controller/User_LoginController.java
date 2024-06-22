package com.team.user.controller;

import com.team.user.domain.ResponseResult;
import com.team.user.domain.User;
import com.team.user.service.User_LoginService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("api/user/")
public class User_LoginController {

    @Autowired
    private User_LoginService user_loginService;

    //登录
    @PostMapping("login")
    public ResponseResult login(@RequestBody User user){
        return user_loginService.login(user);
    }


    //退出
    @RequestMapping("logout")
    public ResponseResult logout(){
        return user_loginService.logout();
    }


}
