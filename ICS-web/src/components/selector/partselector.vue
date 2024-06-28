<script setup>
import {onMounted} from "vue";
import  {part} from "./index.js";

// 定义产业链各部分数据
const parts = [
  {
    value: '上游', // 产业链部分的值
    label: '上游'  // 产业链部分的标签
  },
  {
    value: '中游', // 产业链部分的值
    label: '中游'  // 产业链部分的标签
  },
  {
    value: '下游', // 产业链部分的值
    label: '下游'  // 产业链部分的标签
  }
];



  onMounted(()=>{
  })

</script>

<template>
  <div class="part-selector">
    <el-select class="selector"
               v-model="part"
               placehoder="Default"
               size="small"
               style="width:60px;"
               >
      <el-option v-for="data in parts"
                 :key="data.value"
                 :label="data.label"
                 :value="data.value">

      </el-option>
    </el-select>
  </div>
</template>

<style scoped>
  .part-selector{
    position: absolute;
    top: 0;
    right: 6vh;
    --el-fill-color-blank: rgba(57, 124, 196,0.8);
    --el-text-color-regular:#fff;
    z-index: 99;
  }
</style>