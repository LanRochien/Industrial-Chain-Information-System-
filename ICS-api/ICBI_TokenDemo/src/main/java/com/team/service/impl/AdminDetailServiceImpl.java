//package com.team.service.impl;
//
//import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
//import com.team.domain.Admin;
//import com.team.domain.LoginAdmin;
//import com.team.mapper.AdminMapper;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.security.core.userdetails.UserDetails;
//import org.springframework.security.core.userdetails.UserDetailsService;
//import org.springframework.security.core.userdetails.UsernameNotFoundException;
//import org.springframework.stereotype.Service;
//
//import java.util.ArrayList;
//import java.util.Arrays;
//import java.util.List;
//import java.util.Objects;
//
//@Service
//public class AdminDetailServiceImpl implements UserDetailsService {
//
//    @Autowired
//    private AdminMapper adminMapper;
//
//    @Override
//    public UserDetails loadUserByUsername(String adminname) throws UsernameNotFoundException {
//
//        //查询用户信息
//        LambdaQueryWrapper<Admin> queryWrapper = new LambdaQueryWrapper<>();
//        queryWrapper.eq(Admin::getAdminName,adminname);
//        Admin admin = adminMapper.selectOne(queryWrapper);
//        System.out.println("admin = " + admin);
//        //如果没有查询到用户就抛出异常
//        if(Objects.isNull(admin)){
//            throw new RuntimeException("用户名或者密码错误");
//        }
//
//        return new LoginAdmin(admin);
//    }
//}
