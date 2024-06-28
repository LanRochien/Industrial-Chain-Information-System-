// 从Vue库中导入createApp函数，用于创建Vue应用实例
import { createApp } from 'vue'

// 导入根组件App
import App from './App.vue'

// 导入路由配置
import router from './router/index.js'

// 导入全局样式表
import './style/global.css'

// 导入axios，用于进行HTTP请求
import axios from "axios"

// 导入vue-cookies，用于处理cookies
import VC from 'vue-cookies'

// 导入自定义组件
import header from './components/header/header.vue'
import chainselector from "./components/selector/chainselector.vue"
import partselector from "./components/selector/partselector.vue"

// 导入echarts，用于数据可视化
import echarts from './echarts/echarts.js'

// 创建Vue应用实例，不立即挂载
const app = createApp(App)

// 通过provide全局注入echarts实例，使其在所有组件中可用
app.provide("$echarts", echarts)

// 将axios挂载到全局属性上，使其在所有组件中通过this.$axios访问
app.config.globalProperties.$axios = axios

// 全局注册自定义组件，使其可以在模板中直接使用
app.component('Header', header)
app.component('ChainSelector', chainselector)
app.component('PartSelector', partselector)

// 在Vue应用实例中使用路由配置
app.use(router)

// 在Vue应用实例中使用vue-cookies
app.use(VC)

// 挂载Vue应用实例到指定的DOM元素上
app.mount('#app')
