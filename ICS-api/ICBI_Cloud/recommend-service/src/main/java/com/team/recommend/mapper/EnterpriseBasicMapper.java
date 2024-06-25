package com.team.recommend.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.team.domain.EnterpriseBasic;
import com.team.recommend.domain.EnterpriseResult;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
* @author 李政
* @description 针对表【enterprise_basic】的数据库操作Mapper
* @createDate 2024-06-23 23:57:54
* @Entity com.team.recommend.domain.EnterpriseBasic
*/
@Mapper
public interface EnterpriseBasicMapper extends BaseMapper<EnterpriseBasic> {

    List<EnterpriseBasic> GetIndustryChainPart(String industrychainName, String industrychainDivision);

    List<EnterpriseBasic> GetEnterpriseLocal(String industrychainName, String industryName);

    List<EnterpriseBasic> GetEnterpriseKey(String industrychainName, String industryName);

    List<EnterpriseResult> GetEnterpriseMarkValue(String industrychainName);

    List<EnterpriseResult> GetEnterpriseLeader(String industrychainName);
}




