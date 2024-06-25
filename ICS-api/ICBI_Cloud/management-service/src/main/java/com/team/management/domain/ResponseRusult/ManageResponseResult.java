package com.team.management.domain.ResponseRusult;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.team.domain.Admin;
import com.team.domain.User;
import lombok.Data;

import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * 名称ManageResponseResult
 * 描述后台管理的响应类
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-23 22:52
 */
@JsonInclude(JsonInclude.Include.NON_NULL)
@Data
public class ManageResponseResult <T>{

    //管理员id
    private Integer adminId;

    //管理员账户
    private String adminName;

    //密码
    private String password;

    //用户id
    private Integer userId;

    //用户名
    private String userName;

    //用户到期时间
//    @JsonFormat(shape = JsonFormat.Shape.STRING, pattern = "yyyy-MM-dd")
    private String expiration;

    //用户类型
    private String type;

    private Integer code;

    private String msg;

    private T data;



    //返回管理员信息
    public ManageResponseResult(Admin admin) {
        this.adminId = admin.getAdminId();
        this.adminName = admin.getAdminName();
        this.password = admin.getPassword();

    }

    //返回用户信息
    public ManageResponseResult(User user) {
        this.userId = user.getUserId();
        this.userName = user.getUserName();
        this.expiration = String.valueOf(user.getExpiration());
        System.out.println("************");
        System.out.println(this.expiration);
        this.type = user.getType();
        this.password = user.getPassword();
    }

    //删除后返回当前全部信息
    public  ManageResponseResult(Integer code,String msg,T data){
        this.code = code;
        this.msg = msg;
        this.data = data;
    }


    //失败时，code置为-1，错误信息放在msg中
    public ManageResponseResult(Integer code, String msg){
        this.code = code;
        this.msg = msg;
    }

}
