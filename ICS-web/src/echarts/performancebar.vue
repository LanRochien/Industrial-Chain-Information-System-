<script setup>
import {  onMounted,ref ,watch} from "vue";
import echarts from "./echarts.js";

const perBar = ref(); // 引用perBar DOM元素
const industry = ref([]); // 存储行业名称
const performanceValue = ref([]); // 存储企业业绩数据
let performanceBarCharts; // 用于存储ECharts实例

const data = defineProps(['data']); // 接收父组件传递的数据属性

// 获取表格数据
function getTableData() {
  performanceValue.value = data.data.count; // 将数据中的企业业绩数量赋值给performanceValue
  industry.value = data.data.name; // 将数据中的行业名称赋值给industry
}

// 刷新表格数据
function tableRefresher() {
  getTableData();
  performanceBarCharts.setOption({
    xAxis: {
      data: industry.value // 更新x轴数据
    },
    series: [
      {
        data: performanceValue.value // 更新系列数据
      }
    ]
  });
}

// 监听data的变化，并刷新表格
watch(data, tableRefresher);

// 组件挂载时初始化ECharts实例并设置图表配置
onMounted(() => {
  performanceBarCharts = echarts.init(perBar.value); // 初始化ECharts实例
  const option = {
    title: [
      {
        text: '产业内上市企业公司业绩', // 图表标题
        textStyle: {
          color: '#ffffff' // 标题文字颜色
        }
      }
    ],
    textStyle: {
      color: '#ffffff' // 图表文字颜色
    },
    xAxis: {
      type: 'category',
      data: [] // 初始化x轴数据为空
    },
    yAxis: {
      type: 'value' // y轴类型为数值
    },
    series: [
      {
        data: [], // 初始化系列数据为空
        type: 'bar', // 图表类型为柱状图
        itemStyle: {
          color: function (params) {
            // 根据数据索引设置不同的颜色
            let colorList = [
              '#43ef7f', '#ca8622', '#e04a20', '#1a5bdc', '#ee1f1b',
              '#2a8bd2', '#32d0e5', '#ea5727', '#3bee9b', '#09639d',
              '#686b70'
            ];
            return colorList[params.dataIndex];
          }
        }
      }
    ]
  };
  performanceBarCharts.setOption(option); // 设置图表配置
});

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