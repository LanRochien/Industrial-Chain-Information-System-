package com.team.chain.domain.result;
import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.Data;

@JsonInclude(JsonInclude.Include.NON_NULL)
@Data
public class IndustryChainResult<T>{

    private Integer enterprisetotal;//企业总量

    private Integer outputtotal; //产业总量

    private Integer patenttotal; //专利总数

    public IndustryChainResult(Integer enterprisetotal, Integer outputtotal, Integer patenttotal) {
        this.enterprisetotal = enterprisetotal;
        this.outputtotal = outputtotal;
        this.patenttotal = patenttotal;
    }
}
