package com.team.user.controller;

import com.team.domain.ResponseResult;
import com.team.domain.User;
import com.team.user.service.User_LoginService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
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


    @RequestMapping("logout")
    //@PreAuthorize("hasAuthority('user')") //有user权限即可
    public ResponseResult logout(){

        return user_loginService.logout();
    }


}
