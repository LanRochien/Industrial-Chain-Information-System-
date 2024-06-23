package com.team.chain.service;

import com.team.chain.domain.Industry;
import com.baomidou.mybatisplus.extension.service.IService;
import com.team.chain.domain.IndustryResult;
import com.team.chain.domain.IndustryTotalResult;
import com.team.chain.domain.Industrychain;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

/**
* @author 李政
* @description 针对表【industry】的数据库操作Service
* @createDate 2024-06-23 00:33:28
*/
public interface IndustryService extends IService<Industry> {

    IndustryResult GetInformation(@Param("industrychainName") String industrychainName);

    IndustryTotalResult GetIndustryStatistic(String industrychainName, String industrychainDivision);

    IndustryTotalResult GetIndustryChainStatistic(String industrychainName);
}
