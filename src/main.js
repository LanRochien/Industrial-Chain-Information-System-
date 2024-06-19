import { createApp } from 'vue'
import './style.css'
import App from './App.vue'
import router from './router/index.js';
// 创建应用实例，不立即挂载
const app = createApp(App);

// 在app中应用路由
app.use(router);

app.mount('#app');