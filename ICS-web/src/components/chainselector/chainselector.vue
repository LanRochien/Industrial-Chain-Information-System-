<script setup>
  import {ref} from 'vue'
  import {onMounted} from "vue";

  const res_chain=ref()
  res_chain.value="医疗产业"
  const chain =[
    {
      value:'大数据产业',
      label:'大数据产业'
    },
    {
      value:'电子信息产业',
      label:'电子信息产业'
    }
  ]
  function resChange(){
    console.log(res_chain)
  }
  onMounted(()=>{
    console.log(res_chain)
  })

</script>

<template>
  <div class="chain-selector">
    <el-select class="selector"
              v-model="res_chain"
              placehoder="Default"
              size="large"
              style="width:240px"
              @change="$emit('chain-change',res_chain)">
      <el-option v-for="data in chain"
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
  top: 8vh;
  left: 40vh;
  height: fit-content;
}
</style>