package com.team.enterprise.domain.pojo;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 专利实体类
 */
@TableName(value = "patent")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Patent {
    /**
     * 企业ID，唯一标识一个企业
     * 同时与企业基本信息表的enterprise_id关联
     */
    @TableId(value = "enterprise_id")
    private Integer enterpriseId;

    /**
     * 专利名称
     */
    private String patentName;

    /**
     * 专利类型
     */
    private String patentType;

    /**
     * 专利状态
     */
    private String patentStatus;

    /**
     * 发明人
     */
    private String inventor;

    /**
     * 申请号
     */
    private String configuration;
}
