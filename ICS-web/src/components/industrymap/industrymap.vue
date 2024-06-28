<script setup>

import {ref,onMounted,watch} from "vue";
import ChainSelector from "../selector/chainselector.vue";
import axios from '../../api/api.js'
import {useRouter} from "vue-router";
import {chainName,industryName} from "../selector/index.js";

// 使用 Vue Router
const router = useRouter()

// 定义响应式变量来存储公司总数、行业总数和专利总数
const companyTotal = ref(0);
const industryTotal = ref(0);
const patentTotal = ref(0);

// 获取产业链名
const industrychainName = chainName

// 定义响应式变量来存储龙头企业表格数据和市值排名表格数据
const leadingEnterprisesTableData = ref([]);
const valueRankTableData = ref([]);

console.log(leadingEnterprisesTableData);
console.log(valueRankTableData);

// 设置表格行的样式，奇数行应用 "warning-row" 样式
const tableRowClassName = ({ row, rowIndex }) => {
  return rowIndex % 2 == 0 ? "" : "warning-row";
};

// 生成多个产业按钮的名称列表
const upButtonNames = ref([]);
const midButtonNames = ref([]);
const downButtonNames = ref([]);

// 监听产业链名的变化，触发 handleChainChange 函数
watch(industrychainName, handleChainChange)

// 处理从后端获取的产业链数据，生成按钮列表
function handleIndustry(chain) {
  let buttonList = []
  if (chain) {
    for (let item of chain) { // 遍历链数据
      let buttonItem = {}
      for (let it in item) { // 处理每个链数据项
        buttonItem.name = it
        buttonItem.count = item[it]
        buttonList.push(buttonItem)
      }
    }
  }
  return buttonList
}

// 处理企业数据，生成表格数据列表
function handleTableData(enterprises, flag) {
  let tableList = []
  // flag=0 获取龙头企业数据
  if (flag == 0) {
    for (let data of enterprises) {
      let tableItem = {}
      tableItem.name = data.enterpriseName
      tableItem.rank = data.enterpriseRating
      tableItem.industry = data.industryName
      tableItem.value = data.enterprisePerformance
      tableList.push(tableItem)
    }
  } else { // 获取市值排名数据
    for (let data of enterprises) {
      let tableItem = {}
      tableItem.name = data.enterpriseName
      tableItem.rank = data.enterpriseRating
      tableItem.industry = data.industryName
      tableItem.value = data.enterpriseMarketvalue
      tableList.push(tableItem)
    }
  }
  return tableList
}

// 处理产业链名变化，触发数据获取
function handleChainChange() {
  fetchData()
}

// 处理表格行点击事件，导航到企业详情页面
function handleRowClick(row) {
  navToEnterPriseInfo(row.name)
  console.log(row.name)
}

// 组件挂载时调用 fetchData 函数，初始化数据
onMounted(() => {
  fetchData()
})

// 异步获取数据
async function fetchData() {
  // 获取产业链信息
  axios({
    method: 'get',
    url: '/api/industrychain/information',
    params: { industrychainName: industrychainName.value }
  }).then((response) => {
    if (response.data) {
      let industry = response.data
      upButtonNames.value = handleIndustry(industry.top)
      midButtonNames.value = handleIndustry(industry.mid)
      downButtonNames.value = handleIndustry(industry.bottom)
    }
  })

  // 获取统计数据
  axios({
    method: 'get',
    url: '/api/industrychain/statistic',
    params: { industrychainName: industrychainName.value }
  }).then((res) => {
    if (res.data) {
      companyTotal.value = res.data.enterprisetotal
      industryTotal.value = res.data.outputtotal
      patentTotal.value = res.data.patenttotal
    }
  })

  // 获取龙头企业排行榜数据
  axios({
    method: 'get',
    url: '/api/recommend/enterprise/leader',
    params: { industrychainName: industrychainName.value }
  }).then((response) => {
    if (response.data) {
      leadingEnterprisesTableData.value = handleTableData(response.data, 0)
    }
  })

  // 获取市值排行榜数据
  axios({
    method: 'get',
    url: '/api/recommend/enterprise/marketvalue',
    params: { industrychainName: industrychainName.value }
  }).then((response) => {
    if (response.data) {
      valueRankTableData.value = handleTableData(response.data, 1)
    }
  })
}

// 导航到产业页面
function navToIndustries(industry) {
  router.push({
    path: 'enterprise_base',
    query: {
      industry: industry
    }
  })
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

// 获取索引值
function getIndex(index) {
  return index + 1
}

</script>


<template>
  <div class="full-screen-background">
    <Header :visible="true">
      <ChainSelector @chain-change="handleChainChange">

      </ChainSelector>
      产业图谱展示
    </Header>
    <div class="layout">
      <div class="main">
        <div class="total">
          <div class="total-grid">
            <div class="total-title">公司总数</div>
            <div class="total-grid-column">
              <div class="total-number">{{ companyTotal }}</div>
              <div class="total-unit">家</div>
            </div>
          </div>

          <div class="total-grid">
            <div class="total-title">产业总量</div>
            <div class="total-grid-column">
              <div class="total-number">{{ industryTotal }}</div>
              <div class="total-unit">亿</div>
            </div>
          </div>

          <div class="total-grid">
            <div class="total-title">专利总数</div>
            <div class="total-grid-column">
              <div class="total-number">{{ patentTotal }}</div>
              <div class="total-unit">个</div>
            </div>
          </div>
        </div>
      </div>
      <div class="grid-box">
        <div class="industry-list">
          <div class="up-chain-label">
            <div class="chain-label-text">
              <div class="chain-text">上游产业</div>
            </div>
            <div class="all-chain-list">
              <div class="chain-list-button" v-if="upButtonNames.length>0" v-for="(item, index) in upButtonNames" >
                <el-button color="#2358b4" @click="navToIndustries(item.name)" size="large">{{ item.name }}({{item.count}})</el-button>
              </div>
            </div>
          </div>
          <div class="mid-chain-label">
            <div class="chain-label-text">
              <div class="chain-text">中游产业</div>
            </div>
            <div class="all-chain-list">
              <div class="chain-list-button" v-if="midButtonNames.length>0" v-for="(item, index) in midButtonNames" >
                <el-button color="#2358b4" @click="navToIndustries(item.name)"  size="large">{{ item.name }}({{item.count}})</el-button>
              </div>
            </div>
          </div>
          <div class="down-chain-label">
            <div class="chain-label-text">
              <div class="chain-text">下游产业</div>
            </div>
            <div class="all-chain-list">
              <div class="chain-list-button" v-if="downButtonNames.length>0" v-for="(item, index) in downButtonNames" >
                <el-button color="#2358b4" @click="navToIndustries(item.name)"  size="large">{{ item.name }}({{item.count}})</el-button>
              </div>
            </div>
          </div>
        </div>


        <div class="recommend">
          <div class="recommend-header">
            <div class="recommend-title">龙头企业推荐</div>
          </div>
          <div class="recommend-table">
            <el-table size="small" height="32vh" :data="leadingEnterprisesTableData"
                      :row-class-name="tableRowClassName"
                      @rowClick="handleRowClick">
                <el-table-column  type="index" :index="getIndex" label="排名" />
              <el-table-column width="40vh" prop="rank" label="评分" />
              <el-table-column width="100vh" prop="name" label="企业名"/>
              <el-table-column width="65vh" prop="industry" label="相关产业"/>
              <el-table-column width="80vh" prop="value" label="市值(千万)"/>
            </el-table>
          </div>
          <div class="recommend-rank-header">
            <div class="recommend-rank-title">企业市值排名列表</div>
          </div>
          <div class="recommend-rank-table">
            <el-table size="small" height="32vh" :data="valueRankTableData" :row-class-name="tableRowClassName" @rowClick="handleRowClick">
                <el-table-column  type="index" :index="getIndex" label="排名" />
                <el-table-column width="40vh" prop="rank" label="评分"/>
              <el-table-column width="100vh" prop="name" label="企业名"/>
              <el-table-column width="65vh" prop="industry" label="相关产业"/>
              <el-table-column width="80vh" prop="value" label="市值(千万)"/>
            </el-table>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.full-screen-background {
  background-image: url('../../assets/industrymap/background.jpg');
  background-size: cover;
  background-repeat: no-repeat;
  background-position: center;
  width: 100%;
  height: 100vh;
  align-items: center;
  justify-content: center;
}

.layout {
  display: grid;
  grid-template-rows: 8vh 75vh;
  grid-row-gap: 2vh;
}

.main {
  display: grid;
  width: 100%;
  grid-template-columns: 25% 30%;
  grid-column-gap: 12%;
}




.total {
  margin-left: 5vh;
  display: grid;
  grid-template-columns: 12vh 12vh 12vh;
  color: white;
}

.total-grid {
  margin-top: 2vh;
  width: 25vh;
  height: 5vh;
  display: grid;
  grid-template-rows: 2vh 3vh;
}

.total-title {
  font-size: 1.5vh;
}

.total-grid-column {
  font-size: 3vh;
  display: grid;
  /* 第一列自适应，第二列占据剩余空间 */
  grid-template-columns: minmax(min-content, max-content) 1fr;
  grid-column-gap: 0.5vh;
}

.total-number {
  width: fit-content;
  text-align: center;
  font-family: NUMBER;
  margin-top: 1vh;
  color: #3cdcd2;
}

.total-unit {
  margin-top: 2vh;
  font-size: 1vh;
  color: #3cdcd2;
}

.grid-box {
  display: grid;
  grid-column-gap: 1%;
  grid-template-columns: 74% 25%;

}

.industry-list {
  background-color: rgba(0, 0, 0, 0.2);
  margin-left: 1vh;
  display: grid;
  grid-template-columns: 32% 32% 32%;
  grid-column-gap: 1%;
  border-radius: 12px;
}

.up-chain-label, .mid-chain-label, .down-chain-label {
  margin-left: 2vh;
  margin-top: 1vh;
  height: 74vh;
  border-radius: 12px 12px 0px 0px;
  display: grid;
  grid-template-rows: 10vh 64vh;
}

.chain-label-text {
  background-color: rgba(2, 101, 203, 0.8);
  border-radius: 12px;
  font-size: 2.5vh;
  color: white;
  text-align: center;
  display: flex;
  align-items: center; /* 垂直居中 */
  justify-content: center; /*水平居中*/
}

.all-chain-list {
  margin-left: 1vh;
  margin-top: 1vh;
  display: flex;
  flex-wrap: wrap;
  align-items: flex-start;
  align-content: flex-start;
  max-height: 62vh; /* 设置最大高度 */
  overflow: auto;
}

/* 自定义滚动条的样式 */
.all-chain-list::-webkit-scrollbar {
  width: 0.8vh;
}

.all-chain-list::-webkit-scrollbar-thumb {
  background: #888;
  border-radius: 5px;
}

.all-chain-list::-webkit-scrollbar-thumb:hover {
  background: rgba(255, 255, 255, 0.6);
}

.chain-list-button {
  margin-right: 1vh;
  margin-left: 1vh;
  margin-top: 1.5vh;
}

.el-table {
  --el-table-border-color: transparent;
  --el-table-border: none;
  --el-table-text-color: rgba(255, 255, 255, 0.7);
  --el-table-header-text-color: rgba(255, 255, 255, 0.8);
  --el-table-row-hover-bg-color: rgba(22, 75, 176, 0.5);
  --el-table-current-row-bg-color: transparent;
  --el-table-header-bg-color: transparent;
  --el-table-bg-color: transparent;
  --el-table-tr-bg-color: rgba(0, 0, 0, 0);
  --el-table-expanded-cell-bg-color: transparent;


}

/* // 表格斑马自定义颜色 */
::v-deep .el-table__row.warning-row {
  background: rgba(19, 56, 100, 0.8);
}

.recommend {
  display: grid;
  /*对应表单大小*/
  grid-template-rows: 5vh 32vh 6vh 32vh;
  background-color: rgba(0, 0, 0, 0.2);
  border-radius: 12px;
  margin-right: 1vh;
}

.recommend-title, .recommend-rank-title {
  margin-left: 6vh;
  font-size: 1.8vh;
  color: rgba(255, 255, 255, 0.8);
  font-weight: bold;
}

.recommend-title {
  margin-top: 2vh;
}

.recommend-rank-title {
  margin-top: 3vh;
}

.recommend-table, .recommend-rank-table {
    cursor:pointer ;
    width: 40vh;
  margin: 0vh auto;
}

</style>