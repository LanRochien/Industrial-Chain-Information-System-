package com.team.mapper;

import com.team.domain.Admin;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
* @author 李政
* @description 针对表【admins】的数据库操作Mapper
* @createDate 2024-06-20 12:29:45
* @Entity com.team.domain.Admin
*/
@Mapper
public interface AdminMapper extends BaseMapper<Admin> {

}




