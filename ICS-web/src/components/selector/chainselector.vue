<script setup>
  import {onMounted} from "vue";
  import  {chainName} from "./index.js";




  const chains =[    
    {
      value:'生物医疗产业链',
      label:'生物医疗产业链'
    },
    {
      value:'半导体产业链',
      label:'半导体产业链'
    },
    {
      value:'太阳能光伏发电产业链',
      label:'太阳能光伏发电产业链'
    }
  ]



</script>

<template>
  <div class="chain-selector">
    <el-select class="selector"
              v-model="chainName"
              placehoder="Default"
              size="large"
              style="width:200px"
              >
      <el-option v-for="data in chains"
                  :key="data.value"
                  :label="data.label"
                  :value="data.value">

      </el-option>
    </el-select>
  </div>
</template>

<style scoped>
.chain-selector{
  position: absolute;
  bottom: 0;
  left: 20%;
  height: fit-content;
  --el-fill-color-blank: rgba(57, 124, 196,0.8);
  --el-text-color-regular:#fff
}
</style>