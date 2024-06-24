package com.team.management.domain;

import com.team.domain.EnterpriseBasic;
import lombok.Data;

import java.util.ArrayList;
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

    List<T>  enterpriseBasicList = new ArrayList<>();

    public EnterpriseResponseResult() {
        // 无参构造函数
        this.enterpriseBasicList = new ArrayList<>();
    }

    public EnterpriseResponseResult(Integer code, String msg,
                                    List<T> enterpriseBasicList){

        this.code = code;
        this.msg = msg;
        this.enterpriseBasicList = enterpriseBasicList;

    }


}
