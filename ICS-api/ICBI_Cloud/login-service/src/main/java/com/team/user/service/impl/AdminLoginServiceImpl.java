package com.team.user.service.impl;

import com.team.domain.Admin;
import com.team.domain.Loginer;
import com.team.domain.ResponseResult;
import com.team.user.service.Admin_LoginService;

import com.team.utils.JwtUtil;
import com.team.user.utils.RedisCache;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Objects;
import java.util.concurrent.TimeUnit;


@Service
public class AdminLoginServiceImpl implements Admin_LoginService {

    @Autowired
    private AuthenticationManager authenticationManager;

    @Autowired
    private RedisCache redisCache;

    @Transactional
    @Override
    public ResponseResult login(Admin admin) {
        //AuthenticationManager authenticate进行用户认证
        UsernamePasswordAuthenticationToken authenticationToken = new UsernamePasswordAuthenticationToken(admin.getAdminName(),admin.getPassword());
        Authentication authenticate = authenticationManager.authenticate(authenticationToken);
        //如果认证没通过，给出对应的提示
        if(Objects.isNull(authenticate)){
            throw new RuntimeException("登录失败");
        }

        //如果认证通过了，使用id生成一个jwt jwt存入ResponseResult返回
        Loginer loginer = (Loginer) authenticate.getPrincipal();
        String adminid = loginer.getAdmin().getAdminId().toString(); //获取用户id
        String adminname = loginer.getAdmin().getAdminName(); //获取用户名
        String jwt = JwtUtil.createJWT(adminid);//根据用户id生产jwt
        //把完整的用户信息存入redis userid作为key
        redisCache.setCacheObject("loginadmin:"+adminid,loginer);
        //给注入的redis键值对设置有效时间
        redisCache.expire("loginadmin:"+adminid,1, TimeUnit.DAYS);
        return new ResponseResult(adminid,adminname,jwt);
    }

    @Transactional
    @Override
    public ResponseResult logout() {

        //获取SecurityContextHolder中的用户id
        //会调用Loginner的getUserName()方法，由于没有使用/api/admin登录是不会在SecurityContextHolder中生成user的，所以将其特判以避免出现null
        UsernamePasswordAuthenticationToken authentication = (UsernamePasswordAuthenticationToken) SecurityContextHolder.getContext().getAuthentication();
        Loginer loginer = (Loginer) authentication.getPrincipal();
        Integer adminid = loginer.getAdmin().getAdminId();
        System.out.println("............");
        //删除redis中的值
        redisCache.deleteObject("loginadmin:"+adminid);
        return new ResponseResult(200,"管理员退出");
    }
}
