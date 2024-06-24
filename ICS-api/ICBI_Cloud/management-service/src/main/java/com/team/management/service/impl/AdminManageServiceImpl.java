package com.team.management.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.team.domain.Admin;
import com.team.domain.User;
import com.team.management.domain.ManageResponseResult;
import com.team.management.mapper.AdminMapper;
import com.team.management.mapper.UserMapper;
import com.team.management.service.AdminManageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

/**
 * 名称AdminManageServiceImpl
 * 描述
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-24 11:27
 */
@Service
public class AdminManageServiceImpl
        extends ServiceImpl<AdminMapper, Admin>
        implements AdminManageService {

    @Autowired
    private AdminMapper adminMapper;

    @Autowired
    private PasswordEncoder passwordEncoder;


    @Override
    public ManageResponseResult addAdmin(Admin admin) {
        //判断是否已经存在一个相同的用户，即用户名不能相同
        QueryWrapper<Admin> wrapper = new QueryWrapper<>();
        wrapper.eq("admin_name", admin.getAdminName());
        if (count(wrapper) > 0) {
            // 用户名已存在，返回状态码-1，错误信息msg
            return new ManageResponseResult<>(-1,"用户名已存在,不能重复");
        }

        String password = admin.getPassword();
        //使用passwordEncoder进行加密
        String encode = passwordEncoder.encode(password);
        //保存加密后的密码
        admin.setPassword(encode);
        //调用添加用户的方法
        int rows = adminMapper.addAdmin(admin);
        System.out.println("-----------------");
        System.out.println(admin);

        if(rows >= 0){
            return new ManageResponseResult<>(200,"添加成功",admin);
        }
        return new ManageResponseResult(-1,"添加管理员失败");

    }

    @Override
    public ManageResponseResult delAdmin(Integer adminId) {
        int rows = adminMapper.deleteById(adminId);//使用MyBatis-Plus的deleteById方法

        List<Admin> adminlist = list();

        System.out.println(adminlist);
        if(rows >= 0){
            return new ManageResponseResult(200,"删除成功",adminlist);
        }
        return new ManageResponseResult(-1,"删除失败");
    }

}
