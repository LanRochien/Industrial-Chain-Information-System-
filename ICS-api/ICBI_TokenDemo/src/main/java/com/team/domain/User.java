package com.team.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import java.util.Date;
import lombok.Data;

/**
 * @TableName users
 */
@TableName(value ="users")
@Data
public class User implements Serializable {

    //标识主键
    @TableId
    private Integer userId;

    //用户名
    private String userName;

    private String password;

    private Date expiration;

    //用户类型（0管理员，1普通用户）
    private String type;

    private static final long serialVersionUID = 1L;

}