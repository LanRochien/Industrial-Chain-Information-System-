package com.team.enterprise.domain.ResponseReuslt;

import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 名称EnterpriseList
 * 描述企业列表
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-25 17:09
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
//确保只有非 null 的字段被序列化到 JSON 中。
//@JsonInclude(JsonInclude.Include.NON_NULL)
public class EnterpriseList {

    //企业名
    private String  enterpriseName;

    //产业名
    private String industryName;

    //联系人
    private String enterprisePerson;

    //联系电话
    private String enterprisePhone;

    //评分
    private Integer enterpriseRating;

    //响应代码
    private Integer code;

    //响应信息
    private String msg;

    public EnterpriseList(Integer code,String msg){
        this.code = code;
        this.msg = msg;

    }

}
