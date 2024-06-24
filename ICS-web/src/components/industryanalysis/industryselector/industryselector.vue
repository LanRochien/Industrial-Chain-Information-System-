<script setup>

import {watch ,ref} from "vue";
import {chainName, part} from "../../selector/index.js";


const topIndustry = ref([
  {id: 1, name: 'xxx上游测试xxx'},
  {id: 2, name: '生物药'},
  {id: 3, name: '中医药'},
  {id: 4, name: '化学原料及制剂'},
  {id: 5, name: '医疗设备'},
  {id: 6, name: '体外诊断'},
  {id: 7, name: '医疗耗材'},
  {id: 1, name: 'xxx上游测试xxx'},
  {id: 2, name: '生物药'},
  {id: 3, name: '中医药'},
  {id: 4, name: '化学原料及制剂'},
  {id: 5, name: '医疗设备'},
  {id: 6, name: '体外诊断'},
  {id: 7, name: '医疗耗材'},
  {id: 1, name: 'xxx上游测试xxx'},
  {id: 2, name: '生物药'},
  {id: 3, name: '中医药'},
  {id: 4, name: '化学原料及制剂'},
  {id: 5, name: '医疗设备'},
  {id: 6, name: '体外诊断'},
  {id: 7, name: '医疗耗材'},
]);
watch(chainName,getChain)
watch(part,getEnterprise)
function getChain(chain){
  chainName.value=chain
  console.log(chainName)

}
function getIndustry(industry){
  console.log(industry)
}
function getEnterprise(part){
  console.log(part)
}
</script>

<template>

  <div class="chain-docker">
    <div class="chain-part">
      上游
    </div>
    <div class="industry-container">
      <div class="industry-docker">
        <div class="industry-option" v-for="(item, index) in topIndustry" :key="item.id">
          <el-button color="#2358b4" size="large" @click="getIndustry(item.name)">{{ item.name }}</el-button>
        </div>
      </div>
    </div>
  </div>
  <div class="chain-docker">
    <div class="chain-part">
      中游
    </div>
    <div class="industry-container">
      <div class="industry-docker">
        <div class="industry-option" v-for="(item, index) in topIndustry" :key="item.id">
          <el-button color="#2358b4" size="large" @click="getIndustry(item.name)">{{ item.name }}</el-button>
        </div>
      </div>
    </div>
  </div>
  <div class="chain-docker">
    <div class="chain-part">
      下游
    </div>
    <div class="industry-container">
      <div class="industry-docker">
        <div class="industry-option" v-for="(item, index) in topIndustry" :key="item.id">
          <el-button color="#2358b4" size="large" @click="getIndustry(item.name)">{{ item.name }}</el-button>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.chain-docker{
  display: flex;
  flex-direction: column;
  margin-top: 8px;
}
.chain-part{
  border-radius: 12px;
  width: fit-content;
  height: fit-content;
  color: white;
  font-size: 16px;
  font-weight: bold;
  padding: 20px 40px;
  margin-bottom: 20px;
  background-color: rgba(2, 101, 203, 0.8);
}
.industry-container{
  overflow: auto;
}
/* 自定义滚动条的样式 */
.industry-container::-webkit-scrollbar ,.evaindustry-docker::-webkit-scrollbar{
  width: 0.8vh;
}

.industry-container::-webkit-scrollbar-thumb,.evaindustry-docker::-webkit-scrollbar-thumb{
  background: #888;
  border-radius: 5px;
}

.industry-container::-webkit-scrollbar-thumb:hover,.evaindustry-docker::-webkit-scrollbar-thumb:hover {
  background: rgba(255, 255, 255, 0.6);
}
.industry-docker{
  display: flex;
  flex-wrap: wrap;
  align-items: flex-start;
  align-content: flex-start;
}
.industry-option{
  margin-bottom: 10px ;
  margin-right: 10px;
}
</style>