<script setup>
import {  onMounted,ref ,watch} from "vue";
import echarts from "./echarts.js";


let data = defineProps(['data']); // 接收父组件传递的数据属性
const doughnut = ref(); // 引用doughnut DOM元素
const doughnutData = ref([ // 初始化饼图数据
  {
    value: '',
    name: '上游' // 上游部分
  },
  {
    value: '',
    name: '中游' // 中游部分
  },
  {
    value: '',
    name: '下游' // 下游部分
  }
]);
let doughnutCharts; // 用于存储ECharts实例

// 获取饼图数据并更新doughnutData
function getDoughnutData() {
  for (let index in data.data) {
    doughnutData.value[index].value = data.data[index];
  }
}

// 刷新饼图
function doughnuntRefresher() {
  getDoughnutData();
  doughnutCharts.setOption({
    series: [{
      data: doughnutData.value // 更新饼图数据
    }]
  });
}

// 监听data的变化，并刷新饼图
watch(data, doughnuntRefresher);

onMounted(() => {
  // 初始化ECharts实例
  doughnutCharts = echarts.init(doughnut.value);
  const option = {
    title: [
      {
        text: '产业对比数据', // 标题
        textStyle: {
          color: '#ffffff' // 标题文字颜色
        }
      }
    ],
    tooltip: {
      trigger: 'item' // 提示框触发类型
    },
    legend: {
      top: '5%',
      left: 'center',
      textStyle: {
        color: '#ffffff' // 图例文字颜色
      }
    },
    series: [
      {
        name: '产业链数据', // 数据系列名称
        type: 'pie', // 饼图类型
        radius: ['40%', '70%'], // 内外半径
        avoidLabelOverlap: false,
        label: {
          show: false, // 是否显示标签
          position: 'center' // 标签位置
        },
        emphasis: {
          label: {
            show: true, // 高亮时显示标签
            fontSize: 26, // 标签字体大小
            fontWeight: 'bold', // 标签字体粗细
            color: '#ffffff' // 标签字体颜色
          }
        },
        labelLine: {
          show: false // 是否显示标签连接线
        },
        data: [] // 饼图数据
      }
    ]
  };
  doughnutCharts.setOption(option); // 设置图表配置
});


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