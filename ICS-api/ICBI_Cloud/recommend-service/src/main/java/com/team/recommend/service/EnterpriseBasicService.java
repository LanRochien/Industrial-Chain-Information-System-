package com.team.recommend.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.team.domain.EnterpriseBasic;
import com.team.recommend.domain.EnterpriseResult;

import java.util.List;

/**
* @author 李政
* @description 针对表【enterprise_basic】的数据库操作Service
* @createDate 2024-06-23 23:57:54
*/
public interface EnterpriseBasicService extends IService<EnterpriseBasic> {

    //获取产业链划分企业推荐
    List<EnterpriseBasic> GetIndustryChainPart(String industrychainName, String industrychainDivision);

    //获得本地企业推荐
    List<EnterpriseBasic> GetEnterpriseLocal(String industrychainName, String industryName);

    //获取重点招商企业推荐表
    List<EnterpriseBasic> GetEnterpriseKey(String industrychainName, String industryName);

    //获取企业市值排名
    List<EnterpriseResult> GetEnterpriseMarkValue(String industrychainName);

    //获取龙头企业推荐
    List<EnterpriseResult> GetEnterpriseLeader(String industrychainName);
}
