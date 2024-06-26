<script setup>
import {Monitor, OfficeBuilding, User,} from '@element-plus/icons-vue';

</script>

<template>
  <div class="full-screen-background">
    <Header :visible=false>
      后台管理
    </Header>
    <el-row style="margin-top: 5vh" class="tac">
      <el-col :span="5" class="content" >
        <el-menu router class="el-menu-vertical-demo">
          <div class="menu-config">
            <el-menu-item style="height: 10vh;justify-content: center;" index="/management/user" >
              <el-icon><User /></el-icon>
              <span>用户管理</span>
            </el-menu-item>
            <el-menu-item style="height: 10vh;justify-content: center;" index="/management/admin">
              <el-icon><Monitor /></el-icon>
              <span>管理员管理</span>
            </el-menu-item>
            <el-menu-item style="height: 10vh;justify-content: center" index="/management/company">
              <el-icon><OfficeBuilding /></el-icon>
              <span>企业管理</span>
            </el-menu-item>
          </div>
        </el-menu>
      </el-col>
      <el-col :span="19">
        <router-view></router-view>
      </el-col>
    </el-row>
  </div>
</template>



<style scoped>
.full-screen-background {
  background-image: url('../../assets/management/background.jpg');
  background-size: cover;
  background-repeat: no-repeat;
  background-position: center;
  width: 100%;
  height: 100vh;
  align-items: center;
  justify-content: center;
}

.content {
  height: 80vh;
}

.el-menu-vertical-demo {
  background-color: rgba(255,255,255,0.8);
  width: 30vh;
  margin-left: 5.5vh;
  height: 80%;
  border-radius: 12px;
}

</style>