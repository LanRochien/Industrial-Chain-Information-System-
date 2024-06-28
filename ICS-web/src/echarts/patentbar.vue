<script setup>
import {  onMounted,ref ,watch} from "vue";
import echarts from "./echarts.js";
const patentBar=ref()
const industry=ref(['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'])
const patentValue=ref([120, 200, 150, 80, 70, 110, 130])

let patentBarCharts

// 定义接收父组件传递的数据属性
let data = defineProps(['data']);

// 创建响应式变量来存储行业名称和专利数量
const industry = ref([]);
const patentValue = ref([]);

// 获取表格数据
function getTableData() {
  industry.value = data.data.name; // 将数据中的行业名称赋值给industry
  patentValue.value = data.data.count; // 将数据中的专利数量赋值给patentValue
}

// 刷新表格数据
function tableRefresher() {
  getTableData();
  patentBarCharts.setOption({
    xAxis: {
      type: 'category',
      data: industry.value // 更新x轴数据
    },
    series: [
      {
        data: patentValue.value, // 更新系列数据
      }
    ]
  });
}

// 监听data的变化，并刷新表格
watch(data, tableRefresher);

// 组件挂载时初始化ECharts实例并设置图表配置
onMounted(() => {
  patentBarCharts = echarts.init(patentBar.value); // 初始化ECharts实例
  const option = {
    title: [
      {
        text: '公司专利情况分析统计', // 图表标题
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
              '#ee1f1b', '#2a8bd2', '#32d0e5', '#ea5727', '#3bee9b',
              '#43ef7f', '#ca8622', '#e04a20', '#1a5bdc', '#09639d',
              '#686b70'
            ];
            return colorList[params.dataIndex];
          }
        },
      }
    ]
  };
  patentBarCharts.setOption(option); // 设置图表配置
});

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