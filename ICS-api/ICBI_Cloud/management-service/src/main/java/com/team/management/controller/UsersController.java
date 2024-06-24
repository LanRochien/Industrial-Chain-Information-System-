package com.team.management.controller;

import com.team.domain.User;
import com.team.management.domain.ManageResponseResult;
import com.team.management.service.UserManageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 名称UsersController
 * 描述管理员对用户的控制
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-23 00:18
 */

@RestController
@RequestMapping("api/admin/manage")
public class UsersController {

    @Autowired
    private UserManageService userManageService;


    //查找全部
    @RequestMapping("/getUser")
    public List<User> getAllUsers() {
        return userManageService.list(); // 使用list()方法获取所有用户信息
    }

    // 添加用户
    @PostMapping("/addUser")
    public ManageResponseResult addUser(@RequestBody User user) {
        return userManageService.addUser(user);

    }

    // 删除用户
    @DeleteMapping("/delUser/{id}")
    public ManageResponseResult deleteUser(@PathVariable Integer id) {
       return userManageService.removeUser(id);

    }

    // 更新用户
    @PutMapping("/editUser")
    public ManageResponseResult updateUser(@RequestBody User user) {
        return userManageService.updateUser(user);
    }

}
