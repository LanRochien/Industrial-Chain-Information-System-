<script setup>
import {  onMounted,ref ,watch} from "vue";
import echarts from "./echarts.js";
import {chainName,part} from "../components/selector/index.js";

const perBar=ref()
const industry=ref(['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'])
const performanceValue=ref([120, 200, 150, 80, 70, 110, 130])
onMounted(()=>{
  const performanceBarCharts=echarts.init(perBar.value)
  const option={
    title:[
      {
        text: '产业内上市企业公司业绩',
        textStyle:{
          color:'#ffffff'
        }
      }
    ],
    xAxis: {
      type: 'category',
      data: industry.value
    },
    yAxis: {
      type: 'value'
    },
    series: [
      {
        data: performanceValue.value,
        type: 'bar',
        itemStyle:{
            color: function (params){
              let colorList =[
                '#ee1f1b',
                '#2a8bd2',
                '#32d0e5',
                '#ea5727',
                '#3bee9b',
                '#43ef7f',
                '#ca8622',
                '#e04a20',
                '#1a5bdc',
                '#09639d',
                '#686b70'
              ]
              return colorList[params.dataIndex];
            }
        },
      }
    ]
  }
  performanceBarCharts.setOption(option)
})
</script>

<template>
<div class="per-bar" ref="perBar">

</div>
</template>

<style scoped>
.per-bar{
  width: 100%;
  height: 100%;
}
</style>