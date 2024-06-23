import { createApp } from 'vue'
import App from './App.vue'
import router from './router/index.js';
import  './style/global.css'
import axios from "axios"
import VC from 'vue-cookies'
import Header from './components/header/header.vue'
import ChainSelector from "./components/chainselector/chainselector.vue";
import echarts from './echarts/echarts.js'

// 创建应用实例，不立即挂载
const app = createApp(App);
app.provide("$echarts", echarts);

app.config.globalProperties.$axios = axios
//全局注册自定义组件
app.component('Header',Header)
app.component('ChainSelector',ChainSelector)
// 在app中应用路由
app.use(router);
app.use(VC)
app.mount('#app');