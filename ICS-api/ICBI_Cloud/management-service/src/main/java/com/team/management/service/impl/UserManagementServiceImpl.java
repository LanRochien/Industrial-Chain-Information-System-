package com.team.management.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.team.domain.User;
import com.team.management.mapper.UserMapper;
import com.team.management.service.UserManageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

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
    public boolean addUser(User user) {
//        return userMapper.AddUser(user);
        //return this.save(user); // 使用MyBatis-Plus的save方法

        //判断是否已经存在一个相同的用户，即用户名不能相同
        QueryWrapper<User> wrapper = new QueryWrapper<>();
        wrapper.eq("user_name", user.getUserName());
        if (count(wrapper) > 0) {
            // 用户名已存在，返回 false
            return false;
        }

        String password = user.getPassword();
        //使用passwordEncoder进行加密
        String encode = passwordEncoder.encode(password);
        //保存加密后的密码
        user.setPassword(encode);
        int rows = userMapper.AddUser(user);

        if(rows >= 0){
            return true;
        }
        return false;
    }

    // 删除用户
    @Override
    public boolean removeUser(Integer userId) {
        int rows =  userMapper.deleteById(userId);//使用MyBatis-Plus的deleteById方法

        List<User> userList;
        userList = list();
        System.out.println(userList);
        if(rows >= 0){
            return true;
        }
        return false;
    }

    // 更新用户
    @Override
    public boolean updateUser(User user) {
        return this.updateById(user); // 使用MyBatis-Plus的updateById方法
    }

}
