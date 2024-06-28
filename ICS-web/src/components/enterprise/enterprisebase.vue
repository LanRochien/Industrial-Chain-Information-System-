<script setup>
import Header from '../header/header.vue'
import IndustrySelector from "../industryanalysis/industryselector/industryselector.vue";
import ChainSelector from "../selector/chainselector.vue"
import {ref, watch, onMounted} from 'vue'
import {useRoute, useRouter} from 'vue-router'
import {chainName, industryName} from "../selector/index.js";
import axios from "../../api/api.js";

// 使用 Vue Router
const router = useRouter()

// 使用 useRoute 获取当前路由信息
const route = useRoute()

// 定义响应式变量 isLoading，用于表示数据加载状态
const isLoading = ref(true)

// 定义响应式变量 searchKey，用于存储搜索关键字
const searchKey = ref()

// 定义响应式变量 enterpriseNum 和 enterpriseValue，分别用于存储企业总数和产值总数
const enterpriseNum = ref('0')
const enterpriseValue = ref('0')

// 定义企业列表的响应式变量 enterpriseList，初始值包含一个示例企业对象
const enterpriseList = ref([
  {
    enterpriseName: '13',
    industryName: '2',
    enterprisePerson: '33',
    enterprisePhone: '33',
    enterpriseRating: 'dfd'
  },
])

// 定义响应式变量 enterpriseTable，并初始化为 enterpriseList 的值
const enterpriseTable = ref()
enterpriseTable.value = enterpriseList.value

// 定义响应式变量 topIndustry、midIndustry 和 bottomIndustry，用于存储产业链的顶部、中部和底部数据
const topIndustry = ref([])
const midIndustry = ref([])
const bottomIndustry = ref([])

// 监听 searchKey 变化，实现搜索功能
watch(searchKey, () => {
  if (searchKey.value === '') {
    enterpriseTable.value = enterpriseList.value
  } else {
    doSearch(searchKey.value)
  }
})

// 监听 chainName 变化，更新产业链数据和企业统计信息
watch(chainName, updateChain)

// 监听 route.query.industry 变化，根据行业切换更新企业列表（立即执行）
watch(() => route.query.industry, handleSwitchIndustry, { immediate: true })

// 更新产业链数据和企业统计信息
function updateChain() {
  handleIndustries()
  handleEnterpriseStatistic()
}

// 执行搜索功能，根据关键字 key 进行模糊搜索
function doSearch(key) {
  let data = enterpriseList.value
  let reg = new RegExp(key, 'i') // 不区分大小写的正则表达式
  enterpriseTable.value = data.filter(item => reg.test(item.enterpriseName))
}

// 处理产业链数据，根据 chain 参数处理后端返回的产业链数据
function handleIndustry(chain) {
  let buttonList = []
  if (chain) {
    for (let item of chain) {
      let buttonItem = {}
      for (let it in item) {
        buttonItem.name = it
        buttonItem.count = item[it]
        buttonList.push(buttonItem)
      }
    }
  }
  return buttonList
}

// 获取产业链信息
function handleIndustries() {
  axios({
    method: 'get',
    url: '/api/industrychain/information',
    params: { industrychainName: chainName.value }
  }).then((res) => {
    if (res.data) {
      let industry = res.data
      topIndustry.value = handleIndustry(industry.top)
      midIndustry.value = handleIndustry(industry.mid)
      bottomIndustry.value = handleIndustry(industry.bottom)
      industryName.value = industry.top[0].industryName // 假设 industryName 是全局变量
      handleSwitchIndustry(topIndustry.value[0].name) // 切换到顶部产业链第一个按钮对应的行业
    }
  })
}

// 根据行业切换更新企业列表
function handleSwitchIndustry(industry) {
  let tempEnterpriseList = []
  isLoading.value = true
  axios({
    method: 'get',
    url: '/api/enterprise/list',
    params: {
      industrychainName: chainName.value,
      industryName: industry
    }
  }).then((res) => {
    if (res.data) {
      let industries = res.data
      let tempEnterprise = {}
      for (let industry of industries) {
        tempEnterprise = industry
        tempEnterpriseList.push(tempEnterprise)
      }
    }
    enterpriseList.value = tempEnterpriseList
    enterpriseTable.value = enterpriseList.value
    isLoading.value = false
  })
}

// 获取企业统计信息
function handleEnterpriseStatistic() {
  axios({
    method: 'get',
    url: '/api/industry/enterprisestatistics',
    params: { industrychainName: chainName.value }
  }).then((res) => {
    if (res.data) {
      let industry = res.data
      let ecount = 0
      let mcount = 0
      for (let item of industry) {
        ecount += item.enterprisetotal
        mcount += item.markervaluetotal
      }
      enterpriseNum.value = ecount
      enterpriseValue.value = mcount
    }
  })
}

// 组件挂载时执行初始化
onMounted(() => {
  updateChain()
})

// 表格行样式控制函数，偶数行为空，奇数行添加 'warning-row' 样式
const tableRowClassName = ({ row, rowIndex }) => {
  return rowIndex % 2 == 0 ? "" : "warning-row";
};

// 获取索引值的函数，传入索引值 index，返回 index + 1
function getIndex(index) {
  return index + 1
}

// 点击表格行跳转到企业详情页面
const getRow = (row) => {
  console.log(row.enterpriseName)
  navToEnterPriseInfo(row.enterpriseName)
  return row
}

// 导航到企业详情页面
function navToEnterPriseInfo(enterpriseName) {
  router.push({
    path: 'enterprise_detail',
    query: {
      enterpriseName: enterpriseName
    }
  })
}

</script>

<template>
  <div class="container">

    <Header :visible="true">
      <ChainSelector>

      </ChainSelector>
        企业数据库
    </Header>
    <div class="docker">
      <div class="industry-selector">

          <IndustrySelector :top="topIndustry" :bottom="bottomIndustry" :mid="midIndustry" @to-industries="handleSwitchIndustry">

          </IndustrySelector>
      </div>
      <div class="base-container">
        <div class="base-header">
          <div class="base-searcher">
            <el-input
                v-model="searchKey"
                style="width: 75%;flex-grow: 1;height: 50px"
                size="large"
                placeholder="搜索企业"
            />
            <el-button color="#2358b4" size="large" style="width: 160px;margin-left: 30px;" v-model="searchKey" @click="doSearch(searchKey)" >
              搜索
            </el-button>
          </div>
          <div class="base-info">
           <div class="info-block" >
              <div class="info-number">
                {{enterpriseNum}}<span>家</span>
              </div>
             <div class="info-label">
               共有企业
             </div>
           </div>
           <div class="info-block" >
             <div class="info-number">
               {{enterpriseValue}}<span>千万</span>
             </div>
             <div class="info-label">
               共有产值
             </div>
           </div>
         </div>

        </div>
        <div class="base-content">
          <div class="table-container">
            <el-table size="small"  height="100%" :data="enterpriseTable"
                      :row-class-name="tableRowClassName" @row-click="getRow" v-loading="isLoading" element-loading-background="rgba(0, 0, 0, 0.8)">
              <el-table-column type="index" label="序号" :index=getIndex />
              <el-table-column  prop="enterpriseName" label="企业名"/>
              <el-table-column  prop="industryName" label="相关产业"/>
              <el-table-column  prop="enterprisePerson" label="联系人"/>
              <el-table-column  prop="enterprisePhone" label="联系电话"/>
              <el-table-column  prop="enterpriseRating" label="评分"/>

            </el-table>
          </div>
        </div>
      </div>
    </div>
  </div>

</template>

<style scoped>
.container{
  background-image: url("../../assets/enterprisebase/bg.jpg");
  background-repeat: no-repeat;
  background-size: cover;
  width: 100%;
  height: 100vh;
}
.docker{
  height: 88vh;
  display: flex;

}
.industry-selector{
  width: 22%;
  min-width: 22%;
  height: inherit;
  display: grid;
  grid-template-rows: 33.33% 33.33% 33.33%;
}
.base-container{
  flex-grow: 1;
  padding: 10px;
}
.base-header{
  height: 15vh;
  width: 100%;
  display: flex;
  align-items: center;
}
.base-searcher{
  width: 60%;
  display: flex;
  flex-direction: row;
  align-items: center;
  margin-left: 10px;
  margin-right: 20px;
}

.base-info{
  flex-grow: 1;
  display: flex;
  align-items: center;
  justify-content: space-around;
}
.info-block{
  width: fit-content;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
}
.info-block span{
  font-size: 12px;
}
.info-number{
  width: fit-content;
  font-family: NUMBER ;
  font-size: 4vh;
  color: #d30c25;
  margin-bottom: 5px;
}
.info-label{
  width: fit-content;
  color: white;
  font-size: 12px ;
}
.base-content{

  /*width: 100%;*/

}
.table-container{
  margin-left: 10px;
  margin-right: 10px;
}

/* // 表格斑马自定义颜色 */
:deep(.el-table__row.warning-row) {
  background: rgba(19, 56, 100, 0.8);
}
.chain-selector{
  left: unset;
  right: 78%;
}
</style>