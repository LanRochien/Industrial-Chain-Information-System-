<script setup>
import {ref, computed, watch} from 'vue';
import axios from "axios";
import {useRoute} from "vue-router";

const route = useRoute()
let configuration = ref();

function handleCoreData(data) {
  axios({
    method: 'get',
    url: '/api/enterprise/core',
    params: {
      enterpriseName: data
    }
  }).then((res) => {
    console.log(res);
    configuration.value = res.data
  })
}

watch(() => route.query.enterpriseName, handleCoreData, {immediate: true})

// 添加文本缩进
const formattedConfiguration = computed(() => {
  if (configuration.value && configuration.value) {
    return configuration.value.split('\n').map(line => '        ' + line).join('\n');
  } else {
    return '';
  }
});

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
