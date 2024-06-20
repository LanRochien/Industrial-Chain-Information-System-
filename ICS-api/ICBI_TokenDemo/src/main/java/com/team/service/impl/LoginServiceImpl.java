package com.team.service.impl;

import com.team.domain.Admin;
import com.team.domain.LoginAdmin;
import com.team.domain.ResponseResult;
import com.team.service.LoginService;
import com.team.utils.JwtUtil;
import com.team.utils.RedisCache;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

@Service
public class LoginServiceImpl implements LoginService {


    @Autowired
    private AuthenticationManager authenticationManager;

    @Autowired
    private RedisCache redisCache;

    @Override
    public ResponseResult login(Admin admin) {
        //AuthenticationManager authenticate进行用户认证
        UsernamePasswordAuthenticationToken authenticationToken = new UsernamePasswordAuthenticationToken(admin.getAdminName(),admin.getPassword());
        Authentication authenticate = authenticationManager.authenticate(authenticationToken);
        //如果认证没通过，给出对应的提示
        if(Objects.isNull(authenticate)){
            throw new RuntimeException("登录失败");
        }

        //如果认证通过了，使用userid生成一个jwt jwt存入ResponseResult返回
        LoginAdmin loginAdmin = (LoginAdmin) authenticate.getPrincipal();
        String adminid = loginAdmin.getAdmin().getAdminId().toString();
        String jwt = JwtUtil.createJWT(adminid);
        Map<String,String> map = new HashMap<>();
        map.put("token",jwt);
        //把完整的用户信息存入redis  userid作为key
        redisCache.setCacheObject("login:"+adminid,loginAdmin);
        return new ResponseResult(200,"登录成功",map);

    }
}
