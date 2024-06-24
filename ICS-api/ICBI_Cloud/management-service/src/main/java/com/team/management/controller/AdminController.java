package com.team.management.controller;

import com.team.domain.Admin;
import com.team.domain.User;
import com.team.management.domain.ManageResponseResult;
import com.team.management.service.AdminManageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;


/**
 * 名称AdminController
 * 描述管理员管理
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-24 11:24
 */
@RestController
@RequestMapping("/api/admin/manage")
public class AdminController {

    @Autowired
    private AdminManageService adminManageService;


    //查找全部
    @RequestMapping("/getAdmin")
    public List<Admin> getAllAdmins() {
        return adminManageService.list();// 使用list()方法获取所有用户信息
    }

    // 添加管理员
    @PostMapping("/addAdmin")
    public ManageResponseResult addAdmin(@RequestBody Admin admin) {
        return adminManageService.addAdmin(admin);

    }

    // 删除管理员
    @DeleteMapping("/delAdmin/{id}")
    public ManageResponseResult delAdmin(@PathVariable Integer id) {
        return adminManageService.delAdmin(id);

    }
}
