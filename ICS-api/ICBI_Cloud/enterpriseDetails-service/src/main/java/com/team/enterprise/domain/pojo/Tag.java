package com.team.enterprise.domain.pojo;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 名称Tag
 * 描述标签实体类
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-25 11:07
 */
@TableName(value = "tags")
@Data
public class Tag {

    //企业id,设为外键
    private Integer enterpriseId;

    //标签
    private String tag;
}
