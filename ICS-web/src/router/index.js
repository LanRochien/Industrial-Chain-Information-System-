import { createRouter, createWebHashHistory } from 'vue-router';

// 引入登录页面
import Login from '../components/login/login.vue'
import IndustryMap from '../components/industrymap/industrymap.vue'

// 本地静态路由
const constantRoutes = [

    {
        path:'/',
        component: Login
    },
    {
        path: '/login',
        component: Login
    },
    {
        path: '/industry_map',
        component: IndustryMap
    }
];

const index=createRouter({
    history: createWebHashHistory(),
    routes: constantRoutes,
})

export default index;