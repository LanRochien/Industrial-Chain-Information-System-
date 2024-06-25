package com.team.recommend.filter;

import com.team.domain.Loginer;
import com.team.recommend.utils.RedisCache;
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
        String id;
        try {
            Claims claims = JwtUtil.parseJWT(token);
            id = claims.getSubject(); //获取生成的用户id
        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException("token非法");
        }
        //从redis中获取该用户信息
        String redisKey1 = "loginadmin:" + id; //匹配管理员存储的redis
        String redisKey2 = "loginuser:" + id; //匹配用户存储的redis
        Loginer loginer1 = redisCache.getCacheObject(redisKey1); //获取存入的对象
        Loginer loginer2 = redisCache.getCacheObject(redisKey2); //获取存入的对象
        System.out.println(loginer2);
        //Redis没有存储用户信息
        if(Objects.isNull(loginer1) && Objects.isNull(loginer2)){
//            throw new RuntimeException("用户未登录");
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED); // 设置 HTTP 状态码为 401 Unauthorized
            response.setContentType("application/json"); // 设置响应内容类型为 JSON
            response.setCharacterEncoding("UTF-8"); // 设置字符编码
            PrintWriter out = response.getWriter();
            out.write("{\"error\":\"用户未登录\"}"); // 写入错误信息
            out.flush();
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
