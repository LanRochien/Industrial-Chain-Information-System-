package com.team.chain.controller;

import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {

    @RequestMapping("/api/industrychain/hello")
    @PreAuthorize("hasAuthority('admin')")
    public String hello(){

        return "hello";
    }
}
