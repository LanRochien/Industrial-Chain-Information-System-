<script setup>
import { onMounted, ref, watch } from "vue"; // 从Vue库中导入onMounted、ref和watch函数
import echarts from "./echarts.js"; // 导入echarts库

// 接收父组件传递的props
const datas = defineProps(['data']);

// 定义ref变量，用于绑定DOM元素和存储数据
const regPolar = ref();
const enterpriseName = ref();
const enterpriseCount = ref();
let regPolarCharts;
const maxReg = ref();
const minReg = ref();

// 获取表格数据，并更新ref变量
function getTableData() {
  maxReg.value = Math.max(datas.data.count); // 获取最大注册企业数量
  minReg.value = 0; // 设置最小值为0
  enterpriseName.value = datas.data.name; // 获取企业名称列表
  enterpriseCount.value = datas.data.count; // 获取企业数量列表
}

// 刷新表格数据，并更新图表
function tableRefresh() {
  getTableData();
  regPolarCharts.setOption({
    radiusAxis: {
      axisLabel: { // 坐标轴刻度标签的相关设置
        show: false, // 是否显示
        interval: "auto", // 坐标轴刻度标签的显示间隔
        inside: false, // 刻度标签是否朝内
        margin: 8, // 刻度标签与轴线之间的距离
      },
    },
    angleAxis: {
      data: enterpriseName.value, // 更新企业名称数据
    },
    series: {
      data: enterpriseCount.value, // 更新企业数量数据
    },
  });
}

// 监听datas变化，调用tableRefresh函数
watch(datas, tableRefresh);

// 在组件挂载后初始化图表
onMounted(() => {
  regPolarCharts = echarts.init(regPolar.value); // 初始化echarts实例
  const option = {
    title: [
      {
        text: '注册企业对比统计', // 图表标题
        textStyle: {
          color: '#ffffff', // 标题文本颜色
        },
      },
    ],
    textStyle: {
      color: '#ffffff', // 全局文本颜色
    },
    polar: {
      radius: [30, '80%'], // 极坐标系的半径范围
    },
    radiusAxis: {
      max: 'dataMax', // 设置最大值为数据的最大值
      min: 0, // 设置最小值为0
    },
    angleAxis: {
      type: 'category', // 类目轴
      data: [], // 初始化数据为空
      startAngle: 75, // 起始角度
    },
    tooltip: {},
    series: {
      type: 'bar', // 柱状图类型
      data: [], // 初始化数据为空
      coordinateSystem: 'polar', // 使用极坐标系
      itemStyle: {
        color: function (params) {
          // 根据数据索引设置不同的颜色
          let colorList = [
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
            '#686b70',
          ];
          return colorList[params.dataIndex];
        },
      },
      label: {
        show: true, // 显示标签
        position: 'middle', // 标签位置
        formatter: '{b}: {c}', // 标签格式
      },
    },
    animation: false, // 禁用动画
  };
  regPolarCharts.setOption(option); // 设置图表配置项
});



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