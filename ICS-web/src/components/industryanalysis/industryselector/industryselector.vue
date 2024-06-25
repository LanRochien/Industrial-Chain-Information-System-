<script setup>

import {watch ,ref,onMounted} from "vue";
import {chainName,industryName} from "../../selector/index.js";

const parts=defineProps(['top','mid','bottom'])
const emit = defineEmits(['to-industries'])
const topIndustry = ref();
const midIndustry=ref();
const bottomIndustry=ref();
watch(parts,getIndustries)
function getIndustries(){
  console.log(parts.top)
  topIndustry.value=parts.top
  midIndustry.value=parts.mid
  bottomIndustry.value=parts.bottom
}
function getIndustry(industry){
  industryName.value=industry

}
onMounted(()=>{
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