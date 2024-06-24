import { createRouter, createWebHashHistory } from 'vue-router';

// 引入登录页面
import Login from '../components/login/login.vue'
import Index from '../components/index/index.vue'
import Management from '../components/management/management.vue'
import IndustryMap from '../components/industrymap/industrymap.vue'
import Industryanalysis from "../components/industryanalysis/industryanalysis.vue";
import EnterpriseBase from "../components/enterprise/enterprisebase.vue";
import EnterpriseInfo from "../components/enterprise/interpriseinfo.vue"

const constantRoutes = [
    {
        path:'/',
        component: Login
    },
    {
        path: '/index',
        component: Index
        },
    {
        path: '/login',
        component: Login
    },
    {
        path: '/industry_map',
        component: IndustryMap
    },
    {
        path:'/industry_analysis',
        component: Industryanalysis
    },
    {
        path:'/management',
        component: Management
    },
    {
        path:'/enterprise_base',
        component: EnterpriseBase
    },
    {
        path:'/enterprise_detail',
        component: EnterpriseInfo
    },
];

const index=createRouter({
    history: createWebHashHistory(),
    routes: constantRoutes,
})

export default index;