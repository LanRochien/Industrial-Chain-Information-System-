package com.team.service;

import com.team.domain.Admin;
import com.team.domain.ResponseResult;

public interface LoginService {

    public ResponseResult login(Admin admin);
}
