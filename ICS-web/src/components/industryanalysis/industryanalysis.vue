<script setup>
import Header from '../header/header.vue'
import {ref, watch, onMounted} from 'vue'
import {useRouter} from "vue-router";
import {chainName, industryName, part} from "../selector/index.js";
import axios from '../../api/api.js'
import PartSelector from "../selector/partselector.vue";
import IndustrySelector from "./industryselector/industryselector.vue";
import doughnut from '../../echarts/doughnutcharts.vue'
import regpolar from '../../echarts/regenterprisepolar.vue'
import performancebar from '../../echarts/performancebar.vue'
import patentbar from '../../echarts/patentbar.vue'

// 使用Vue Router
const router = useRouter();

const highIndustries = ref([]); // 上游产业链
const middleIndustries = ref([]); // 中游产业链
const lowIndustries = ref([]); // 下游产业链

// 注册企业统计表数据
const regEnterprises = ref({
  name: [],
  count: []
});
const perEnterprises = ref({
  name: [],
  count: []
});
const patEnterprises = ref({
  name: [],
  count: []
});

const partTableData = ref(); // 部分表数据
const pointTableData = ref(); // 重点推荐表数据
const localTableData = ref(); // 本地推荐表数据

const topIndustry = ref([]); // 顶部产业链
const midIndustry = ref([]); // 中间产业链
const bottomIndustry = ref([]); // 底部产业链

const comparisonData = ref([]); // 产业对比数据

// 设置斑马线样式
const tableRowClassName = ({ row, rowIndex }) => {
  return rowIndex % 2 == 0 ? "" : "warning-row";
};

// 获取索引
function getIndex(index) {
  return index + 1;
}

// 监听数据变化
watch(chainName, chainUpdate);
watch(industryName, industryUpdate);
watch(part, partUpdate);

// 产业链更新处理
function chainUpdate() {
  handleIndustries();
  handlePartEnterprise();
  handleOtherRecommend();
  handleStatisticData();
}

// 产业更新处理
function industryUpdate() {
  handleOtherRecommend();
}

// 部分更新处理
async function partUpdate() {
  handleStatisticData();
  handlePartEnterprise();
}

// 获取和产业链划分相关的数据
function handleStatisticData() {
  let tempReg = {
    name: [],
    count: []
  };
  let tempPer = {
    name: [],
    count: []
  };
  let tempPat = {
    name: [],
    count: []
  };
  let data = {
    industrychainName: chainName,
    industrychainDivision: part
  };
  axios({
    method: 'get',
    url: '/api/industry/statistic',
    params: {
      industrychainName: chainName.value,
      industrychainDivision: part.value
    }
  }).then((res) => {
    let enterprises = res.data.enterprise;
    let performances = res.data.performance;
    let patents = res.data.patents;

    // 处理企业数据
    for (let item of enterprises) {
      for (let key in item) {
        tempReg.name.push(key);
        tempReg.count.push(item[key]);
      }
    }

    // 处理业绩数据
    for (let item of performances) {
      for (let key in item) {
        tempPer.name.push(key);
        tempPer.count.push(item[key]);
      }
    }

    // 处理专利数据
    for (let item of patents) {
      for (let key in item) {
        tempPat.name.push(key);
        tempPat.count.push(item[key]);
      }
    }

    // 更新响应式数据
    regEnterprises.value = tempReg;
    perEnterprises.value = tempPer;
    patEnterprises.value = tempPat;
  });
}

// 处理部分企业数据
function handlePartEnterprise() {
  let tempTable = [];
  let data = {
    industrychainName: chainName,
    industrychainDivision: part
  };
  axios({
    method: 'get',
    url: '/api/recommend/industrychain/part',
    params: {
      industrychainName: chainName.value,
      industrychainDivision: part.value
    }
  }).then((res) => {
    if (res.data) {
      for (let item of res.data) {
        let tempItem = {
          name: '',
          rate: ''
        };
        tempItem.name = item.enterpriseName;
        tempItem.rate = item.enterpriseRating;
        tempTable.push(tempItem);
      }
      partTableData.value = tempTable;
    }
  });
}

// 处理其他推荐数据
function handleOtherRecommend() {
  let tempPointTable = [];
  let tempLocalTable = [];

  // 重点推荐请求
  axios({
    method: 'get',
    url: '/api/recommend/enterprise/key_investment',
    params: {
      industrychainName: chainName.value,
      industryName: industryName.value
    }
  }).then((res) => {
    if (res.data) {
      for (let item of res.data) {
        let tempPointItem = {
          name: '',
          rate: ''
        };
        tempPointItem.name = item.enterpriseName;
        tempPointItem.rate = item.enterpriseRating;
        tempPointTable.push(tempPointItem);
      }
      pointTableData.value = tempPointTable;
    }
  });

  // 本地推荐请求
  axios({
    method: 'get',
    url: '/api/recommend/enterprise/local',
    params: {
      industrychainName: chainName.value,
      industryName: industryName.value
    }
  }).then((res) => {
    if (res.data) {
      for (let item of res.data) {
        let tempLocalItem = {
          name: '',
          rate: ''
        };
        tempLocalItem.name = item.enterpriseName;
        tempLocalItem.rate = item.enterpriseRating;
        tempLocalTable.push(tempLocalItem);
      }
      localTableData.value = tempLocalTable;
    }
  });
}

// 获取和产业相关的数据
function handleIndustry(chain) {
  let buttonList = [];
  if (chain) {
    for (let item of chain) { // 处理后端map数据
      let buttonItem = {};
      for (let it in item) {
        buttonItem.name = it;
        buttonItem.count = item[it];
        buttonList.push(buttonItem);
      }
    }
  }
  return buttonList;
}

// 处理产业链信息
function handleIndustries() {
  let industrychainName = chainName;

  // 获取产业链信息
  axios({
    method: 'get',
    url: '/api/industrychain/information',
    params: {
      industrychainName: chainName.value
    }
  }).then((res) => {
    if (res) {
      let industry = res.data;
      topIndustry.value = handleIndustry(industry.top);
      midIndustry.value = handleIndustry(industry.mid);
      bottomIndustry.value = handleIndustry(industry.bottom);
      industryName.value = topIndustry.value[0].name;
      handleComparison();
    }
  });
}

// 处理产业对比数据和强中弱关系
function handleComparison() {
  let tempList = [];
  highIndustries.value = [];
  middleIndustries.value = [];
  lowIndustries.value = [];
  let tempData = [topIndustry.value, midIndustry.value, bottomIndustry.value];
  for (let index = 0; index < 3; index++) {
    let num = 0;
    for (let item of tempData[index]) {
      num += item.count;
      if (item.count > 5) {
        highIndustries.value.push(item.name);
      } else if (item.count > 3) {
        middleIndustries.value.push(item.name);
      } else {
        lowIndustries.value.push(item.name);
      }
    }
    tempList[index] = num;
  }
  comparisonData.value = tempList;
}

// 切换到特定产业
function switchToIndustry(industry) {
  industryName.value = industry;
}

// 获取行数据并导航到企业信息页面
const getRow = (row) => {
  console.log(row.name);
  navToEnterPriseInfo(row.name);
  return row;
};

// 导航到企业信息页面
function navToEnterPriseInfo(enterpriseName) {
  router.push({
    path: 'enterprise_detail',
    query: {
      enterpriseName: enterpriseName
    }
  });
}

// 处理行点击事件
function handleRowClick(row) {
  navToEnterPriseInfo(row.name);
}

// 组件挂载时执行的函数
onMounted(() => {
  handleIndustries();
  handlePartEnterprise();
  handleOtherRecommend();
  handleStatisticData();
});

</script>

<template>

  <div class="analysis-container">

    <Header :visible="true" >
      <ChainSelector >
      </ChainSelector>
      产业链智能分析
    </Header>
    <div class="analysis-docker">
      <div class="analysis-left">
        <IndustrySelector :top="topIndustry" :bottom="bottomIndustry" :mid="midIndustry" @to-industries="switchToIndustry">

        </IndustrySelector>
      </div>
      <div class="analysis-mid">
        <div class="mid-container">
          <div class="mid-top">
            <div class="side">
              <div class="evaluate">强</div>
              <div class="evaluate">中</div>
              <div class="evaluate">弱</div>
            </div>
            <div class="industry-set">
              <div class="evaindustry-docker">
                <div class="industry-list" v-for="name in highIndustries">
                      {{name}}
                </div>
              </div>
              <div class="evaindustry-docker">
                <div class="industry-list" v-for="name in middleIndustries">
                  {{name}}
                </div>
              </div>
              <div class="evaindustry-docker">
                <div class="industry-list" v-for="name in lowIndustries">
                  {{name}}
                </div>
              </div>
            </div>
          </div>
        </div>
        <div class="mid-container bi-area">
          <div class="mid-mid">
              <doughnut :data="comparisonData">

              </doughnut>
          </div>
          <div class="recommend-grid">
            <div class="recommend-header">
              <div class="recommend-title">本地{{chainName}}企业名单</div>
            </div>
            <div class="table-container">
              <el-table size="small"  height="100%" :data="localTableData"
                        :row-class-name="tableRowClassName" @rowClick="handleRowClick">
                <el-table-column  type="index" :index="getIndex" label="排名" />
                <el-table-column  prop="name" label="企业名"/>
                <el-table-column  prop="rate" label="推荐分"/>

              </el-table>
            </div>
          </div>
        </div>
        <div class="mid-container bi-area" >
          <div class="recommend-grid">
            <div class="recommend-header">
              <div class="recommend-title">重点招商推荐企业</div>
            </div>
            <div class="table-container">
              <el-table size="small"  height="100%" :data="pointTableData"
                        :row-class-name="tableRowClassName" @rowClick="handleRowClick">
                <el-table-column  type="index" :index="getIndex"  label="排名" />
                <el-table-column  prop="name" label="企业名"/>
                <el-table-column  prop="rate" label="推荐分"/>
              </el-table>
          </div>
        </div>
        <div class="recommend-grid">
          <div class="recommend-header">
            <div class="recommend-title">产业链划分推荐企业</div>
          </div>

          <div class="table-container">
            <el-table size="small"  height="100%" :data="partTableData"
                      :row-class-name="tableRowClassName" @rowClick="handleRowClick">
              <el-table-column type="index" :index="getIndex"  label="排名" />
              <el-table-column  prop="name" label="企业名"/>
              <el-table-column  prop="rate" label="推荐分"/>

            </el-table>
          </div>
        </div>
      </div>

    </div>
      <div class="analysis-right">
        <div class="right-container">

          <PartSelector>

          </PartSelector>
            <regpolar :data="regEnterprises">
            </regpolar>
        </div>
        <div class="right-container">
            <performancebar :data="perEnterprises">

            </performancebar>
        </div>
        <div class="right-container">
          <patentbar :data="patEnterprises">

          </patentbar>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>

.analysis-container{
  background-image: url("../../assets/industryanalysis/bg.jpg");
  background-repeat: no-repeat;
  background-size: cover;
  width: 100%;
  height: 100vh;
}

.analysis-docker{
  width: 100%;
  height: 88vh;
  display: grid;
  grid-template-columns: 25% 50% 25%;
  padding: 0 10px;
}


.analysis-left,.analysis-mid,.analysis-right{
  height: inherit;
  display: grid;
  grid-template-rows: 33.33% 33.33% 33.33%;

}
.industry-container{
  overflow: auto;
}
/* 自定义滚动条的样式 */
.evaindustry-docker::-webkit-scrollbar{
  width: 0.8vh;
}

.evaindustry-docker::-webkit-scrollbar-thumb{
  background: #888;
  border-radius: 5px;
}

.evaindustry-docker::-webkit-scrollbar-thumb:hover {
  background: rgba(255, 255, 255, 0.6);
}

.mid-container ,.right-container{
  width: 100%;
  height: 100%;
}
.mid-top{
  width: 100%;
  height: 100%;
  display: flex;
}
.side{
  margin-left: 20px;
  color: white;
  font-size: 4vh;
  width: fit-content;
  height: 100%;
  display: grid;
  grid-template-rows: 33.33% 33.33% 33.33%;
}

.evaluate{
  margin-top: 5px;
  margin-bottom: 5px;
  aspect-ratio:1/1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  background-position: center;
  background-repeat: no-repeat;
  background-size: 100% 100%;
}

.evaluate:nth-child(1){
  background-image: url("../../assets/industryanalysis/high.svg");
}
.evaluate:nth-child(2){
  background-image: url("../../assets/industryanalysis/mid.svg");
}
.evaluate:nth-child(3){
  background-image: url("../../assets/industryanalysis/low.svg");
}
.industry-set{
  flex-grow: 1;
  display: flex;
  flex-direction: column;

}
.evaindustry-docker{
  background: rgba(12, 35, 70, 0.4);
  margin-left: 3vh;
  margin-top: 0.5vh;
  margin-bottom: 0.5vh;
  width: 90%;
  height: 100%;
  display: flex;
  flex-flow: wrap;
  overflow: auto;

}
.industry-list{
  height: fit-content;
  color: white;
  font-size: 2vh;
  font-weight: normal;
  margin: 5px 5px;
}
.right-container{
  position: relative;
}

.bi-area{
  display: grid;
  grid-template-columns: 50% 50%;
}
.recommend-grid{
  position: relative;
  width: 100%;
  height: 100%;

  display: flex;
  flex-direction: column;
}
.recommend-title{
  margin: 5px 5px;
  font-size: 1.8vh;
  color: rgba(255, 255, 255, 0.8);
  font-weight: bold;
}
.table-container{
  position: relative;
  width: 100%;
  height: 100%;
}

.el-table {
  position: absolute;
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
:deep(.el-table__row.warning-row) {
  background: rgba(19, 56, 100, 0.8);
}

</style>