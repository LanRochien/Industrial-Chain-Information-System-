package com.team.user.service;


import com.team.user.domain.ResponseResult;
import com.team.user.domain.User;

public interface User_LoginService {

    ResponseResult login(User user);

    ResponseResult logout();
}
