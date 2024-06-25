package com.team.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * @TableName users
 */
@TableName(value ="users")
@Data
public class User implements Serializable {

    //标识主键
    @TableId(value = "user_id",type = IdType.AUTO)
    private Integer userId;

    //用户名
    private String userName;

    private String password;

    private Date expiration;

    public String getExpiration() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        return sdf.format(expiration);
    }

    //用户类型（0管理员，1普通用户）
    private String type;

    private static final long serialVersionUID = 1L;

}