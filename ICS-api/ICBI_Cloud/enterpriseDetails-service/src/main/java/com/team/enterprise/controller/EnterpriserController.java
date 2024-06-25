package com.team.enterprise.controller;

import com.alibaba.nacos.shaded.org.checkerframework.checker.units.qual.A;
import com.team.enterprise.domain.ResponseReuslt.EnterpriseList;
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

    //获取企业基本信息
//    @GetMapping("/basic")

}
