<script setup>
import Header from '../header/header.vue'
import IndustrySelector from "../industryanalysis/industryselector/industryselector.vue";
import ChainSelector from "../selector/chainselector.vue"
import {ref, watch, onMounted} from 'vue'
import {useRoute, useRouter} from 'vue-router'
import {chainName, industryName} from "../selector/index.js";
import axios from "../../api/api.js";

const router = useRouter()
const route = useRoute()
const searchKey = ref()
const enterpriseNum = ref('0')
const enterpriseValue = ref('0')

const enterpriseList = ref([
  {
    enterpriseName: '13',
    industryName: '2',
    enterprisePerson: '33',
    enterprisePhone: '33',
    enterpriseRating: 'dfd'
  },

])
const enterpriseTable = ref()
enterpriseTable.value = enterpriseList.value

const topIndustry = ref([]);
const midIndustry = ref([])
const bottomIndustry = ref([])

watch(searchKey, () => {

  if (searchKey.value == '') {
    enterpriseTable.value = enterpriseList.value
  }
})
watch(chainName, updateChain)
watch(() => route.query.industry, handleSwitchIndustry, {immediate: true})

function updateChain() {
  handleIndustries()
  handleEnterpriseStatistic()
}

function doSearch(key) {
  let data = enterpriseList.value
// fliter和正则表达式实现模糊搜索
  let reg = new RegExp(key)
  enterpriseTable.value = data.filter(item => reg.test(item.name))
}

function handleIndustry(chain) {
  let buttonList = []

  if (chain)
    for (let item in chain) {//处理后端map数据
      let buttonItem = {}
      buttonItem.name = item
      buttonItem.count = chain[item]
      buttonList.push(buttonItem)
    }
  return buttonList
}


function handleIndustries() {
  let industrychainName = chainName
  // 获取产业链信息
  axios({
    method: 'get',
    url: '/api/industrychain/information',
    params: {
      industrychainName: industrychainName,
    }
  }).then((res) => {
    if (res) {
      let industry = res.data
      topIndustry.value = handleIndustry(industry.top[0])
      midIndustry.value = handleIndustry(industry.mid[0])
      bottomIndustry.value = handleIndustry(industry.bottom[0])
    }
  })
}

function handleSwitchIndustry(industry) {
  let tempEnterpriseList = []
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
  })
}

// 企业统计
function handleEnterpriseStatistic() {
  axios({
    method: 'get',
    url: '/api/industry/enterprisestatistics',
    params: {
      industrychainName: chainName.value
    }
  }).then((res) => {
    if (res.data) {
      let industry = res.data
      //企业总数
      let ecount = 0
      // 产值总数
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

onMounted(() => {
  updateChain()
})

const tableRowClassName = ({row, rowIndex}) => {
  if (rowIndex % 2 == 0) {
    return "";
  } else {
    return "warning-row";
  }
};

function getIndex(index) {
  return index + 1
}

const getRow = (row) => {
  console.log(row.enterpriseName)
  navToEnterPriseInfo(row.enterpriseName)
  return row
}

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

        <IndustrySelector :top="topIndustry" :bottom="bottomIndustry" :mid="midIndustry"
                          @to-industries="handleSwitchIndustry">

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
            <el-button color="#2358b4" size="large" style="width: 160px;margin-left: 30px;" v-model="searchKey"
                       @click="doSearch(searchKey)">
              搜索
            </el-button>
          </div>
          <div class="base-info">
            <div class="info-block">
              <div class="info-number">
                {{ enterpriseNum }}<span>家</span>
              </div>
              <div class="info-label">
                共有企业
              </div>
            </div>
            <div class="info-block">
              <div class="info-number">
                {{ enterpriseValue }}<span>千万</span>
              </div>
              <div class="info-label">
                共有产值
              </div>
            </div>
          </div>

        </div>
        <div class="base-content">
          <div class="table-container">
            <el-table size="small" height="100%" :data="enterpriseTable"
                      :row-class-name="tableRowClassName" @row-click="getRow">
              <el-table-column type="index" label="序号" :index="getIndex"/>
              <el-table-column prop="enterpriseName" label="企业名"/>
              <el-table-column prop="industryName" label="相关产业"/>
              <el-table-column prop="enterprisePerson" label="联系人"/>
              <el-table-column prop="enterprisePhone" label="联系电话"/>
              <el-table-column prop="enterpriseRating" label="评分"/>

            </el-table>
          </div>
        </div>
      </div>
    </div>
  </div>

</template>

<style scoped>
.container {
  background-image: url("../../assets/enterprisebase/bg.jpg");
  background-repeat: no-repeat;
  background-size: cover;
  width: 100%;
  height: 100vh;
}

.docker {
  height: 88vh;
  display: flex;

}

.industry-selector {
  width: 22%;
  min-width: 22%;
  height: inherit;
  display: grid;
  grid-template-rows: 33.33% 33.33% 33.33%;
}

.base-container {
  flex-grow: 1;
  padding: 10px;
}

.base-header {
  height: 15vh;
  width: 100%;
  display: flex;
  align-items: center;
}

.base-searcher {
  width: 60%;
  display: flex;
  flex-direction: row;
  align-items: center;
  margin-left: 10px;
  margin-right: 20px;
}

.base-info {
  flex-grow: 1;
  display: flex;
  align-items: center;
  justify-content: space-around;
}

.info-block {
  width: fit-content;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
}

.info-block span {
  font-size: 12px;
}

.info-number {
  width: fit-content;
  font-family: NUMBER;
  font-size: 4vh;
  color: #d30c25;
  margin-bottom: 5px;
}

.info-label {
  width: fit-content;
  color: white;
  font-size: 12px;
}

.base-content {

  width: 100%;

}

.table-container {
  margin-left: 10px;
  margin-right: 10px;
}

.el-table {
  --el-table-border-color: transparent;
  --el-table-border: none;
  --el-table-text-color: rgba(255, 255, 255, 0.7);
  --el-table-header-text-color: rgba(255, 255, 255, 0.8);
  --el-table-row-hover-bg-color: transparent;
  --el-table-current-row-bg-color: transparent;
  --el-table-header-bg-color: transparent;
  --el-table-bg-color: transparent;
  --el-table-tr-bg-color: rgba(0, 0, 0, 0);
  --el-table-expanded-cell-bg-color: transparent;
}

/* // 表格斑马自定义颜色 */
:deep(.el-table__row.warning-row) {
  background: rgba(19, 56, 100, 0.8);
}

.chain-selector {
  left: unset;
  right: 78%;
}
</style>