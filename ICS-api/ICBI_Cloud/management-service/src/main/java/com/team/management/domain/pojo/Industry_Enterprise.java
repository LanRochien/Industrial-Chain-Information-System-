package com.team.management.domain.pojo;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 名称InDustry_Enterprise
 * 描述产业-企业表
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-25 17:34
 */
@TableName(value = "industry_enterprise")
@Data
public class Industry_Enterprise {

    private Integer industryId;

    private Integer enterpriseId;

}
