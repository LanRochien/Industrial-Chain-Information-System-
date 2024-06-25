<script setup>
import {  onMounted,ref ,watch} from "vue";
import echarts from "./echarts.js";

const datas=defineProps(['data'])

const regPolar=ref()

const enterpriseName=ref()
const enterpriseCount=ref()
let regPolarCharts
const maxReg=ref()
const minReg=ref()
 function getTableData(){

  maxReg.value=Math.max(datas.data.count)
  minReg.value=Math.min(datas.data.count)
  enterpriseName.value=datas.data.name
  enterpriseCount.value=datas.data.count
}
function tableRefresh(){
  getTableData()
  regPolarCharts.setOption({
    radiusAxis: {
      min:maxReg.value,
      max:minReg.value
    },
    angleAxis:{
      data:enterpriseName.value
    },
    series:{
      data:enterpriseCount.value
    }
  })
}
watch(datas,tableRefresh)


onMounted(()=>{
  regPolarCharts=echarts.init(regPolar.value)
  const option={

    title: [
      {
        text: '注册企业对比统计',
        textStyle:{
          color:'#ffffff'
        }
      }
    ],
      textStyle:{
        color:'#ffffff'

    },
    polar: {
      radius: [35, '90%']
    },
    radiusAxis: {
      min:0,
      max:0
    },
    angleAxis: {
      type: 'category',
      data: [],
      startAngle: 75
    },
    tooltip: {},
    series: {
      type: 'bar',
      data: [],
      coordinateSystem: 'polar',
      itemStyle:{

          color: function (params){
            let colorList =[

              '#2a8bd2',
              '#32d0e5',
              '#ea5727',
              '#3bee9b',
              '#43ef7f',
              '#ca8622',
              '#e04a20',
              '#ee1f1b',
              '#1a5bdc',
              '#09639d',
              '#686b70'
            ]
            return colorList[params.dataIndex];
          }

      },
      label: {
        show: true,
        position: 'middle',
        formatter: '{b}: {c}',

      }
    },
    animation: false
  };
  regPolarCharts.setOption(option)
})


</script>

<template>
  <div class="reg-polar" ref="regPolar">

  </div>
</template>

<style scoped>
.reg-polar{
  width: 100%;
  height: 100%;
}
</style>