<script setup>
import {ref} from 'vue'

// 模拟数据
const enterprise = ref(
    {
      id: '1',
      enterprise: '江苏恒瑞医药有限公司',
      phone: '12345678912',
      email: '11111111111@qq.com',
      site: 'https://element-plus.org/zh-CN/component/table.html',
      district: '中国石油大学',
      person: '林万年',
      patent: '111',
      output: '111',
      performance: '111',
      marketvalue: '111',
      tag: ['创药', 'A股(正常上市)','高新技术产业','企业技术中心','技术创新示范企业','火炬计划'],
    }
)


</script>


<template>
  <div class="background">
    <Header :visible=true>
      企业详情页面
    </Header>
    <div class="content">
      <div class="basic-information">
        <div class="enterprise-image">
          <h3 style="color: white">此处为图像</h3>
        </div>
        <div class="enterprise-information">
          <div class="enterprise-title">
            <div class="title">
              {{ enterprise.enterprise }}
            </div>
          </div>
          <div class="enterprise-information-tag">
            <div v-for="(tag, index) in enterprise.tag" :key="index">
              <el-tag size="large" style="width: 16vh">{{ tag }}</el-tag>
            </div>
          </div>
        </div>

        <div class="enterprise-score">
          <h3 style="color: white">此处为得分</h3>
        </div>
      </div>
      <div class="mid">
        <h1>这是mid</h1>
      </div>
      <div class="content-down">
        <el-menu
            class="el-menu-demo"
            mode="horizontal"
            background-color="#3f5692"
            text-color="#fff"
            active-text-color="#ffd04b"
        >
          <el-menu-item style="width: 30vh;font-size: 2.5vh" index="1">工商信息</el-menu-item>
          <el-menu-item style="width: 30vh;font-size: 2.5vh" index="2">核心配套</el-menu-item>
          <el-menu-item style="width: 30vh;font-size: 2.5vh" index="3">知识产权</el-menu-item>
          <el-menu-item style="width: 30vh;font-size: 2.5vh" index="4">包装项目</el-menu-item>
          <el-menu-item style="width: 30vh;font-size: 2.5vh" index="5">目标客户</el-menu-item>
        </el-menu>
      </div>

    </div>

  </div>

</template>

<style scoped>
.background {
  background-image: url('../../assets/enterprisebase/bg.jpg');
  background-size: cover;
  background-repeat: no-repeat;
  background-position: center;
  width: 100%;
  height: 100vh;
  align-items: center;
  justify-content: center;
}

.content {
  display: grid;
  grid-template-rows: 18vh 20vh 50vh;
}

.mid {
  border: 1px solid rgba(255, 255, 255, 0.8); /* 可选：添加边框以便观察 */
}

.basic-information {
  //background-color: white;
  margin-top: -5vh;
  display: grid;
  grid-template-columns: 17% 50% 33%;
}

.title {
  color: white;
  margin-top: 1.5vh;
  margin-left: 1.5vh;
  font-size: 3vh;
  display: inline-block; /* 设置为内联块级元素 */
  border: 1px solid rgba(255, 255, 255, 0.8); /* 可选：添加边框以便观察 */
  padding: 10px; /* 可选：添加内边距 */
  white-space: nowrap; /* 防止文字换行 */
}

.enterprise-image {
  border: 1px solid rgba(255, 255, 255, 0.8); /* 可选：添加边框以便观察 */

}

.enterprise-information {
  //background-color: red;
  display: grid;
  grid-template-rows: 10vh 13vh;
}

.enterprise-information-tag {
  height: 12vh;
  width: 55vh;
  display: flex;
  flex-wrap:wrap; /* 允许标签换行 */
  justify-content: flex-start; /* 标签从左开始排列 */
  border: 1px solid rgba(255, 255, 255, 0.8); /* 可选：添加边框以便观察 */

}
.el-tag {
  margin: 5px; /* 添加一些外边距以增加间距 */
}

.enterprise-score {
  border: 1px solid rgba(255, 255, 255, 0.8); /* 可选：添加边框以便观察 */

}


.el-menu-demo {
  margin-left: 5%;
  width: 90%;
  justify-content: center;
}
</style>