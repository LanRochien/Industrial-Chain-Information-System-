package com.team.management.controller;

import com.team.domain.EnterpriseBasic;
import com.team.management.domain.ResponseRusult.EnterpriseResponseResult;
import com.team.management.domain.pojo.AddEnterprise;
import com.team.management.service.EntepriseService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * 名称EnterpriseController
 * 描述企业管理控制类
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-24 18:48
 */

@RestController
@RequestMapping("/api/manage")
public class EnterpriseController {

    @Autowired
    private EntepriseService entepriseService;



    //获取全部企业的基本信息
    @RequestMapping("/getEnterprise")
    public List<EnterpriseBasic> getAllEnterprise(){
        return entepriseService.list();
    }


    //添加企业信息
    @RequestMapping("/addEnterprise")
    public EnterpriseResponseResult addEnterprise(
            @RequestBody AddEnterprise addEnterprise){
        return entepriseService.AddEnterprise(addEnterprise);
    }


}
