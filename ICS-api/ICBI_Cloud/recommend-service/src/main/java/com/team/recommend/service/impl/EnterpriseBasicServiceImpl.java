package com.team.recommend.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.team.domain.EnterpriseBasic;
import com.team.recommend.domain.EnterpriseResult;
import com.team.recommend.service.EnterpriseBasicService;
import com.team.recommend.mapper.EnterpriseBasicMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
* @author 李政
* @description 针对表【enterprise_basic】的数据库操作Service实现
* @createDate 2024-06-23 23:57:54
*/
@Service
public class EnterpriseBasicServiceImpl extends ServiceImpl<EnterpriseBasicMapper, EnterpriseBasic>
    implements EnterpriseBasicService{

    @Autowired
    private EnterpriseBasicMapper enterpriseBasicMapper;

    //获取产业链划分企业推荐
    @Override
    public List<EnterpriseBasic> GetIndustryChainPart(String industrychainName, String industrychainDivision) {

        List<EnterpriseBasic> enterpriseBasicList = enterpriseBasicMapper.GetIndustryChainPart(industrychainName,industrychainDivision);
        for (EnterpriseBasic enterpriseBasic : enterpriseBasicList) {
            System.out.println(enterpriseBasic);
        }

        return enterpriseBasicList;
    }

    //获得本地企业推荐
    @Override
    public List<EnterpriseBasic> GetEnterpriseLocal(String industrychainName, String industryName) {
        List<EnterpriseBasic> enterpriseBasicList  = enterpriseBasicMapper.GetEnterpriseLocal(industrychainName,industryName);
        return enterpriseBasicList;
    }

    //获取重点招商企业推荐表
    @Override
    public List<EnterpriseBasic> GetEnterpriseKey(String industrychainName, String industryName) {
        List<EnterpriseBasic> enterpriseBasicList  = enterpriseBasicMapper.GetEnterpriseKey(industrychainName,industryName);
        return enterpriseBasicList;
    }

    //获取企业市值排名
    @Override
    public List<EnterpriseResult> GetEnterpriseMarkValue(String industrychainName) {
        List<EnterpriseResult> enterpriseBasicList = enterpriseBasicMapper.GetEnterpriseMarkValue(industrychainName);

        //将enterprisemarketvalue转成Integer进行降序排序
        List<EnterpriseResult>  sortedList  =  enterpriseBasicList.stream()
                .sorted(Comparator.comparing(
                        enterprise -> Integer.parseInt(enterprise.getEnterpriseMarketvalue()),
                        Comparator.reverseOrder()))
                .collect(Collectors.toList());
        //sortedList.forEach(System.out::println);
        return sortedList;

    }

    //获取龙头企业推荐
    @Override
    public List<EnterpriseResult> GetEnterpriseLeader(String industrychainName) {
       List<EnterpriseResult> enterpriseBasicList = enterpriseBasicMapper.GetEnterpriseLeader(industrychainName);
        for (EnterpriseResult enterpriseResult : enterpriseBasicList) {
            System.out.println(enterpriseResult);
        }
        return enterpriseBasicList;
    }
}




