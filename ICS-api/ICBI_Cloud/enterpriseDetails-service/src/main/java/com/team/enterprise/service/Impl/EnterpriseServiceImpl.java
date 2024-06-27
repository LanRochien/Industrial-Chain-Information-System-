package com.team.enterprise.service.Impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.team.domain.EnterpriseBasic;
import com.team.enterprise.domain.ResponseReuslt.BasicReponse;
import com.team.enterprise.domain.ResponseReuslt.EnterpriseList;
import com.team.enterprise.domain.ResponseReuslt.EnterpriseResponseResult;
import com.team.enterprise.domain.pojo.*;
import com.team.enterprise.mapper.*;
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

    @Autowired
    private TagMapper tagMapper;

    @Autowired
    private BusinessInformationMapper businessInformationMapper;

    @Autowired
    private CoreMapper coreMapper;

    @Autowired
    private PatentMapper patentMapper;

    @Override
    public List<EnterpriseList> getEnterpriseList(
            String industrychainName, String industryName) {

        // 通过industryName查询industryId
        Industry industry = industryMapper.selectOne(
                new QueryWrapper<Industry>().eq("industry_name", industryName));

        System.out.println("==========================================");
        System.out.println(industry);
        System.out.println("==========================================");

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

    @Override
    public BasicReponse getEnterpriseBasic(String enterpriseName) {

        //通过企业名获取企业基本信息
        QueryWrapper queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("enterprise_name",enterpriseName);
        List<EnterpriseBasic> enterpriseBasicList  = enterpriseMapper.selectList(queryWrapper);
        EnterpriseBasic enterpriseBasic = enterpriseBasicList.get(0);
        System.out.println("===============================================");
        System.out.println(enterpriseBasic);

        //取出企业Id
        Integer enterpriseId = enterpriseBasic.getEnterpriseId();


        //通过企业Id获取tags
        LambdaQueryWrapper<Tag> tagWrapper = new LambdaQueryWrapper<>();
        tagWrapper.eq(Tag::getEnterpriseId,enterpriseId);
        List<Tag> tagList = tagMapper.selectList(tagWrapper);

        List<String> tags = new ArrayList<>();
        for (Tag tag: tagList) {
            String oneTag = tag.getTag();
            tags.add(oneTag);
        }

        //为返回信息赋值
        BasicReponse basicReponse = new BasicReponse();
        basicReponse.setEnterpriseName(enterpriseBasic.getEnterpriseName());
        basicReponse.setEnterpriseRating(enterpriseBasic.getEnterpriseRating());
        basicReponse.setEnterprisePhone(enterpriseBasic.getEnterprisePhone());
        basicReponse.setEnterpriseEmail(enterpriseBasic.getEnterpriseEmail());
        basicReponse.setEnterpriseWebsite(enterpriseBasic.getEnterpriseWebsite());
        basicReponse.setEnterpriseAddress(enterpriseBasic.getEnterpriseAddress());
        basicReponse.setTagList(tags);
        basicReponse.setEnterprisePerson(enterpriseBasic.getEnterprisePerson());
        basicReponse.setEnterprisePatent(enterpriseBasic.getEnterprisePatent());
        basicReponse.setEnterpriseOutput(enterpriseBasic.getEnterpriseOutput());
        basicReponse.setEnterprisePerformance(enterpriseBasic.getEnterprisePerformance());
        basicReponse.setEnterpriseMarketvalue(enterpriseBasic.getEnterpriseMarketvalue());
        basicReponse.setEnterpriseAppear(enterpriseBasic.getEnterpriseAppear());
        basicReponse.setImageUrl(enterpriseBasic.getImageUrl());

        return basicReponse;
    }

    @Override
    public EnterpriseBusinessInformation getBusinessInformation(String enterpriseName) {

        //通过企业名获取企业基本信息
        QueryWrapper queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("enterprise_name",enterpriseName);
        List<EnterpriseBasic> enterpriseBasicList  = enterpriseMapper.selectList(queryWrapper);
        EnterpriseBasic enterpriseBasic = enterpriseBasicList.get(0);
        //取出企业Id
        Integer enterpriseId = enterpriseBasic.getEnterpriseId();

        //取出对应的企业工商信息
        LambdaQueryWrapper<EnterpriseBusinessInformation> businessWrapper
                                    = new LambdaQueryWrapper<>();
        businessWrapper.eq(EnterpriseBusinessInformation::getEnterpriseId,enterpriseId);
        EnterpriseBusinessInformation businessInformation =
                businessInformationMapper.selectOne(businessWrapper);
        System.out.println(businessInformation);
        return businessInformation;

    }

    @Override
    public String getCoreConfiguration(String enterpriseName) {
        //通过企业名获取企业基本信息
        QueryWrapper queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("enterprise_name",enterpriseName);
        List<EnterpriseBasic> enterpriseBasicList  = enterpriseMapper.selectList(queryWrapper);
        EnterpriseBasic enterpriseBasic = enterpriseBasicList.get(0);

        //取出企业Id
        Integer enterpriseId = enterpriseBasic.getEnterpriseId();

        LambdaQueryWrapper<CoreConfiguration> configurationWrapper = new LambdaQueryWrapper<>();
        configurationWrapper.eq(CoreConfiguration::getEnterpriseId,enterpriseId);
        CoreConfiguration coreConfiguration = coreMapper.selectOne(configurationWrapper);

        return coreConfiguration.getConfiguration();
    }

    @Override
    public List<Patent> getPatent(String enterpriseName) {

        //通过企业名获取企业基本信息
        QueryWrapper queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("enterprise_name",enterpriseName);
        List<EnterpriseBasic> enterpriseBasicList  = enterpriseMapper.selectList(queryWrapper);
        EnterpriseBasic enterpriseBasic = enterpriseBasicList.get(0);
        //取出企业Id
        Integer enterpriseId = enterpriseBasic.getEnterpriseId();

        //更具企业Id取出专利信息
        LambdaQueryWrapper<Patent> patentWrapper = new LambdaQueryWrapper<>();
        patentWrapper.eq(Patent::getEnterpriseId,enterpriseId);
        List<Patent> patents = patentMapper.selectList(patentWrapper);
        
        return patents;
    }

    @Override
    public String getWarp(String enterpriseName) {
        //通过企业名获取企业基本信息
        QueryWrapper queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("enterprise_name",enterpriseName);
        List<EnterpriseBasic> enterpriseBasicList  = enterpriseMapper.selectList(queryWrapper);
        EnterpriseBasic enterpriseBasic = enterpriseBasicList.get(0);

        return enterpriseBasic.getPackagingProject();
    }
}
