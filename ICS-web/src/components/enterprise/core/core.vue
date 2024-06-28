<script setup>
import {ref, computed, watch} from 'vue';
import axios from "axios";
import {useRoute} from "vue-router";

// 使用 useRoute 获取当前路由信息
const route = useRoute()

// 定义响应式变量 configuration，用于存储企业核心数据
let configuration = ref();

// 处理获取企业核心数据的函数，根据传入的企业名称 data 发起请求
function handleCoreData(data) {
  axios({
    method: 'get',
    url: '/api/enterprise/core',
    params: {
      enterprise: data  // 传入企业名称作为参数
    }
  }).then((res) => {
    console.log(res);  // 打印返回的数据
    configuration.value = res.data;  // 将返回的企业核心数据存储在 configuration 中
  })
}

// 添加文本缩进的 computed 属性
const formattedConfiguration = computed(() => {
  if (configuration.value && configuration.value) {
    // 如果 configuration.value 存在且不为空
    return configuration.value.split('\n').map(line => '        ' + line).join('\n');
    // 对企业核心数据的文本进行逐行缩进处理
  } else {
    return '';  // 如果 configuration.value 为空，则返回空字符串
  }
});

// 监听 route.query.enterpriseName 的变化，调用 handleCoreData 函数获取企业核心数据（立即执行）
watch(() => route.query.enterpriseName, handleCoreData, { immediate: true })

</script>

<template>
  <div class="content">
    <div class="content-text">
      {{ formattedConfiguration }}
    </div>
  </div>
</template>

<style scoped>
.content {
  height: 100%;
}

.content-text {
  font-size: 2vh;
  color: white;
  height: 42vh;
  margin: 0 auto;
  width: 90%;
  background-color: rgba(255, 255, 255, 0.1);
  overflow: auto;
  word-wrap: break-word;
  padding: 2vh;
  line-height: 2;
  white-space: pre-wrap;
}
</style>
