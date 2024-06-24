package com.team.user;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;
import org.springframework.context.ConfigurableApplicationContext;

@EnableDiscoveryClient
@SpringBootApplication
@MapperScan("com.team.user.mapper")
public class TokenApplication {

    public static void main(String[] args) {
         ConfigurableApplicationContext run =  SpringApplication.run(TokenApplication.class,args);
        System.out.println(run);
    }
}
