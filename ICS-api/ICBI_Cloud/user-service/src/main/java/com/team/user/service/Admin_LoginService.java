package com.team.user.service;


import com.team.user.domain.Admin;
import com.team.user.domain.ResponseResult;

public interface Admin_LoginService {
    ResponseResult login(Admin admin);

    ResponseResult logout();
}
