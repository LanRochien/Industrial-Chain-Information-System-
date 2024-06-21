<script setup>
  import Header from '../header/header.vue'
</script>

<template>

  <div class="analysis-container">
<!--    <div class="header">-->
<!--      <div class="header-title">-->
<!--        智能产业链分析-->
<!--      </div>-->
<!--      <div class="back-block">-->
<!--        <a href="" class="back-region">-->
<!--          <div class="back-content">-->
<!--            返回首页-->
<!--          </div>-->
<!--        </a>-->
<!--      </div>-->
<!--    </div>-->
    <Header >
      产业链智能分析
    </Header>
    <div class="analysis-docker">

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

}
</style>