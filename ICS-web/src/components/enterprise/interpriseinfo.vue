<script setup>
import {ref, watch} from 'vue'
import axios from "axios";
import {useRoute, useRouter} from 'vue-router'
// 使用 Vue Router
const router = useRouter()
// 使用 useRoute 获取当前路由信息
const route = useRoute()

// 定义响应式变量 tableData，用于存储企业详细信息的数据对象
const tableData = ref({
  id: '',
  enterpriseName: '',
  enterprisePhone: '',
  enterpriseEmail: '',
  enterpriseWebsite: '',
  enterpriseAddress: '',
  enterprisePerson: '',
  enterprisePatent: '',
  enterpriseOutput: '',
  enterprisePerformance: '',
  enterpriseMarketvalue: '',
  enterpriseRating: '',
  enterpriseAppear: '',
  tagList: [],
  project: '',
  imageUrl: ''
});

// 定义响应式变量 enterpriseName，用于存储企业名称
const enterpriseName = ref()

// 处理企业数据的函数，根据传入的企业名称获取企业详细信息
function handleEnterpriseData(data) {
  enterpriseName.value = data
  axios({
    method: 'get',
    url: '/api/enterprise/basic',
    params: {
      enterprise: data,
    }
  }).then((res) => {
    console.log(res.data) // 打印返回的企业数据
    tableData.value = res.data // 更新 tableData 的值为返回的企业详细信息
  })
}


watch(() => route.query.enterpriseName, handleEnterpriseData, {immediate: true})
</script>

<template>
  <div class="background">
    <Header :visible=true>
      企业详情页面
    </Header>
    <div class="content">
      <div class="top-content">
        <div class="enterprise-image">
          <img :src="tableData.imageUrl" alt="图片加载" class="image-container">
        </div>
        <div class="enterprise-information">
          <div class="enterprise-title">
            <div class="title">
              {{ enterpriseName }}
            </div>
          </div>
          <div class="enterprise-information-tag">
            <div v-for="(tag, index) in tableData.tagList" :key="index">
              <el-tag size="large" style="width: 16vh">{{ tag }}</el-tag>
            </div>
          </div>
        </div>
        <div class="enterprise-score">
          <div class="progress"
               v-if="tableData.enterpriseRating >= 60"
               :style="{ '--i': tableData.enterpriseRating, '--clr': '#43f94a' }">
            <h3>{{ tableData.enterpriseRating }}<span>分</span></h3>
            <h4>企业得分</h4>
          </div>
          <div class="progress less"
               v-if="tableData.enterpriseRating < 60"
               :style="{ '--i': tableData.enterpriseRating, '--clr': 'red' }">
            <h3>{{ tableData.enterpriseRating }}<span>分</span></h3>
            <h4>企业得分</h4>
          </div>
        </div>
      </div>

      <div class="mid-content">
        <div class="mid-information">电话：{{ tableData.enterprisePhone }}</div>
        <div class="mid-information">联系人：{{ tableData.enterprisePerson }}</div>
        <div class="mid-information-performance">企业业绩：{{ tableData.enterprisePerformance }}</div>
        <div class="mid-information">邮箱：{{ tableData.enterpriseEmail }}</div>
        <div class="mid-information">上市状态：{{ tableData.enterpriseAppear === '是' ? '上市' : '未上市' }}</div>
        <div class="mid-information-output">企业产值：{{ tableData.enterpriseOutput }}</div>
        <div class="mid-information">网址：{{ tableData.enterpriseWebsite }}</div>
        <div class="mid-information">企业专利数：{{ tableData.enterprisePatent }}</div>
        <div class="mid-information-marketvalue">企业市值：{{ tableData.enterpriseMarketvalue }}</div>
        <div class="mid-information">地址：{{ tableData.enterpriseAddress }}</div>
      </div>

      <div class="down-content">
        <el-menu
            router
            class="el-menu-demo"
            mode="horizontal"
            background-color="#1779bf"
            text-color="#fff"
            active-text-color="#ffd04b"
        >
          <el-menu-item style="width: 40vh;font-size: 2.5vh" index="/enterprise_detail/commerce"
                        :route="{name:'Commerce',query:{ enterpriseName: tableData.enterpriseName} }">工商信息
          </el-menu-item>
          <el-menu-item style="width: 40vh;font-size: 2.5vh"
                        index="/enterprise_detail/core"
                        :route="{ name: 'Core', query: { enterpriseName: tableData.enterpriseName}}">核心配置
          </el-menu-item>
          <el-menu-item style="width: 40vh;font-size: 2.5vh" index="/enterprise_detail/property"
                        :route="{name:'Property',query:{ enterpriseName: tableData.enterpriseName} }">知识产权
          </el-menu-item>
          <el-menu-item style="width: 40vh;font-size: 2.5vh" index="/enterprise_detail/warp"
                        :route="{name:'Warp',query:{ enterpriseName: tableData.enterpriseName} }">包装项目
          </el-menu-item>
        </el-menu>
        <div>
          <router-view></router-view>
        </div>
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

.title {
  color: white;
  margin-top: 1.5vh;
  margin-left: 1.5vh;
  font-size: 3vh;
  display: inline-block; /* 设置为内联块级元素 */
  padding: 10px;
  white-space: nowrap; /* 防止文字换行 */
}

.top-content {
  margin-top: -5vh;
  display: grid;
  grid-template-columns: 17% 40% 33%;
}

.enterprise-image {
  margin-left: 12vh;
  /*margin: 10%;*/
  width: 20vh;
  height: 20vh;
  background-color: #ffffff;

}

.image-container {
    width: 100%;
  /*object-fit: cover;*/
  height: 20vh;
}

.enterprise-information {
  display: grid;
  grid-template-rows: 10vh 10vh;
}


/*以下为环形得分条*/
.enterprise-score {
  display: flex;
  justify-content: center;
  align-items: center;
  flex-wrap: wrap;
  gap: 20vh;
}

.enterprise-score .progress {
  position: relative;
  width: 20vh;
  height: 20vh;
  border-radius: 50%;
  color: white;
  background: #444 linear-gradient(to right, transparent 50%, var(--clr) 0);
}

.enterprise-score .progress h3 {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  font-size: 5vh;
  z-index: 1;
  font-weight: 500;
}

.enterprise-score .progress h3 span {
  font-size: 2vh;
  font-weight: 400;
}

.enterprise-score .progress h4 {
  position: absolute;
  top: 62%;
  left: 50%;
  transform: translateX(-50%);
  z-index: 1;
  font-weight: 500;
  color: var(--clr);
  text-transform: uppercase;
}

.enterprise-score .progress::before {
  content: '';
  display: block;
  height: 100%;
  margin-left: 50%;
  transform-origin: left;
  border-radius: 0 100% 100% 0/50%;
  /*环形显示大小*/
  background: var(--clr);
  transform: rotate(calc(((var(--i) - 50) * 0.01turn)));
}

.enterprise-score .progress::after {
  content: '';
  position: absolute;
  inset: 10px;
  border-radius: 50%;
  background: #1a3c70;
}

/*如果分数小于50*/
.enterprise-score .progress.less::before {
  background: #444;
  transform: rotate(calc(((var(--i) - 0) * 0.01turn)));
}


/*标签*/
.enterprise-information-tag {
  overflow: auto;
  height: 12vh;
  width: 55vh;
  display: flex;
  flex-wrap: wrap;
  justify-content: flex-start;
}

/* 自定义滚动条的样式 */
.enterprise-information-tag::-webkit-scrollbar {
  width: 0.8vh;
}

.enterprise-information-tag::-webkit-scrollbar-thumb {
  background: #888;
  border-radius: 5px;
}

.enterprise-information-tag::-webkit-scrollbar-thumb:hover {
  background: rgba(255, 255, 255, 0.6);
}

.el-tag {
  margin: 5px;
}

.mid-content {
  color: white;
  margin-left: 10%;
  display: grid;
  width: 80%;
  justify-content: space-evenly;
  grid-template-columns: 50vh 25vh 25vh;
}

.mid-information {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.down-content {
  display: grid;
  grid-template-rows: 14% 85%;
}

.el-menu-demo {
  border-radius: 5px 5px 0px 0px;
  width: 90%;
  margin: 0 auto;
  justify-content: center;
}


</style>