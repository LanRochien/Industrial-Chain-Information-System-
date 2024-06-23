package com.team.chain.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.team.chain.domain.Industry;
import com.team.chain.domain.IndustryChainTotal;
import com.team.chain.domain.IndustryResult;
import com.team.chain.domain.IndustryTotalResult;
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
        //获取数据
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

        Map<String,List<Map<String,Integer>>> map1 = new HashMap<>();
        map1.put("message",lists.get(0));
        Map<String,List<Map<String,Integer>>> map2 = new HashMap<>();
        map2.put("message",lists.get(1));
        Map<String,List<Map<String,Integer>>> map3 = new HashMap<>();
        map3.put("message",lists.get(2));
        return new IndustryResult(map1,map2,map3);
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

        //获取划分后的产业 -- （产业名,业绩）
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
    public IndustryTotalResult GetIndustryChainStatistic(String industrychainName) {
        IndustryChainTotal industryChainTotal = industryMapper.GetIndustryChainStatistic(industrychainName);

        System.out.println(industryChainTotal);
        return new IndustryTotalResult<>(industryChainTotal.getEnterprisetotals(),industryChainTotal.getPerformances()
                ,industryChainTotal.getPatents());
    }
}




