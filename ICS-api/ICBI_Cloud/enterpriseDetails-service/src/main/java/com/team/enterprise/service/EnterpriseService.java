package com.team.enterprise.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.team.domain.EnterpriseBasic;
import com.team.enterprise.domain.ResponseReuslt.BasicReponse;
import com.team.enterprise.domain.ResponseReuslt.EnterpriseList;
import com.team.enterprise.domain.ResponseReuslt.EnterpriseResponseResult;
import com.team.enterprise.domain.pojo.EnterpriseBusinessInformation;
import com.team.enterprise.domain.pojo.Patent;

import java.util.List;

public interface EnterpriseService extends IService<EnterpriseBasic> {
    List<EnterpriseList> getEnterpriseList(String inindustrychainName, String industryName);

    BasicReponse getEnterpriseBasic(String enterpriseName);

    EnterpriseBusinessInformation getBusinessInformation(String enterpriseName);

    String getCoreConfiguration(String enterpriseName);

    List<Patent> getPatent(String enterpriseName);

    String getWarp(String enterpriseName);
}
