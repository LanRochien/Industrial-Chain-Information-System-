<script setup>
import {ref} from 'vue'
import {onMounted} from "vue";
import {onUnmounted} from "vue";

// 使用 Vue Router
const router = useRouter()

// 定义 flag 变量来控制用户身份信息（用户还是管理员）
const flag = ref(localStorage.getItem('flag'))

// 定义 props，用于接收 visible 属性
const props = defineProps({
  visible: Boolean
})

// 从 localStorage 中获取用户名和过期时间
const username = localStorage.getItem('username')
const expiration = localStorage.getItem('expiration')

// 格式化日期时间，返回年月日时分秒格式的字符串
function formatDateTimeForHMSS() {
  let date = new Date()
  let y = 1900 + date.getYear()
  let m = "0" + (date.getMonth() + 1)
  let d = "0" + date.getDate()
  let h = "0" + date.getHours()
  let mm = "0" + date.getMinutes()
  let s = date.getSeconds()
  if (s.toString().length < 2) {
    s = "0" + s
  }
  return y + "年" + m.substring(m.length - 2, m.length) + "月" + d.substring(d.length - 2, d.length) + "日 " + h.substring(h.length - 2, h.length) + ":" + mm.substring(mm.length - 2, mm.length) + ":" + s
}

// 定义响应式变量 currentTimes，用来存储当前格式化后的时间字符串
const currentTimes = ref()
let timer

// 组件挂载时启动定时器，每秒更新一次当前时间
onMounted(() => {
  timer = setInterval(() => {
    currentTimes.value = formatDateTimeForHMSS()
  }, 1000)
})

// 组件卸载时清除定时器
onUnmounted(() => {
  if (timer) {
    clearInterval(timer)
  }
})

</script>
<template>
  <div class="header">


    <div class="header-title">
        <div class="time-block">
            {{currentTimes}}
        </div>
      <slot/>
        <div class="user-info" v-if="flag=='true'">
            您好， {{username}} ! 使用时间至 {{expiration}}
        </div>
        <div class="user-info" v-else >
            您好，管理员 {{username}} !
        </div>
    </div>

    <div class="back-block" v-if="props.visible">
      <a href="#/index" class="back-region">
        <svg t="1718964974945"  viewBox="0 0 1024 1024" version="1.1" xmlns="http://www.w3.org/2000/svg" p-id="11735" width="30" height="30"><path d="M356.256 234.176a32.192 32.192 0 0 0-33.44-30.944 31.168 31.168 0 0 0-17.888 7.04 432.672 432.672 0 0 0-221.44 377.6c0 238.656 194.112 432.832 432.768 432.832 238.656 0 432.832-194.176 432.832-432.832 0-158.848-86.784-304.64-226.496-380.544l-0.32 0.608a31.232 31.232 0 0 0-16.928-4.704 32.224 32.224 0 0 0-10.048 62.4 368.736 368.736 0 0 1 189.792 322.24c0 203.36-165.44 368.832-368.832 368.832-203.36 0-368.8-165.472-368.8-368.832 0-135.36 73.952-259.616 193.024-324.32l-0.32-0.672a31.904 31.904 0 0 0 16.096-28.704" fill="#ffffff" p-id="11736"></path><path d="M517.536 406.08c17.28-0.64 30.688-15.008 30.72-32.224v-0.192c0-0.32 0.192-0.64 0.192-1.056 0-0.256-0.16-0.48-0.16-0.736v-320h-0.032c0-0.448 0.224-0.832 0.192-1.28a32.064 32.064 0 1 0-64.128 1.28h-0.032v0.224c0 0.352-0.192 0.64-0.192 1.024 0 0.256 0.16 0.416 0.192 0.672v320.064c0 0.448-0.192 0.832-0.192 1.28 0.704 17.76 15.68 31.616 33.44 30.944" fill="#ffffff" p-id="11737"></path></svg>
        <div class="back-content">
          首页
        </div>
      </a>
    </div>
  </div>
</template>
<style scoped>
.header{
  background-image: url("../../assets/header/headerbg.png");
  background-repeat: no-repeat;
  background-size: cover;
  background-position: center;
  width: 100%;
  height: 12vh;
  overflow: hidden;
  position: relative;

}
.time-block{
  color: white;
  width: fit-content;
    left: 0;
    top: 0;
    font-size: 16px;
    font-weight: normal;
  margin-left: 4vh;
  margin-top: 1vh;
    position: absolute;
}
.user-info{
    color: white;
    right: 0;
    top: 0;
    margin-right: 4vh;
    margin-top: 1vh;
    width: fit-content;
    height: fit-content;
    font-size: 16px;
    font-weight: normal;
    position: absolute;
}
.header-title{
  color: white;
  font-weight: bold;
  font-size: 3vh;
  width: fit-content;
  margin:4vh auto;

}


.back-block{
  width: fit-content;
  position: absolute;
  bottom: 0;
  right: 4vh;

}
.back-region{
  display: flex;
  flex-direction: column;
  justify-content: center;
  font-size: 2vh;
}
.back-content{
  color: white;
  margin: 1vh auto;
}

</style>