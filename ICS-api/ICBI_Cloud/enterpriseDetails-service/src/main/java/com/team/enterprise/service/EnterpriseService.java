package com.team.enterprise.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.team.domain.EnterpriseBasic;
import com.team.enterprise.domain.ResponseReuslt.EnterpriseList;

import java.util.List;

public interface EnterpriseService extends IService<EnterpriseBasic> {
    List<EnterpriseList> getEnterpriseList(String inindustrychainName, String industryName);
}
