import { createApp } from 'vue'
import App from './App.vue'
import router from './router/index.js';
import  './style/global.css'
// 创建应用实例，不立即挂载
const app = createApp(App);

// 在app中应用路由
app.use(router);

app.mount('#app');