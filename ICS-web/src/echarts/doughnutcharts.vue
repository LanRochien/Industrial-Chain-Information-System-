<script setup>
import {  onMounted,ref ,watch} from "vue";
import echarts from "./echarts.js";


let data=defineProps(['data'])
const doughnut=ref()
const doughnutData=ref([{
  value:'',
  name:'上游'
},{
  value:'',
  name:'中游'
},{
  value:'',
  name:'下游'
}])
let doughnutCharts


function getDoughnutData(){
for (let index in data.data){
  doughnutData.value[index].value=data.data[index]
}
}
function doughnuntRefresher(){
  getDoughnutData()
  doughnutCharts.setOption({
    series:[{
      data:doughnutData.value
    }]
  })
}
watch(data,doughnuntRefresher)
onMounted(()=>{
  doughnutCharts=echarts.init(doughnut.value)
  const option={
    title: [
      {
        text: '产业对比数据',
        textStyle:{
          color:'#ffffff'
        }
      }
    ],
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
        enterpriseName: '',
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
        data: []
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