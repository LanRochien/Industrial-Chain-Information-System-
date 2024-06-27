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
  minReg.value=0
  enterpriseName.value=datas.data.name
  enterpriseCount.value=datas.data.count
}
function tableRefresh(){
  getTableData()
  regPolarCharts.setOption({
    radiusAxis: {
        axisLabel:{                     //坐标轴刻度标签的相关设置
            show:false,                  //是否显示
            interval:"auto",            //坐标轴刻度标签的显示间隔，在类目轴中有效。默认会采用标签不重叠的策略间隔显示标签。可以设置成 0 强制显示所有标签。如果设置为 1，表示『隔一个标签显示一个标签』，如果值为 2，表示隔两个标签显示一个标签，以此类推
            inside:false,               //刻度标签是否朝内，默认朝外
            margin:8,                   //刻度标签与轴线之间的距离

        },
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
      radius: [30, '80%']
    },
    radiusAxis: {

        max:'dataMax',
        min:0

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