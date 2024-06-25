package com.team.management.domain.pojo;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import lombok.Data;

/**
 * @TableName industry
 */
@TableName(value ="industry")
@Data
public class Industry implements Serializable {
    private Integer industryId;

    private String industryName;

    private String industrychainName;

    private String industrychainDivision;

    private Integer industrychainId;

    private Integer industryPatenttotal;

    private Integer industryOutputtotal;

    private Integer industryPerformance;

    private Integer industryMarketvalue;

    private Integer industryEnterprisecount;

    private static final long serialVersionUID = 1L;

//    public Object getTableName() {
//    }
}