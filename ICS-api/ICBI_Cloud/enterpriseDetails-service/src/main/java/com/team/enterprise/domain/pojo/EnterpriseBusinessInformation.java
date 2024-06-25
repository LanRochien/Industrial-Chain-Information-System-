package com.team.enterprise.domain.pojo;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * 企业工商信息实体类
 */
@TableName(value = "enterprise_BusinessInformation")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class EnterpriseBusinessInformation {
    /**
     * 企业ID，唯一标识一个企业,
     * 同时与企业基本信息表的enterprise_id关联
     */
    @TableId(value = "enterprise_id")
    private int enterpriseId;

    /**
     * 法定代表人姓名
     */
    private String legalRepresentative;

    /**
     * 工商注册号，企业的唯一注册编号
     */
    private int businessRegistrationNumber;

    /**
     * 企业类型，如有限公司、股份有限公司等
     */
    private String companyType;

    /**
     * 注册状态，如正常、注销、吊销等
     */
    private String registrationStatus;

    /**
     * 成立日期，企业成立的日期
     */
    private Date establishmentDate;

    public String getEstablishmentDate() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        return sdf.format(establishmentDate);
    }

    /**
     * 注册资本，企业在注册时申报的资本金额
     */
    private int registeredCapital;

    /**
     * 企业的英文名称
     */
    private String englishName;

    /**
     * 企业的注册地址
     */
    private String registeredAddress;

    /**
     * 实缴资本，企业实际已经缴纳的资本金额
     */
    private Integer actualPaidInCapital;

    /**
     * 组织机构代码，企业的组织机构代码证号
     */
    private Integer organizationCode;

    /**
     * 经营范围，企业可以从事的业务活动范围
     */
    private String businessScope;
}
