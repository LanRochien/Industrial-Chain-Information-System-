package com.team.management.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.team.domain.Admin;
import com.team.domain.User;
import com.team.management.domain.ManageResponseResult;


public interface AdminManageService extends IService<Admin> {
    // 这里不需要定义任何方法，因为IService已经提供了获取所有管理员信息的方法


    ManageResponseResult addAdmin(Admin admin);

    ManageResponseResult delAdmin(Integer adminId);
}
