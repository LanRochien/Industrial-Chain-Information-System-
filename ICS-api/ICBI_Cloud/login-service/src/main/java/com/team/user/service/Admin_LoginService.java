package com.team.user.service;


import com.team.domain.Admin;
import com.team.domain.ResponseResult;

public interface Admin_LoginService {
    ResponseResult login(Admin admin);

    ResponseResult logout();
}
