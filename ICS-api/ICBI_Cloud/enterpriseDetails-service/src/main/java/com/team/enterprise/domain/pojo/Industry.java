package com.team.enterprise.domain.pojo;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
 * @TableName industry
 */
@TableName(value ="industry")
@Data
public class Industry implements Serializable {

    @TableId(value = "industry_id",type = IdType.AUTO)
    private Integer industryId;

    private String industryName;

//    private String industrychainName;

    private String industrychainDivision;

    private Integer industrychainId;

    private Integer industryPatenttotal;

    private Integer industryOutputtotal;

    private Integer industryPerformance;

    private Integer industryMarketvalue;

    private Integer industryEnterprisecount;

    private static final long serialVersionUID = 1L;
}