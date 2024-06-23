package com.team.user.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
 * @TableName admins
 */
@TableName(value ="admins")
@Data
public class Admin implements Serializable {

    //admin_id
    @TableId(value = "admin_id",type = IdType.AUTO)
    private Integer adminId;

    //admin_name
    private String adminName;

    //password
    private String password;

//    private static final long serialVersionUID = 1L;

    public String getName() {
        return adminName;
    }
}