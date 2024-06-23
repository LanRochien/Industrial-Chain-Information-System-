package com.team.domain;

import com.alibaba.fastjson.annotation.JSONField;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import java.util.Collection;
import java.util.List;
import java.util.stream.Collectors;

@Data
@NoArgsConstructor
public class Loginer implements UserDetails {

    private User user;

    private Admin admin;

    private List<String> permissions;

    private boolean isAdmin; // 标识是否是Admin

    public Loginer(User user){
        this.user = user;
    }

    public Loginer(Admin admin){
        this.admin = admin;
    }

    public Loginer(Admin admin, List<String> permissions, boolean isAdmin) {
        this.isAdmin = isAdmin;
        this.admin = admin;
        this.permissions = permissions;
    }

    public Loginer(User user, List<String> permissions, boolean isAdmin) {
        this.isAdmin = isAdmin;
        this.user = user;
        this.permissions = permissions;

    }

    @JSONField(serialize = false)
    private List<SimpleGrantedAuthority> authorities;
    @Override
    public Collection<? extends GrantedAuthority> getAuthorities() {

        if(authorities!=null){
            return authorities;
        }
        //把permissions中String类型的权限信息封装成SimpleGrantedAuthority对象
//       authorities = new ArrayList<>();
//        for (String permission : permissions) {
//            SimpleGrantedAuthority authority = new SimpleGrantedAuthority(permission);
//            authorities.add(authority);
//        }
        authorities = permissions.stream()
                .map(SimpleGrantedAuthority::new)
                .collect(Collectors.toList());
        return authorities;
    }
    @Override
    public String getPassword() {
        if(isAdmin){
            return admin.getPassword();
        }else{
            if(user != null)
            {
                return user.getPassword();
            }
            else{
                return "";
            }
        }
    }
    @Override
    public String getUsername() {
        if(isAdmin){
            return admin.getAdminName();
        }else{
            if(user != null)
            {
                return user.getUserName();
            }
            else{
                return "";
            }
        }
    }
    @Override
    public boolean isAccountNonExpired() {
        return true;
    }
    @Override
    public boolean isAccountNonLocked() {
        return true;
    }
    @Override
    public boolean isCredentialsNonExpired() {
        return true;
    }
    @Override
    public boolean isEnabled() {
        return true;
    }
}
