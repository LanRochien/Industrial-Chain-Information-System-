import { createApp } from 'vue'
import App from './App.vue'
import router from './router/index.js';
import  './style/global.css'
import axios from "axios"
import VC from 'vue-cookies'
// 创建应用实例，不立即挂载
const app = createApp(App);
app.config.globalProperties.$axios = axios
// 在app中应用路由
app.use(router);
app.use(VC)
app.mount('#app');