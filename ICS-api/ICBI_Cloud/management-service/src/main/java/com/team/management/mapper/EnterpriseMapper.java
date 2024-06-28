package com.team.management.mapper;


import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.team.domain.EnterpriseBasic;
import com.team.management.domain.pojo.AddEnterprise;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface EnterpriseMapper extends BaseMapper<EnterpriseBasic> {

//    @Select("SELECT e.enterprise_id, e.enterprise_name, e.enterprise_phone, " +
//            "e.enterprise_email, e.enterprise_website, e.enterprise_address, " +
//            "e.enterprise_person, e.enterprise_patent, e.enterprise_output," +
//            " e.enterprise_performance, e.enterprise_marketvalue, e.enterprise_appear,"
//            + " i.industry_name " +
//            "FROM enterprise_basic e " +
//            "JOIN industry_enterprise ie ON e.enterprise_id = ie.enterprise_id " +
//            "JOIN industry i ON ie.industry_id = i.industry_id" )
//            List<AddEnterprise> getAllEnterprise();

    @Select("SELECT e.enterprise_id, e.enterprise_name, e.enterprise_phone, " +
            "e.enterprise_email, e.enterprise_website, e.enterprise_address, " +
            "e.enterprise_person, e.enterprise_patent, e.enterprise_output," +
            " e.enterprise_performance, e.enterprise_marketvalue, e.enterprise_appear,"
            + " i.industry_name " +
            "FROM enterprise_basic e " +
            "JOIN industry_enterprise ie ON e.enterprise_id = ie.enterprise_id " +
            "JOIN industry i ON ie.industry_id = i.industry_id " +
            "LIMIT #{limit} OFFSET #{offset}")
    List<AddEnterprise> getAllEnterprise(@Param("limit") Integer limit, @Param("offset") Integer offset);



    @Select("SELECT tag " +
            "FROM tag " +
            "WHERE enterprise_id = #{enterpriseId}")
    List<String> getTagsByEnterpriseId(Integer enterpriseId);
}
