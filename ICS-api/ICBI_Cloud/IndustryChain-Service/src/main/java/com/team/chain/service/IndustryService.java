package com.team.chain.service;

import com.team.chain.domain.Industry;
import com.baomidou.mybatisplus.extension.service.IService;
import com.team.chain.domain.result.IndustryChainResult;
import com.team.chain.domain.result.IndustryESResult;
import com.team.chain.domain.result.IndustryResult;
import com.team.chain.domain.result.IndustryTotalResult;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
* @author 李政
* @description 针对表【industry】的数据库操作Service
* @createDate 2024-06-23 00:33:28
*/
public interface IndustryService extends IService<Industry> {

    //获取产业链信息
    IndustryResult GetInformation(String industrychainName);

    //获取产业统计信息
    IndustryTotalResult GetIndustryStatistic(String industrychainName, String industrychainDivision);

    //获取产业链统计概况
    IndustryChainResult GetIndustryChainStatistic(String industrychainName);

    //获取企业统计
    List<IndustryESResult> GetEnterpriseStatistics(String industrychainName);

}
