package com.team.chain;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.ConfigurableApplicationContext;

@SpringBootApplication
public class ChainApplication {

    public static void main(String[] args) {
         ConfigurableApplicationContext run =  SpringApplication.run(ChainApplication.class,args);
        System.out.println(run);
    }
}
