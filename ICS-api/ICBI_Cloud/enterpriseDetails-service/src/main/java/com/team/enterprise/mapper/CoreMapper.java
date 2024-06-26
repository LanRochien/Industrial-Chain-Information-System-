package com.team.enterprise.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.team.enterprise.domain.pojo.CoreConfiguration;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface CoreMapper extends BaseMapper<CoreConfiguration> {
}
