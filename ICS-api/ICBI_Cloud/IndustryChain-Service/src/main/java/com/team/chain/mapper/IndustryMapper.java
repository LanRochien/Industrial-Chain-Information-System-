package com.team.chain.mapper;

import com.team.chain.domain.Industry;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.team.chain.domain.result.IndustryChainResult;
import com.team.chain.domain.result.IndustryESResult;
import org.apache.ibatis.annotations.MapKey;

import java.util.List;

/**
* @author 李政
* @description 针对表【industry】的数据库操作Mapper
* @createDate 2024-06-23 00:33:28
* @Entity com.team.chain.domain.Industry
*/
public interface IndustryMapper extends BaseMapper<Industry> {
     @MapKey("industrychain_name")
     List<Industry> getInformation(String industryService);

     List<Industry> GetIndustryStatistic(String industrychainName, String industrychainDivision);

     IndustryChainResult GetIndustryChainStatistic(String industrychainName);

     List<IndustryESResult> GetEnterpriseStatistics(String industrychainName);

}




