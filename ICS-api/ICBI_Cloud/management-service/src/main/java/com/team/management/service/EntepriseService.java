package com.team.management.service;


import com.baomidou.mybatisplus.extension.service.IService;
import com.team.domain.EnterpriseBasic;
import com.team.management.domain.ResponseRusult.EnterpriseResponseResult;
import com.team.management.domain.pojo.AddEnterprise;


public interface EntepriseService extends IService<EnterpriseBasic> {
    EnterpriseResponseResult AddEnterprise(AddEnterprise addEnterprise) ;
}
