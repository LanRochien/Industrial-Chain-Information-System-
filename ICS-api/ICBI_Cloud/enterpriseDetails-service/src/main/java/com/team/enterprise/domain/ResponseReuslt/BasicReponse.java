package com.team.enterprise.domain.ResponseReuslt;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * 名称BasicReponse
 * 描述基本信息返回，没有包装项目
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-26 12:26
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class BasicReponse {

    /**
     * 企业名
     * 对应 enterprise_basic 表中的 enterprise_name 字段
     */
    private String enterpriseName;

    /**
     * 企业评分
     * 对应 enterprise_basic 表中的 enterprise_rating 字段
     */
    private Integer enterpriseRating;

    /**
     * 企业电话
     * 对应 enterprise_basic 表中的 enterprise_phone 字段
     */
    private String enterprisePhone;

    /**
     * 企业邮箱
     * 对应 enterprise_basic 表中的 enterprise_email 字段
     */
    private String enterpriseEmail;

    /**
     * 企业网址
     * 对应 enterprise_basic 表中的 enterprise_website 字段
     */
    private String enterpriseWebsite;

    /**
     * 企业地址
     * 对应 enterprise_basic 表中的 enterprise_address 字段
     */
    private String enterpriseAddress;


    /**
     * 企业标签
     * 对应 enterprise_basic 表中的 tag 字段
     */
    private List<String> tagList;

    /**
     * 企业联系人
     * 对应 enterprise_basic 表中的 enterprise_person 字段
     */
    private String enterprisePerson;

    /**
     * 企业专利数
     * 对应 enterprise_basic 表中的 enterprise_patent 字段
     */
    private String enterprisePatent;

    /**
     * 企业产值
     * 对应 enterprise_basic 表中的 enterprise_output 字段
     */
    private String enterpriseOutput;

    /**
     * 企业业绩
     * 对应 enterprise_basic 表中的 enterprise_performance 字段
     */
    private Integer enterprisePerformance;

    /**
     * 企业市值
     * 对应 enterprise_basic 表中的 enterprise_marketvalue 字段
     */
    private String enterpriseMarketvalue;

    /**
     * 企业是否上市
     * 对应 enterprise_basic 表中的一个描述性字段，如 enterprise_appear
     */
    private String enterpriseAppear;

    /**
    * 企业图标
    * */
    private String imageUrl;

    private static final long serialVersionUID = 1L;


//    //企业名
//    private String industryName;

//
//    private String packagingProject;

}
