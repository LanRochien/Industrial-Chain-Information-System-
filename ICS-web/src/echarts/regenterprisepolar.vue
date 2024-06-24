<script setup>
import {  onMounted,ref ,watch} from "vue";
import echarts from "./echarts.js";
import {chainName,part} from "../components/selector/index.js";


const regPolar=ref()
const enterpriseName=ref(['a', 'b', 'c', 'd'])
const enterpriseReg=ref([2, 9, 74, 10])
const maxReg=ref(10)
const minReg=ref(5)
onMounted(()=>{
  const regPolarCharts=echarts.init(regPolar.value)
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
      min:maxReg.value,
      max: minReg.value
    },
    angleAxis: {
      type: 'category',
      data: enterpriseName.value,
      startAngle: 75
    },
    tooltip: {},
    series: {
      type: 'bar',
      data: enterpriseReg.value,
      coordinateSystem: 'polar',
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