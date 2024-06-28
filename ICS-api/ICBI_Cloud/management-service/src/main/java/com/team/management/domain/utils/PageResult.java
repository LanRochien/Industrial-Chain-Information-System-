package com.team.management.domain.utils;

import com.team.management.domain.pojo.AddEnterprise;
import lombok.Data;

import java.util.List;

@Data
public class PageResult<T> {
    private Integer total;
    private List<AddEnterprise> enterprises;

    public PageResult(Integer total, List<AddEnterprise> enterprises) {
        this.total = total;
        this.enterprises = enterprises;
    }

}
