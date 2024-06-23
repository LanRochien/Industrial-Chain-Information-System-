package com.team.management;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;
import org.springframework.context.ConfigurableApplicationContext;

/**
 * 名称ManagementApplication
 * 描述启动类
 *
 * @version 1.0
 * @author:lhj
 * @datatime:2024-06-23 00:13
 */
@EnableDiscoveryClient
@SpringBootApplication
@MapperScan("com.team.management.mapper")
public class ManagementApplication {

    public static void main(String[] args) {
        ConfigurableApplicationContext run =  SpringApplication.run(ManagementApplication.class,args);
        System.out.println(run);
    }
}
