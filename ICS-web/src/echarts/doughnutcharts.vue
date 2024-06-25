<script setup>
import {  onMounted,ref ,watch} from "vue";
import {chainName} from "../components/selector/index.js";
import echarts from "./echarts.js";

const doughnut=ref()
const doughnutData=ref()
doughnutData.value=[{ value: 1048, name: 'Search Engine' },
  { value: 735, name: 'Direct' },
  { value: 580, name: 'Email' },
  { value: 484, name: 'Union Ads' },
  { value: 300, name: 'Video Ads' }]

onMounted(()=>{
  const doughnutCharts=echarts.init(doughnut.value)
  const option={
    tooltip: {
      trigger: 'item'
    },
    legend: {
      top: '5%',
      left: 'center',
      textStyle:{
        color:'#ffffff'
      }
    },
    series: [
      {
        name: '产业对比数据',
        type: 'pie',
        radius: ['40%', '70%'],
        avoidLabelOverlap: false,
        label: {
          show: false,
          position: 'center'
        },
        emphasis: {
          label: {
            show: true,
            fontSize: 26,
            fontWeight: 'bold',
            color:'#fffffff'
          }
        },
        labelLine: {
          show: false
        },
        data: doughnutData.value
      }
    ]
  }
  doughnutCharts.setOption(option)

})
watch(chainName,()=>{
  console.log(chainName)
})
</script>

<template>
  <div class="doughnut" ref="doughnut">

  </div>
</template>

<style scoped>
  .doughnut{
    width: 100%;
    height: 100%;
  }
</style>