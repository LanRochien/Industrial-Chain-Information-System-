package com.team.enterprise.service.Impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.team.domain.EnterpriseBasic;
import com.team.enterprise.domain.ResponseReuslt.EnterpriseList;
import com.team.enterprise.domain.pojo.Industry_Enterprise;
import com.team.enterprise.domain.pojo.Industry;
import com.team.enterprise.mapper.EnterpriseMapper;
import com.team.enterprise.mapper.IndustryMapper;
import com.team.enterprise.mapper.IndustryName_EnterpriseNameMappper;
import com.team.enterprise.service.EnterpriseService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

/**
 * 名称EnterpriseServiceImpl
 * 描述实现类
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-25 00:46
 */
@Service
public class EnterpriseServiceImpl
        extends ServiceImpl<EnterpriseMapper, EnterpriseBasic>
        implements EnterpriseService {

    @Autowired
    private IndustryMapper industryMapper;

    @Autowired
    private IndustryName_EnterpriseNameMappper industryName_enterpriseNameMappper;

    @Autowired
    private EnterpriseMapper enterpriseMapper;

    @Override
    public List<EnterpriseList> getEnterpriseList(
            String inindustrychainName, String industryName) {

        // 通过industryName查询industryId
        Industry industry = industryMapper.selectOne(
                new QueryWrapper<Industry>().eq("industry_name", industryName));
        if (industry == null) {
            //产业不存在时返回-1
            EnterpriseList enterpriseList = new EnterpriseList(-1,"产业不存在");
            List<EnterpriseList> enterpriseLists = new ArrayList<>();
            enterpriseLists.add(enterpriseList)  ;
            return enterpriseLists ;
        }
        Integer industryId = industry.getIndustryId();

        // 使用industryId查询相关的Enterprise列表
        List<Industry_Enterprise> industryEnterpriseList = industryName_enterpriseNameMappper.selectList(
                new QueryWrapper<Industry_Enterprise>().eq("industry_id", industryId));

        // 构建EnterpriseList列表
        List<EnterpriseList> enterpriseLists = new ArrayList<>();
        for (Industry_Enterprise industryEnterprise : industryEnterpriseList) {
            EnterpriseBasic enterprise = enterpriseMapper.selectById(industryEnterprise.getEnterpriseId());
            if (enterprise != null) {
                EnterpriseList enterpriseList = new EnterpriseList();
                enterpriseList.setEnterpriseName(enterprise.getEnterpriseName());
                enterpriseList.setIndustryName(industry.getIndustryName());
                enterpriseList.setEnterprisePerson(enterprise.getEnterprisePerson());
                enterpriseList.setEnterprisePhone(enterprise.getEnterprisePhone());
                enterpriseList.setEnterpriseRating(enterprise.getEnterpriseRating());
                enterpriseLists.add(enterpriseList);
            }
        }

        return enterpriseLists;

    }
}
