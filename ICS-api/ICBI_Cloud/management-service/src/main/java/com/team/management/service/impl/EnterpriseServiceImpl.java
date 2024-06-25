package com.team.management.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.team.domain.EnterpriseBasic;
import com.team.management.mapper.EnterpriseMapper;
import com.team.management.service.EntepriseService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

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



}
