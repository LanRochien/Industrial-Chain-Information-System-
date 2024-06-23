package com.team.chain.domain;


import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.Data;

@JsonInclude(JsonInclude.Include.NON_NULL)
@Data
public class IndustryTotalResult<T>{
    private T enterprisetotal;
    private T performancetotal;
    private T patenttotal;

    public IndustryTotalResult(T enterprisetotal, T performancetotal, T patenttotal) {
        this.enterprisetotal = enterprisetotal;
        this.performancetotal = performancetotal;
        this.patenttotal = patenttotal;
    }
}
