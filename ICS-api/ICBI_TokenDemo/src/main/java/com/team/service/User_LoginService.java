package com.team.service;

import com.team.domain.ResponseResult;
import com.team.domain.User;

public interface User_LoginService {

    ResponseResult login(User user);

    ResponseResult logout();
}
