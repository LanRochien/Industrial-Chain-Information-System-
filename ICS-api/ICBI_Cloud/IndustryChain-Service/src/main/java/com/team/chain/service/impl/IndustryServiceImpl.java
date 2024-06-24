package com.team.chain.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.team.chain.domain.Industry;
import com.team.chain.domain.result.IndustryChainResult;
import com.team.chain.domain.result.IndustryESResult;
import com.team.chain.domain.result.IndustryResult;
import com.team.chain.domain.result.IndustryTotalResult;
import com.team.chain.service.IndustryService;
import com.team.chain.mapper.IndustryMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.*;

/**
* @author 李政
* @description 针对表【industry】的数据库操作Service实现
* @createDate 2024-06-23 00:33:28
*/
@Service
public class IndustryServiceImpl extends ServiceImpl<IndustryMapper, Industry>
    implements IndustryService{


    @Autowired
    private IndustryMapper industryMapper;
    @Override
    public  IndustryResult GetInformation(String industrychainName) {

        List<List<Map<String,Integer>>> lists = new ArrayList<>();
        List<Map<String, Integer>> list1 = new ArrayList<>();
        List<Map<String, Integer>> list2 = new ArrayList<>();
        List<Map<String, Integer>> list3 = new ArrayList<>();
        //获取数据 -- (产业名称,产业数量)
        List<Industry> industryList = industryMapper.getInformation(industrychainName);
        for (Industry industry : industryList) {
            if(industry.getIndustrychainDivision().equals("上游")) {  //划分上中下游
                Map<String, Integer> map = new HashMap<>();
                map.put(industry.getIndustryName(), industry.getIndustryEnterprisecount()); //将当前游的产业和企业数存储
                list1.add(map);
            }else if(industry.getIndustrychainDivision().equals("中游")){
                Map<String, Integer> map = new HashMap<>();
                map.put(industry.getIndustryName(), industry.getIndustryEnterprisecount()); //将当前游的产业和企业数存储
                list2.add(map);
            }else{ //下游
                Map<String, Integer> map = new HashMap<>();
                map.put(industry.getIndustryName(), industry.getIndustryEnterprisecount()); //将当前游的产业和企业数存储
                list3.add(map);
            }
        }
        lists.add(list1);
        lists.add(list2);
        lists.add(list3);

        return new IndustryResult(list1,list2,list3);
    }


    @Override
    public IndustryTotalResult GetIndustryStatistic(String industrychainName, String industrychainDivision) {

        //获取industry中已产业链和分游划分的产业
        List<Industry> industryList = industryMapper.GetIndustryStatistic(industrychainName,industrychainDivision);

        List<List<Map<String,Integer>>> lists = new ArrayList<>();
        List<Map<String,Integer>> list1 = new ArrayList<>();
        List<Map<String,Integer>> list2 = new ArrayList<>();
        List<Map<String,Integer>> list3 = new ArrayList<>();
        //获取划分后的产业 -- （产业名,注册企业数）
        for (Industry industry : industryList) {
            Map<String,Integer> map = new HashMap<>();
            map.put(industry.getIndustryName(),industry.getIndustryEnterprisecount());
            list1.add(map);
        }

        //获取划分后的产业 -- （产业名,上市公司业绩）
        for (Industry industry : industryList) {
            Map<String,Integer> map = new HashMap<>();
            map.put(industry.getIndustryName(),industry.getIndustryPerformance());
            list2.add(map);
        }

        //获取划分后的产业 -- （产业名,专利数）
        for (Industry industry : industryList) {
            Map<String,Integer> map = new HashMap<>();
            map.put(industry.getIndustryName(),industry.getIndustryPatenttotal());
            list3.add(map);
        }
        lists.add(list1);
        lists.add(list2);
        lists.add(list3);
        return new IndustryTotalResult(lists.get(0),lists.get(1),lists.get(2));
    }


    @Override
    public IndustryChainResult GetIndustryChainStatistic(String industrychainName) {

        //获取industry表中的industrychainName产业链的企业总量、产业总量、专利总数
        IndustryChainResult industryChainTotal = industryMapper.GetIndustryChainStatistic(industrychainName);
        System.out.println(industryChainTotal);
        return new IndustryChainResult(industryChainTotal.getEnterprisetotal(),industryChainTotal.getOutputtotal()
                ,industryChainTotal.getPatenttotal());
    }

    @Override
    public List<IndustryESResult> GetEnterpriseStatistics(String industrychainName) {

        //获取企业统计 -- (产业名,企业数,企业市值)
        List<IndustryESResult> industryESResult = industryMapper.GetEnterpriseStatistics(industrychainName);
        System.out.println(industryESResult);
        return industryESResult;
    }


}



