package com.team.chain.domain;

import lombok.Data;

@Data
public class IndustryChainTotal {
    private Integer enterprisetotals;
    private Integer performances;
    private Integer patents;

    public IndustryChainTotal(Integer enterprisetotals, Integer performances, Integer patents) {
        this.enterprisetotals = enterprisetotals;
        this.performances = performances;
        this.patents = patents;
    }
}
