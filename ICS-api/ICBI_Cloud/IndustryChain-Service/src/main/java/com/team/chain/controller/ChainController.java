package com.team.chain.controller;

import com.team.chain.domain.result.IndustryChainResult;
import com.team.chain.domain.result.IndustryESResult;
import com.team.chain.domain.result.IndustryResult;
import com.team.chain.domain.result.IndustryTotalResult;
import com.team.chain.service.IndustryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("api")
public class ChainController {

    @Autowired
    private IndustryService industryService;

    //获取产业链信息
    @GetMapping("industrychain/information")
    public  IndustryResult GetInformation(@RequestParam(name = "industrychainName",required = false) String industrychainName){

       return industryService.GetInformation(industrychainName);
    }

    //获取产业统计信息
    @GetMapping("industry/statistic")
    public IndustryTotalResult GetIndustryStatistic(@RequestParam(name = "industrychainName") String industrychainName,
                                                    @RequestParam(name = "industrychainDivision") String industrychainDivision){
        return industryService.GetIndustryStatistic(industrychainName,industrychainDivision);
    }

    //获取产业链统计概况
    @GetMapping("industrychain/statistic")
    public IndustryChainResult GetIndustryChainStatistic(@RequestParam(name = "industrychainName") String industrychainName){
        return industryService.GetIndustryChainStatistic(industrychainName);
    }

    //获取企业统计
    @GetMapping("industry/enterprisestatistics")
    public List<IndustryESResult> GetEnterpriseStatistics(@RequestParam(name = "industrychainName") String industrychainName){
        return industryService.GetEnterpriseStatistics(industrychainName);
    }
}
