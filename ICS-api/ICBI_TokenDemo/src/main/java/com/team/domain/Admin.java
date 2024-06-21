package com.team.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import lombok.Data;

/**
 * @TableName admins
 */
@TableName(value ="admins")
@Data
public class Admin implements Serializable {

    //admin_id
    private Integer adminId;

    //admin_name
    private String adminName;

    //password
    private String password;

    private static final long serialVersionUID = 1L;

    public String getName() {
        return adminName;
    }
}