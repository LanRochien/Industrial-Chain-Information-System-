package com.team.management.mapper;

import com.alibaba.nacos.shaded.org.checkerframework.checker.units.qual.A;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.team.domain.Admin;
import com.team.domain.User;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Options;

@Mapper
public interface AdminMapper extends BaseMapper<Admin> {

    @Insert("INSERT INTO admins(admin_name, password) VALUES(#{adminName}, #{password})")
    @Options(useGeneratedKeys = true, keyProperty = "adminId")
    Integer addAdmin(Admin admin);
}
