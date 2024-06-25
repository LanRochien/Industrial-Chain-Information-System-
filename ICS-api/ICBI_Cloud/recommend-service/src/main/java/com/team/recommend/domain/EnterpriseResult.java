package com.team.recommend.domain;

import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@JsonInclude(JsonInclude.Include.NON_NULL)
@Data
@AllArgsConstructor
@NoArgsConstructor
public class EnterpriseResult {

    //企业名
    private String enterpriseName;

    //产业名
    private String industryName;

    //企业评分
    private Integer enterpriseRating;

    //企业业绩
    private Integer enterprisePerformance;

    //企业市值
    private String enterpriseMarketvalue;

}
