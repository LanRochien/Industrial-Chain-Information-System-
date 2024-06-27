package com.team.management.domain.ResponseResult;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.team.domain.EnterpriseBasic;
import com.team.management.domain.pojo.AddEnterprise;
import com.team.management.domain.pojo.Tag;
import lombok.Data;

import java.util.List;

/**
 * 名称EnterpriseResponseResult
 * 描述企业管理返回类
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-24 21:24
 */

@Data
//确保只有非 null 的字段被序列化到 JSON 中。
@JsonInclude(JsonInclude.Include.NON_NULL)
public class EnterpriseResponseResult<T>{

    private Integer enterpriseId;

    private String enterpriseName;

    private Integer enterpriseRating;

    private String enterprisePatent;

    private String enterpriseOutput;

    private Integer enterprisePerformance;

    private String enterpriseMarketvalue;

    private String enterprisePhone;

    private String enterpriseEmail;

    private String enterpriseWebsite;

    private String enterpriseAddress;

    private String enterprisePerson;

    private String enterpriseAppear;

    private String tag;

    private String packagingProject;

    private Integer code;

    private String msg;


    private List<T>  enterpriseBasicList ;


    private EnterpriseBasic enterpriseBasic ;


    private AddEnterprise addEnterprise ;


    private List<String> tagList ;

    public EnterpriseResponseResult(Integer code, String msg,
                                    List<T> enterpriseBasicList){

        this.code = code;
        this.msg = msg;
        this.enterpriseBasicList = enterpriseBasicList;

    }

    public EnterpriseResponseResult(Integer code,String msg,EnterpriseBasic enterpriseBasic){
        this.code = code;
        this.msg = msg;
        this.enterpriseBasic = enterpriseBasic;

    }

    public EnterpriseResponseResult(Integer code,String msg,AddEnterprise addEnterprise){
        this.code = code;
        this.msg = msg;
        this.addEnterprise = addEnterprise;

    }


    public EnterpriseResponseResult(Integer code, String msg) {
        this.code = code;
        this.msg = msg;
    }
}
