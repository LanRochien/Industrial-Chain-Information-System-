package com.team.user.filter;

import com.team.domain.Loginer;

import com.team.user.utils.RedisCache;
import com.team.utils.JwtUtil;

import io.jsonwebtoken.Claims;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.filter.OncePerRequestFilter;

import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Objects;

@Component
public class JwtAuthenticationTokenFilter extends OncePerRequestFilter {

    @Autowired
    private RedisCache redisCache;

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain) throws ServletException, IOException {
        //获取token
        String token = request.getHeader("token");
        if (!StringUtils.hasText(token)) {
            //放行
            filterChain.doFilter(request, response);
            return;
        }

        //解析token
        String name = "";
        try {
            Claims claims = JwtUtil.parseJWT(token);
            name = claims.getSubject(); //获取生成的用户id
        } catch (Exception e) {
            e.printStackTrace();
            // 设置 HTTP 状态码为 403 Forbidden
            response.setStatus(HttpServletResponse.SC_FORBIDDEN);
            // 设置响应内容类型为 JSON
            response.setContentType("application/json;charset=UTF-8");
            // 获取 PrintWriter 对象
            PrintWriter writer = response.getWriter();
            // 写入错误信息
            writer.write("{\"error\":\"token非法\"}");
            // 刷新并关闭 PrintWriter
            writer.flush();
            return;
        }
        //从redis中获取该用户信息
        String redisKey1 = "loginadmin:" + name; //匹配管理员存储的redis
        String redisKey2 = "loginuser:" + name; //匹配用户存储的redis
        Loginer loginer1 = redisCache.getCacheObject(redisKey1); //获取存入的对象
        Loginer loginer2 = redisCache.getCacheObject(redisKey2); //获取存入的对象

        //Redis没有存储用户信息 -- token到期或不存在
        if(Objects.isNull(loginer1) && Objects.isNull(loginer2)){
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED); // 设置 HTTP 状态码为 401 Unauthorized
            response.setContentType("application/json;charset=UTF-8");
            PrintWriter writer = response.getWriter();
            writer.write("{\"message\":\"请重新登录或进行身份验证\"}");
            writer.write("{\"code\":\"-99\"}");
            writer.flush();
            return; // 确保在此处返回，不再继续执行过滤器链
        }
        //存入SecurityContextHolder
        if(Objects.isNull(loginer1)){ //说明该信息来自用户
            //TODO 获取权限信息封装到Authentication中
            UsernamePasswordAuthenticationToken authenticationToken =
                    new UsernamePasswordAuthenticationToken(loginer2,null, loginer2.getAuthorities()); //一个已认证的状态
            SecurityContextHolder.getContext().setAuthentication(authenticationToken);
        }
        else{ //说明该来自管理员
            //TODO 获取权限信息封装到Authentication中
            UsernamePasswordAuthenticationToken authenticationToken =
                    new UsernamePasswordAuthenticationToken(loginer1,null, loginer1.getAuthorities()); //一个已认证的状态
            SecurityContextHolder.getContext().setAuthentication(authenticationToken);
        }
        //放行
        filterChain.doFilter(request, response);
    }
}
