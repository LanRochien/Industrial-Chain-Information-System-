package com.team.chain.domain.result;


import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.Data;

@JsonInclude(JsonInclude.Include.NON_NULL)
@Data
public class IndustryTotalResult<T>{

    private T enterprise; //注册企业统计

    private T performance; //上市公司业绩

    private T patents; //专利情况

    public IndustryTotalResult(T enterprise, T performance, T patents) {
        this.enterprise = enterprise;
        this.performance = performance;
        this.patents = patents;
    }
}
