<script setup>

import {watch ,ref,onMounted} from "vue";
import {chainName,industryName} from "../../selector/index.js";

// 定义组件的 props，包含 'top'，'mid' 和 'bottom' 三个部分
const parts = defineProps(['top', 'mid', 'bottom'])

// 定义组件的事件，包含 'to-industries' 事件
const emit = defineEmits(['to-industries'])

// 定义三个响应式变量，用来存储顶部、中部和底部的行业数据
const topIndustry = ref();
const midIndustry = ref();
const bottomIndustry = ref();

// 监听 parts 对象的变化，一旦发生变化就调用 getIndustries 函数
watch(parts, getIndustries)

// 获取行业数据并更新相应的响应式变量
function getIndustries() {
  console.log(parts.top)  // 打印 parts 对象的 top 属性值
  topIndustry.value = parts.top
  midIndustry.value = parts.mid
  bottomIndustry.value = parts.bottom
}

// 更新 industryName 的值
function getIndustry(industry) {
  industryName.value = industry
}

// 组件挂载时调用 getIndustries 函数，初始化响应式变量的值
onMounted(() => {
  getIndustries()
})


</script>

<template>

  <div class="chain-docker">
    <div class="chain-part">
      上游
    </div>
    <div class="industry-container">
      <div class="industry-docker">
        <div class="industry-option" v-for="(item, index) in topIndustry">
          <el-button color="#2358b4" size="large" @click="$emit('to-industries',item.name)">{{ item.name }}({{item.count}})</el-button>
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
        <div class="industry-option" v-for="(item, index) in midIndustry" >
          <el-button color="#2358b4" size="large" @click="$emit('to-industries',item.name)">{{ item.name }}({{item.count}})</el-button>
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
        <div class="industry-option" v-for="(item, index) in bottomIndustry" >
          <el-button color="#2358b4" size="large" @click="$emit('to-industries',item.name)">{{ item.name }}({{item.count}})</el-button>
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
.industry-container::-webkit-scrollbar {
  width: 0.8vh;
}

.industry-container::-webkit-scrollbar-thumb{
  background: #888;
  border-radius: 5px;
}

.industry-container::-webkit-scrollbar-thumb:hover {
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