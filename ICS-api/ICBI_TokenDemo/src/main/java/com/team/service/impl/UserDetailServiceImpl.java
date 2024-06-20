package com.team.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.team.domain.Admin;
import com.team.domain.LoginAdmin;
import com.team.domain.LoginUser;
import com.team.domain.User;
import com.team.mapper.AdminMapper;
import com.team.mapper.UserMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Objects;

@Service
public class UserDetailServiceImpl implements UserDetailsService {

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private AdminMapper adminMapper;
    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {


        //查询用户信息
        LambdaQueryWrapper<User> queryWrapper1 = new LambdaQueryWrapper<>();
        queryWrapper1.eq(User::getUserName,username);//根据User::getUserName为column，username作为变量值
        System.out.println(userMapper.selectOne(queryWrapper1));
        User user = userMapper.selectOne(queryWrapper1);
        System.out.println("user = " + user);


        if(Objects.isNull(user)){
            throw new RuntimeException("用户名或者密码错误");
        }
        List<String> list = new ArrayList<>(Arrays.asList("test","admin"));
        // List<String> list = menuMapper.selectPermsByUserId(user.getId());
        //把数据封装成UserDetails返回
        return new LoginUser(user,list);
    }
}
