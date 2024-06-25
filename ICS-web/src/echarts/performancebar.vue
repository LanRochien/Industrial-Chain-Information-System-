<script setup>
import {  onMounted,ref ,watch} from "vue";
import echarts from "./echarts.js";

const perBar=ref()
const industry=ref([])
const performanceValue=ref([])
let performanceBarCharts

const data=defineProps(['data'])

function getTableData(){
  performanceValue.value=data.data.count
  industry.value=data.data.name
}
function tableRefresher(){
  getTableData()
  performanceBarCharts.setOption({
    xAxis:{
      data: industry.value
    },
    series:[
      {
        data:performanceValue.value
      }
    ]
  })
}
watch(data,tableRefresher)
onMounted(()=>{
  performanceBarCharts=echarts.init(perBar.value)
  const option={
    title:[
      {
        text: '产业内上市企业公司业绩',
        textStyle:{
          color:'#ffffff'
        }
      }
    ],
    textStyle:{
      color:'#ffffff'

    },
    xAxis: {
      type: 'category',
      data: []
    },
    yAxis: {
      type: 'value'
    },
    series: [
      {
        data: [],
        type: 'bar',
        itemStyle:{
            color: function (params){
              let colorList =[
                '#43ef7f',
                '#ca8622',
                '#e04a20',
                '#1a5bdc',
                '#ee1f1b',
                '#2a8bd2',
                '#32d0e5',
                '#ea5727',
                '#3bee9b',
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