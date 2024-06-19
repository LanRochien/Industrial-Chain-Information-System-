import { createRouter, createWebHashHistory } from 'vue-router';

// 引入登录页面
import Login from '../components/login/index.vue'

// 本地静态路由
const constantRoutes = [

    {
        path:'/',
        component: Login
    },
    {
        path: '/login',
        component: Login
    }
];

const index=createRouter({
    history: createWebHashHistory(),
    routes: constantRoutes,
})

export default index;