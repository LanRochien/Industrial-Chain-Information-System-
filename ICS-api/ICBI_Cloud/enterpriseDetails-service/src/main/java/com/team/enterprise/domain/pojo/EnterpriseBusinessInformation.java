package com.team.enterprise.domain.pojo;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;

import java.text.SimpleDateFormat;
import java.util.Date;

@TableName(value = "enterprise_businessinformation")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class EnterpriseBusinessInformation {

    /**
     * 企业ID
     * 对应 enterprise_BusinessInformation 表中的 enterprise_id 字段
     */
    private Integer enterpriseId;

    /**
     * 法定代表人
     * 对应 enterprise_BusinessInformation 表中的 legal_representative 字段
     */
    private String legalRepresentative;

    /**
     * 工商注册号
     * 对应 enterprise_BusinessInformation 表中的 business_registration_number 字段
     */
    private Integer businessRegistrationNumber;

    /**
     * 企业类型
     * 对应 enterprise_BusinessInformation 表中的 company_type 字段
     */
    private String companyType;

    /**
     * 登记状态
     * 对应 enterprise_BusinessInformation 表中的 registration_status 字段
     */
    private String registrationStatus;

    /**
     * 成立日期
     * 对应 enterprise_BusinessInformation 表中的 establishment_date 字段
     */
    private Date establishmentDate;

    public String getEstablishmentDate(){
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        return sdf.format(establishmentDate);
    }


    /**
     * 注册资本
     * 对应 enterprise_BusinessInformation 表中的 registered_capital 字段
     */
    private Integer registeredCapital;

    /**
     * 英文名称
     * 对应 enterprise_BusinessInformation 表中的 english_name 字段
     */
    private String englishName;

    /**
     * 注册地址
     * 对应 enterprise_BusinessInformation 表中的 registered_address 字段
     */
    private String registeredAddress;

    /**
     * 实缴资本
     * 对应 enterprise_BusinessInformation 表中的 actual_paid_in_capital 字段
     */
    private Integer actualPaidInCapital;

    /**
     * 组织机构代码
     * 对应 enterprise_BusinessInformation 表中的 organization_code 字段
     */
    private Integer organizationCode;

    /**
     * 经营范围
     * 对应 enterprise_BusinessInformation 表中的 business_scope 字段
     */
    private String businessScope;

    private static final long serialVersionUID = 1L;
}
