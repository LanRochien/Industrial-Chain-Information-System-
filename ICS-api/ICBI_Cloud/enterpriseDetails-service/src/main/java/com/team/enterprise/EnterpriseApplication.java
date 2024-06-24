package com.team.enterprise;

/**
 * 名称EnterpriseApplication
 * 描述企业详情启动类
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-25 00:30
 */

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;
import org.springframework.context.ConfigurableApplicationContext;

@EnableDiscoveryClient
@SpringBootApplication
@MapperScan("com.team.enterprise.mapper")
public class EnterpriseApplication {

    public static void main(String[] args) {
        ConfigurableApplicationContext run =  SpringApplication.run(EnterpriseApplication.class,args);
        System.out.println(run);
    }
}
