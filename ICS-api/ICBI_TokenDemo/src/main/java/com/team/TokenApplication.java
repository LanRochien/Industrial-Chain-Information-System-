package com.team;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.ConfigurableApplicationContext;

@SpringBootApplication
@MapperScan("com.team.mapper")
public class TokenApplication {

    public static void main(String[] args) {
         ConfigurableApplicationContext run =  SpringApplication.run(TokenApplication.class,args);
        System.out.println(run);
    }
}
