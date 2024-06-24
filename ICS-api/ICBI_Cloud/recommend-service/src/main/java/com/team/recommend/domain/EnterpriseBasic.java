package com.team.recommend.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import lombok.Data;

/**
 * @TableName enterprise_basic
 */
@TableName(value ="enterprise_basic")
@Data
public class EnterpriseBasic implements Serializable {


    @TableId(value = "enterprise_id",type = IdType.AUTO)
    private Integer enterpriseId;

    private String enterpriseName;

    private Integer enterpriseRating;

    private String enterprisePatent;

    private String enterpriseOutput;

    private Integer enterprisePerformance;

    private String enterpriseMarketvalue;

    private String enterprisePhone;

    private String enterpriseEmail;

    private String enterpriseWebsite;

    private String enterpriseAddress;

    private String enterprisePerson;

    private String enterpriseAppear;

    private String tag;

    private String packagingProject;

    private static final long serialVersionUID = 1L;
}