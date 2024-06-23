package com.team.domain;

import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

/**
 * @Author 三更  B站： https://space.bilibili.com/663528522
 */
@JsonInclude(JsonInclude.Include.NON_NULL)
@Data
public class ResponseResult<T> {

    //管理员id
    private String adminid;

    //管理员账户
    private String adminname;

    //用户id
    private String userid;

    //用户账号
    private String username;

    //用户到期时间
    private String expiration;

    //用户限制
    private String limit;

    private T token;

    private Integer code;

    private String msg;

    //返回管理员信息
    public ResponseResult(String adminid, String adminname, T token) {
        this.adminid = adminid;
        this.adminname = adminname;
        this.token = token;
    }

    //返回用户信息
    public ResponseResult(String userid, String username, String expiration, String limit, T token) {
        this.userid = userid;
        this.username = username;
        this.expiration = expiration;
        this.limit = limit;
        this.token = token;
    }

    public ResponseResult(Integer code, String msg){
        this.code = code;
        this.msg = msg;
    }

}