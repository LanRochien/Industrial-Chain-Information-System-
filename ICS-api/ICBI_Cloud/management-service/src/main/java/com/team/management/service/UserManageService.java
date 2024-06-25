package com.team.management.service;

/**
 * 名称UserManageService
 * 描述
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-23 00:24
 */
import com.baomidou.mybatisplus.extension.service.IService;
import com.team.domain.User;
import com.team.management.domain.ResponseRusult.ManageResponseResult;


public interface UserManageService extends IService<User> {
    // 这里不需要定义任何方法，因为IService已经提供了获取所有用户信息的方法


    // 添加用户
    ManageResponseResult addUser(User user);

    // 删除用户
    ManageResponseResult removeUser(Integer userId);

    // 更新用户
    ManageResponseResult updateUser(User user);
}

