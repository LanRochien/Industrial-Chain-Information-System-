package com.team.recommend.controller;


import com.team.domain.EnterpriseBasic;
import com.team.recommend.domain.EnterpriseResult;
import com.team.recommend.service.EnterpriseBasicService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("api/recommend")
public class RecommendController {

    @Autowired
    private EnterpriseBasicService enterpriseBasicService;


    //获取产业链划分企业推荐
    @GetMapping("industrychain/part")
    public List<EnterpriseBasic> GetIndustryChainPart(@RequestParam(name = "industrychainName") String industrychainName,
                                                      @RequestParam(name = "industrychainDivision") String industrychainDivision){
        return enterpriseBasicService.GetIndustryChainPart(industrychainName,industrychainDivision);
    }


    //获得本地企业表 --(enterprise_basic)
    @GetMapping("enterprise/local")
    public List<EnterpriseBasic> GetEnterpriseLocal(@RequestParam(name = "industrychainName") String industrychainName,
                                                    @RequestParam(name = "industryName") String industryName){
        return enterpriseBasicService.GetEnterpriseLocal(industrychainName,industryName);
    }

    //获取重点招商企业推荐表
    @GetMapping("enterprise/key_investment")
    public List<EnterpriseBasic> GetEnterpriseKey(@RequestParam(name = "industrychainName") String industrychainName,
                                                  @RequestParam(name = "industryName") String industryName){
        return enterpriseBasicService.GetEnterpriseKey(industrychainName,industryName);
    }

    //获取企业市值排名
    @GetMapping("enterprise/marketvalue")
    public List<EnterpriseResult> GetEnterpriseMarkValue(@RequestParam(name = "industrychainName") String industrychainName){
        return enterpriseBasicService.GetEnterpriseMarkValue(industrychainName);
    }
//
//
    //获取龙头企业推荐
    @GetMapping("enterprise/leader")
    public List<EnterpriseResult> GetEnterpriseLeader(@RequestParam(name = "industrychainName") String industrychainName){
         return enterpriseBasicService.GetEnterpriseLeader(industrychainName);
    }

    //获取上市公司业绩
    //@GetMapping("")
    public void GetAppearPerformance(){

    }

}
