package com.team.user.service.impl;

import com.team.domain.Loginer;
import com.team.user.service.User_LoginService;
import com.team.domain.ResponseResult;
import com.team.domain.User;
import com.team.utils.JwtUtil;
import com.team.user.utils.RedisCache;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Objects;
import java.util.concurrent.TimeUnit;

@Transactional
@Service
public class UserLoginServiceImpl implements User_LoginService {


    @Autowired
    private AuthenticationManager authenticationManager;

    @Autowired
    private RedisCache redisCache;


    @Transactional
    //用户登录
    @Override
    public ResponseResult login(User user) {
        //AuthenticationManager authenticate进行用户认证'
        UsernamePasswordAuthenticationToken authenticationToken = new UsernamePasswordAuthenticationToken(user.getUserName(),user.getPassword());
        Authentication authenticate;
        try {
            authenticate = authenticationManager.authenticate(authenticationToken);
        } catch (AuthenticationException ex) {
            return new ResponseResult(-1,"账号或者密码错误");
        }

        //如果认证通过了，使用id生成一个jwt jwt存入ResponseResult返回
        Loginer loginuser = (Loginer) authenticate.getPrincipal();

        if(Objects.isNull(loginuser.getUser())){
            return new ResponseResult(-1,"账号或者密码错误");
        }

        String userid = loginuser.getUser().getUserId().toString(); //获取用户id
        String username = loginuser.getUser().getUserName(); //获取用户名
        String type = loginuser.getUser().getType(); //获取用户类型

        // 创建一个 SimpleDateFormat 对象来定义日期格式
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date expiration = loginuser.getUser().getExpiration(); //获取时间
        // 使用 SimpleDateFormat 对象格式化日期
        String formattedDate = sdf.format(expiration);
        String jwt = JwtUtil.createJWT(userid);//根据用户id生产jwt
        //把完整的用户信息存入redis userid作为key
        redisCache.setCacheObject("loginuser:"+userid,loginuser);
        //给注入的redis键值对设置有效时间
        redisCache.expire("loginuser:"+userid,1,TimeUnit.DAYS);

        return new ResponseResult(userid,username,formattedDate,type,jwt);

    }


    @Transactional
    //用户退出
    @Override
    public ResponseResult logout() {
        //获取SecurityContextHolder中的用户id
        UsernamePasswordAuthenticationToken authentication = (UsernamePasswordAuthenticationToken) SecurityContextHolder.getContext().getAuthentication();
        Loginer loginer = (Loginer) authentication.getPrincipal();
        Integer userid = loginer.getUser().getUserId();
        //删除redis中的值
        redisCache.deleteObject("loginuser:"+userid);
        return new ResponseResult(200,"用户退出");
    }
}
