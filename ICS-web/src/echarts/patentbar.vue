<script setup>
import {  onMounted,ref ,watch} from "vue";
import echarts from "./echarts.js";
const patentBar=ref()
const industry=ref(['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'])
const patentValue=ref([120, 200, 150, 80, 70, 110, 130])
let patentBarCharts
const data=defineProps(['data'])


function getTableData(){
  industry.value=data.data.name
  patentValue.value=data.data.count
}
function tableRefresher(){
  getTableData()
  patentBarCharts.setOption({
    xAxis: {
      type: 'category',
      data: industry.value
    },
    series: [
      {
        data: patentValue.value,
      }]
  })

}
watch(data,tableRefresher)
onMounted(()=>{
   patentBarCharts=echarts.init(patentBar.value)
  const option={
    title:[
      {
        text: '公司专利情况分析统计',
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
  patentBarCharts.setOption(option)
})
</script>

<template>
  <div class="patent-bar" ref="patentBar">

  </div>
</template>

<style scoped>
.patent-bar{
  width: 100%;
  height: 100%;
}
</style>