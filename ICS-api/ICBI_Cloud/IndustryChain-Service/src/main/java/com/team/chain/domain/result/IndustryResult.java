package com.team.chain.domain.result;


import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.Data;

@JsonInclude(JsonInclude.Include.NON_NULL)
@Data
public class IndustryResult<T> {
    private T top;
    private T mid;
    private T bottom;

    public IndustryResult(T top, T mid, T bottom) {
        this.top = top;
        this.mid = mid;
        this.bottom = bottom;
    }
}
