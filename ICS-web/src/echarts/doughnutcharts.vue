<script setup>
import { reactive, inject, onMounted,ref } from "vue";
const echarts = inject("$echarts");

const doughnut=ref()
onMounted(()=>{

  const doughnutCharts=echarts.init(doughnut.value)
  const option={
    tooltip: {
      trigger: 'item'
    },
    legend: {
      top: '5%',
      left: 'center'
    },
    series: [
      {
        name: 'Access From',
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
            fontSize: 40,
            fontWeight: 'bold'
          }
        },
        labelLine: {
          show: false
        },
        data: [
          { value: 1048, name: 'Search Engine' },
          { value: 735, name: 'Direct' },
          { value: 580, name: 'Email' },
          { value: 484, name: 'Union Ads' },
          { value: 300, name: 'Video Ads' }
        ]
      }
    ]
  }
  doughnutCharts.setOption(option)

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