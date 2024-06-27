package com.team.management.service;


import com.baomidou.mybatisplus.extension.service.IService;
import com.team.domain.EnterpriseBasic;
import com.team.management.domain.ResponseResult.EnterpriseResponseResult;
import com.team.management.domain.pojo.AddEnterprise;

import java.util.List;


public interface EntepriseService extends IService<EnterpriseBasic> {
    EnterpriseResponseResult AddEnterprise(AddEnterprise addEnterprise) ;

    EnterpriseResponseResult delEnterprise(String enterpriseName);

    List<AddEnterprise> GetAllEnterprise();
}
