package com.team.recommend;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;
import org.springframework.context.ConfigurableApplicationContext;

@EnableDiscoveryClient
@SpringBootApplication
@MapperScan("com.team.recommend.mapper")
public class RecommendApplication {
    public static void main(String[] args) {

        ConfigurableApplicationContext run =  SpringApplication.run(RecommendApplication.class,args);
        System.out.println(run);
    }
}
