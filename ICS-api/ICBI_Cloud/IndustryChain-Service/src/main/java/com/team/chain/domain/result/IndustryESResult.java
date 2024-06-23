package com.team.chain.domain.result;


import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.Data;

@JsonInclude(JsonInclude.Include.NON_NULL)
@Data
public class IndustryESResult {

    private String  industryName; //产业名
    private Integer enterprisetotal; //获取企业总数
    private Integer markervaluetotal; //获取企业

    public IndustryESResult(String industryName, Integer enterprisetotal, Integer markervaluetotal) {
        this.industryName = industryName;
        this.enterprisetotal = enterprisetotal;
        this.markervaluetotal = markervaluetotal;
    }
}
