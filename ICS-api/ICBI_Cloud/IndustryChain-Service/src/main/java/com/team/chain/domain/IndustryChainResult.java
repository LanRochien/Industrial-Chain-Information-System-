package com.team.chain.domain;
import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.Data;

@JsonInclude(JsonInclude.Include.NON_NULL)
@Data
public class IndustryChainResult<T>{

    private Integer enterprisetotal;
    private Integer outputtotal;
    private Integer patenttotal;

    public IndustryChainResult(Integer enterprisetotal, Integer outputtotal, Integer patenttotal) {
        this.enterprisetotal = enterprisetotal;
        this.outputtotal = outputtotal;
        this.patenttotal = patenttotal;
    }
}
