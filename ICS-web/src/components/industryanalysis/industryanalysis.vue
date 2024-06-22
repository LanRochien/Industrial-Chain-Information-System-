<script setup>
  import Header from '../header/header.vue'
  // import Chainselector from "../chainselector/chainselector.vue";
  function getIndustry(chain){
    console.log(chain)

  }
</script>

<template>

  <div class="analysis-container">

    <Header >
      产业链智能分析
    </Header>
    <div class="analysis-docker">
      <div class="chain-container">
        <div class="chain-top">
            <ChainSelector @chain-change="getIndustry">
            </ChainSelector>
        </div>
        <div class="chain-middle">

        </div>
        <div class="chain-bottom">

        </div>
      </div>
      <div class="chain-analysis"></div>
      <div class="chain-statistic"></div>
    </div>
  </div>
</template>

<style scoped>

.analysis-container{
  background-image: url("../../assets/industryanalysis/bg.jpg");
  background-repeat: no-repeat;
  background-size: cover;
  width: 100%;
  height: 100vh;
}

.analysis-docker{
  width: 100%;
  height: inherit;
  display: grid;
  grid-template-columns: 1fr 2fr 1fr;
}
.chain-container{
  display: grid;
  height: inherit;
  grid-template-rows: 1fr 1fr 1fr;
}

</style>