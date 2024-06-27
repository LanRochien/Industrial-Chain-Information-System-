package com.team.enterprise.controller;

import com.alibaba.nacos.shaded.org.checkerframework.checker.units.qual.A;
import com.team.enterprise.domain.ResponseReuslt.BasicReponse;
import com.team.enterprise.domain.ResponseReuslt.EnterpriseList;
import com.team.enterprise.domain.ResponseReuslt.EnterpriseResponseResult;
import com.team.enterprise.domain.pojo.EnterpriseBusinessInformation;
import com.team.enterprise.domain.pojo.Patent;
import com.team.enterprise.service.EnterpriseService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 名称EnterpriserController
 * 描述企业信息处理控制类
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-25 00:44
 */

@RestController
@RequestMapping("/api/enterprise")
public class EnterpriserController {

    @Autowired
    private EnterpriseService enterpriseService;

    //获取指定产业的企业列表
    @GetMapping("/list")
    public List<EnterpriseList> getEnterpriseList(
            @RequestParam(name = "industrychainName") String industrychainName,
            @RequestParam(name = "industryName")String industryName){
        return  enterpriseService.getEnterpriseList(industrychainName,industryName);
    }

    //获取指定企业名的企业基本信息
    @GetMapping("/basic")
    public BasicReponse getEnterpriseBasic(
            @RequestParam(name = "enterprise")String enterpriseName){
        return enterpriseService.getEnterpriseBasic(enterpriseName);
    }


    //获取工商信息
    @GetMapping("/commerce")
    public EnterpriseBusinessInformation getBusinessInformation(
            @RequestParam(name = "enterprise")String enterpriseName){
        return enterpriseService.getBusinessInformation(enterpriseName);
    }

    //获取核心配置
    @GetMapping("/core")
    public String getCoreConfiguration(
            @RequestParam(name = "enterprise")String enterpriseName){
        return enterpriseService.getCoreConfiguration(enterpriseName);
    }

    //获取知识产权信息，获取专利信息
    @GetMapping("/property")
    public List<Patent> getPatent(
            @RequestParam(name = "enterprise")String enterpriseName){
        return enterpriseService.getPatent(enterpriseName);
    }

    //获取包装项目
    @GetMapping("/warp")
    public String getWarp(
            @RequestParam(name = "enterprise")String enterpriseName) {
        return enterpriseService.getWarp(enterpriseName);
    }
}
