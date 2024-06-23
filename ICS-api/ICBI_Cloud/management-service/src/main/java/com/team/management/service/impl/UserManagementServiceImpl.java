package com.team.management.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.team.domain.User;
import com.team.management.domain.ManageResponseResult;
import com.team.management.mapper.UserMapper;
import com.team.management.service.UserManageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

/**
 * 名称UserManagementServiceImpl
 * 描述
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-23 00:37
 */
@Service
public class UserManagementServiceImpl
        extends ServiceImpl<UserMapper, User>
        implements UserManageService {
    // 这里不需要额外实现方法，因为ServiceImpl已经实现了获取所有用户信息的方法

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private PasswordEncoder passwordEncoder;


    // 添加用户
    @Override
    public ManageResponseResult addUser(User user) {
//        return userMapper.AddUser(user);
        //return this.save(user); // 使用MyBatis-Plus的save方法

        //判断是否已经存在一个相同的用户，即用户名不能相同
        QueryWrapper<User> wrapper = new QueryWrapper<>();
        wrapper.eq("user_name", user.getUserName());
        if (count(wrapper) > 0) {
            // 用户名已存在，返回状态码-1，错误信息msg
            return new ManageResponseResult<>(-1,"用户名已存在,不能重复");
        }

        String password = user.getPassword();
        //使用passwordEncoder进行加密
        String encode = passwordEncoder.encode(password);
        //保存加密后的密码
        user.setPassword(encode);
        //调用添加用户的方法
        int rows = userMapper.AddUser(user);
        System.out.println("-----------------");
        System.out.println(user);

        if(rows >= 0){
            return new ManageResponseResult<>(200,"添加成功",user);
        }
        return new ManageResponseResult(-1,"添加用户失败");
    }

    // 删除用户
    @Override
    public ManageResponseResult removeUser(Integer userId) {
        int rows =  userMapper.deleteById(userId);//使用MyBatis-Plus的deleteById方法

        List<User> userList = new ArrayList<>();
        userList = list();
        System.out.println(userList);
        if(rows >= 0){
            return new ManageResponseResult(200,"删除成功",userList);
        }
        return new ManageResponseResult(-1,"删除失败");
    }

    // 更新用户
    @Override
    public ManageResponseResult updateUser(User user) {
        // 使用MyBatis-Plus的updateById方法,进行数据库信息修改
        boolean flag =  this.updateById(user);
        LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
        //通过userId获取User
        wrapper.eq(User::getUserId,user.getUserId());

        //保证我的user是从数据库查到的，而不是前端传回
        user = getOne(wrapper);

        String password = user.getPassword();
        //使用passwordEncoder进行加密
        String encode = passwordEncoder.encode(password);
        //保存加密后的密码
        user.setPassword(encode);

        //如果修改成功
        if(flag){
            return new ManageResponseResult<>(200,"修改信息成功",user);
        }
        return new ManageResponseResult<>(-1,"修改失败");

    }

}
