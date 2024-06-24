package com.team.management.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.team.domain.User;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Options;

/**
* @author Alight
* @description 针对表【users】的数据库操作Mapper
* @createDate 2024-06-23 02:58:44
* @Entity com.team.management.domain.User
*/
@Mapper
public interface UserMapper extends BaseMapper<User> {

    @Insert("INSERT INTO users(user_name, password, expiration, type) VALUES(#{userName}, #{password}, #{expiration}, #{type})")
    @Options(useGeneratedKeys = true, keyProperty = "userId")
    Integer AddUser(User user);


}




