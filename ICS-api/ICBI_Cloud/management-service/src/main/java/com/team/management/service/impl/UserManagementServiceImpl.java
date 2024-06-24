package com.team.management.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.team.domain.User;
import com.team.management.mapper.UserMapper;
import com.team.management.service.UserManageService;
import org.springframework.beans.factory.annotation.Autowired;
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

    // 添加用户
    @Override
    public boolean addUser(User user) {
//        return userMapper.AddUser(user);
        //return this.save(user); // 使用MyBatis-Plus的save方法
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
