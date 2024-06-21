package com.team.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.team.domain.Admin;
import com.team.domain.Loginer;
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
        System.out.println("UserDetailServiceImpl.............");
       // 查询用户信息
        LambdaQueryWrapper<User> queryWrapper1 = new LambdaQueryWrapper<>();
        queryWrapper1.eq(User::getUserName,username);//根据User::getUserName为column，username作为变量值
        System.out.println(userMapper.selectOne(queryWrapper1));
        User user = userMapper.selectOne(queryWrapper1);

        System.out.println(".................................");
        //查询管理员信息
        LambdaQueryWrapper<Admin> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(Admin::getAdminName,username);
        Admin admin = adminMapper.selectOne(queryWrapper);
        //用户表和管理员表都没有信息就抛出异常
        if(Objects.isNull(admin) && Objects.isNull(user)){
            throw new RuntimeException("用户名或者密码错误");
        }

        //假设这是一个给定的权限
        List<String> list = new ArrayList<>(Arrays.asList("test","admin"));
        if(Objects.isNull(admin)){ //如果是admin表里没有数据
            if(Objects.equals(user.getType(),"vip")){
                list.add("test333"); //添加权限
                for (String s : list) {
                    System.out.println(s);
                }
            }
            return new Loginer(user,list,false);
        }
        else{//如果是user表里没有数据
            return new Loginer(admin,list,true);
        }

    }
}
