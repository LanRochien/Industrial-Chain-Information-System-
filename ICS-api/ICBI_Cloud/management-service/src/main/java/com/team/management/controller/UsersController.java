package com.team.management.controller;

import com.team.domain.User;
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
    public ResponseEntity<Object> addUser(@RequestBody User user) {
        boolean success = userManageService.addUser(user);
        if (success) {
            //它将返回一个包含用户对象的ResponseEntity，状态码为200 OK。
            return ResponseEntity.ok(user);
        } else {
            //添加失败，它将返回一个状态码为500 Internal Server Error的ResponseEntity。
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }

    }

    // 删除用户
    @DeleteMapping("/delUser/{id}")
    public ResponseEntity<Void> deleteUser(@PathVariable Integer id) {
        boolean success = userManageService.removeUser(id);
        if (success) {
            return new ResponseEntity<>(HttpStatus.NO_CONTENT);
        } else {
            return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
    }

    // 更新用户
    @PutMapping("/editUser")
    public boolean updateUser(@RequestBody User user) {
        return userManageService.updateUser(user);
    }

}
