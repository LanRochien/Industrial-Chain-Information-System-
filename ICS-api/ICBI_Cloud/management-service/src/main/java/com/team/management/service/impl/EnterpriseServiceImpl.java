package com.team.management.service.impl;

import com.alibaba.nacos.shaded.org.checkerframework.checker.units.qual.A;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.team.domain.EnterpriseBasic;
import com.team.management.domain.ResponseResult.EnterpriseResponseResult;
import com.team.management.domain.pojo.AddEnterprise;
import com.team.management.domain.pojo.Industry;
import com.team.management.domain.pojo.Industry_Enterprise;
import com.team.management.domain.pojo.Tag;
import com.team.management.domain.utils.PageResult;
import com.team.management.mapper.EnterpriseMapper;
import com.team.management.mapper.IndustryMapper;
import com.team.management.mapper.IndustryName_EnterpriseNameMappper;
import com.team.management.mapper.TagMapper;
import com.team.management.service.EntepriseService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

/**
 * 名称EntepriseServiceImpl
 * 描述企业管理实现类
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-24 18:53
 */
@Service
public class EnterpriseServiceImpl
        extends ServiceImpl<EnterpriseMapper, EnterpriseBasic>
        implements EntepriseService {

    @Autowired
    private EnterpriseMapper enterpriseMapper;

    @Autowired
    private TagMapper tagMapper;

    @Autowired
    private IndustryMapper industryMapper;

    @Autowired
    private IndustryName_EnterpriseNameMappper industryName_enterpriseNameMappper;


    @Override
    public PageResult GetAllEnterprise(Integer start,Integer limit) {

        //total为查询EnterpriseBasic表中记录的总数。
        LambdaQueryWrapper<EnterpriseBasic> enterpriseBasicWrapper = new LambdaQueryWrapper<>();
        Integer total = enterpriseMapper.selectCount(enterpriseBasicWrapper);

        // 计算 offset
        int offset = start * limit;

        // 使用分页查询
        List<AddEnterprise> enterprises = enterpriseMapper.getAllEnterprise(limit, offset);

        // 为每个企业添加标签信息
        for (AddEnterprise enterprise : enterprises) {
            List<String> tags = enterpriseMapper.getTagsByEnterpriseId(enterprise.getEnterpriseId());
            enterprise.setTagList(tags);
        }

        // 返回分页结果
        return new PageResult<>(total,enterprises);
    }



    @Override
    public EnterpriseResponseResult AddEnterprise(AddEnterprise addEnterprise) {

        // 创建 EnterpriseBasic 对象
        EnterpriseBasic enterpriseBasic = new EnterpriseBasic();
        enterpriseBasic.setEnterpriseName(addEnterprise.getEnterpriseName());
        enterpriseBasic.setEnterprisePhone(addEnterprise.getEnterprisePhone());
        enterpriseBasic.setEnterpriseEmail(addEnterprise.getEnterpriseEmail());
        enterpriseBasic.setEnterpriseWebsite(addEnterprise.getEnterpriseWebsite());
        enterpriseBasic.setEnterpriseAddress(addEnterprise.getEnterpriseAddress());
        enterpriseBasic.setEnterprisePerson(addEnterprise.getEnterprisePerson());
        enterpriseBasic.setEnterprisePatent(addEnterprise.getEnterprisePatent());
        enterpriseBasic.setEnterpriseOutput(addEnterprise.getEnterpriseOutput());
        enterpriseBasic.setEnterprisePerformance(addEnterprise.getEnterprisePerformance());
        enterpriseBasic.setEnterpriseMarketvalue(addEnterprise.getEnterpriseMarketvalue());

        //接收industryName
        String industryName = addEnterprise.getIndustryName();

        // 通过industryName查询有industryId的InduStry类
        QueryWrapper<Industry> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("industry_name", industryName);
        Industry industry = industryMapper.selectOne(queryWrapper);


        // 检查 industryId 是否存在
        if (industry == null) {
            // 如果不存在，返回错误信息
            return new EnterpriseResponseResult(-1, "产业名不存在");
        }


        //enterpriseRateing企业评分先写为0
        enterpriseBasic.setEnterpriseRating(0);

        //enterpriseAppears是否上市
        enterpriseBasic.setEnterpriseAppear(addEnterprise.getEnterpriseAppear());

        //packaging_project包装项目，先置为可添加
        enterpriseBasic.setPackagingProject("可添加");

        //img_usr设置为默认值待添加
        enterpriseBasic.setImageUrl("待添加");

        //判断是否已经存在一个相同的企业，即企业名不能重复
        QueryWrapper<EnterpriseBasic> wrapper = new QueryWrapper<>();
        wrapper.eq("enterprise_name",enterpriseBasic.getEnterpriseName());
        if(count(wrapper) > 0){
            //已经存在
            return new EnterpriseResponseResult(-1,"添加失败，企业已存在");
        }


        // 保存 EnterpriseBasic 数据
        enterpriseMapper.insert(enterpriseBasic);

        // 获取新插入的 enterpriseId
        Integer enterpriseId = enterpriseBasic.getEnterpriseId();
        //将enterpriseId存入返回信息
        addEnterprise.setEnterpriseId(enterpriseId);

        // 处理 tags
        List<String> tagList = addEnterprise.getTagList();

        Tag addtag = new Tag();
        for (String tag : tagList) {
            addtag.setEnterpriseId(enterpriseId);
            addtag.setTag(tag);
//            tag.setEnterpriseId(enterpriseId);
            tagMapper.insert(addtag);
        }

        // 将 industryId 和 enterpriseId 存入 industry_enterprise 表
        Industry_Enterprise industryEnterprise = new Industry_Enterprise();
        industryEnterprise.setIndustryId(industry.getIndustryId());
        industryEnterprise.setEnterpriseId(enterpriseId);
        industryName_enterpriseNameMappper.insert(industryEnterprise);

        //成功时返回添加的企业信息
        return new EnterpriseResponseResult(200,"成功",addEnterprise);

    }

    @Override
    public EnterpriseResponseResult delEnterprise(String enterpriseName) {

        //通过企业名查询企业类
        QueryWrapper queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("enterprise_name",enterpriseName);
        EnterpriseBasic enterpriseBasic = enterpriseMapper.selectOne(queryWrapper);

        enterpriseMapper.deleteById(enterpriseBasic.getEnterpriseId());


        return new EnterpriseResponseResult(200,"删除成功");
    }


}
