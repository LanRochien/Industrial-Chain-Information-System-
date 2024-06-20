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
@AllArgsConstructor
@NoArgsConstructor
public class ResponseResult<T> {
    /**
     * 状态码
     */
    private String adminId;
    /**
     * 提示信息，如果有错误时，前端可以获取该字段进行提示
     */
    private String adminname;
    /**
     * 查询到的结果数据，
     */

    private String expiration;

    private String limit;

    private T token;

    private Integer code;

    private String msg;

    public ResponseResult(String adminId, String adminname, T token) {
        this.adminId = adminId;
        this.adminname = adminname;
        this.token = token;
    }

    public ResponseResult(String adminId, String adminname, String expiration, String limit, T token) {
        this.adminId = adminId;
        this.adminname = adminname;
        this.expiration = expiration;
        this.limit = limit;
        this.token = token;
    }

    public ResponseResult(Integer code, String msg){
        this.code = code;
        this.msg = msg;
    }

}