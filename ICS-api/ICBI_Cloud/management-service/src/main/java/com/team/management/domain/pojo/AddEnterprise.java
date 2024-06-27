package com.team.management.domain.pojo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * 名称AddEnterprise
 * 描述用于接收添加的企业信息
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-25 11:27
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class AddEnterprise {

    private  Integer enterpriseId;

    @JsonProperty("enterprise")
    private String enterpriseName;

    @JsonProperty("phone")
    private String enterprisePhone;

    @JsonProperty("email")
    private String enterpriseEmail;

    @JsonProperty("site")
    private String enterpriseWebsite;

    @JsonProperty("district")
    private String enterpriseAddress;

    @JsonProperty("tag")
    private List<String> tagList;

    @JsonProperty("person")
    private String enterprisePerson;

    @JsonProperty("patent")
    private String enterprisePatent;

    @JsonProperty("output")
    private String enterpriseOutput;

    @JsonProperty("performance")
    private Integer enterprisePerformance;

    @JsonProperty("marketvalue")
    private String enterpriseMarketvalue;


    @JsonProperty("status")
    private String enterpriseAppear;


    //企业名
    @JsonProperty("industryName")
    private String industryName;

//
//    private String packagingProject;

    private static final long serialVersionUID = 1L;
}
