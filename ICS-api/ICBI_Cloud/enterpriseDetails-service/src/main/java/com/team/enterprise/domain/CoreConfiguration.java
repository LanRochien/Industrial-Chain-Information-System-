package com.team.enterprise.domain;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 核心配置实体类
 */
@TableName(value = "core_configuration")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CoreConfiguration {
    /**
     * 企业ID，唯一标识一个企业
     * 同时与企业基本信息表的enterprise_id关联
     */
    @TableId(value = "enterprise_id")
    private int enterpriseId;

    /**
     * 核心配置信息，存储企业的核心配置数据
     */
    private String configuration;
}
