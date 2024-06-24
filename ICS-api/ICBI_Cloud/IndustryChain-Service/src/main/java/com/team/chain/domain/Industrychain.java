package com.team.chain.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import lombok.Data;

/**
 * @TableName industrychain
 */
@TableName(value ="industrychain")
@Data
public class Industrychain implements Serializable {
    private Integer industrychainId;

    private String industrychainName;

    private static final long serialVersionUID = 1L;
}