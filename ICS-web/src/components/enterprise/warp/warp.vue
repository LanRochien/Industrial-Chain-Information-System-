<script setup>
import {ref, computed,onMounted} from 'vue';
import axios from "axios";

// // 模拟数据
// const enterprise = ref(
//     {
//       id: '',
//       enterprise: '',
//       phone: '',
//       email: '',
//       site: '',
//       district: '',
//       person: '',
//       patent: '',
//       output: '',
//       performance: '',
//       marketvalue: '',
//       status: '',
//       tag: [],
//       project: ''
//     }
// )

let project = ref();

function handleWarpData() {
  // data应该为企业名字

  let data = '111';
  axios({
    method: 'get',
    url: '/api/enterprise/warp',
    data: data
  }).then((res) => {
    console.log(res);
    project.value = res.data;
  })
}

// 添加文本缩进
const formattedConfiguration = computed(() => {
  if (project.value && project.value) {
    return project.value.split('\n').map(line => '        ' + line).join('\n');
  } else {
    return '';
  }
});

onMounted(() => {
  handleWarpData()
})

</script>

<template>
  <div class="content">
    <div class="content-text">
      {{ formattedConfiguration}}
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
