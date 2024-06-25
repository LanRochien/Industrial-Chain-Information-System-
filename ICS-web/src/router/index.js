import {createRouter, createWebHashHistory} from 'vue-router';

// 引入登录页面
import Login from '../components/login/login.vue'
import Index from '../components/index/index.vue'
import Management from '../components/management/management.vue'
import User from '../components/management/usermanagement/usermanagement.vue'
import IndustryMap from '../components/industrymap/industrymap.vue'
import Industryanalysis from "../components/industryanalysis/industryanalysis.vue";
import EnterpriseBase from "../components/enterprise/enterprisebase.vue";
import EnterpriseInfo from "../components/enterprise/interpriseinfo.vue"

// 异步 子级路由
const Company = () => import('../components/management/enterprisemanagement/enterprisemanagement.vue')
const Admin = () => import('../components/management/adminmanagement/adminmanagement.vue')
const Commerce = () => import('../components/enterprise/commerce/commerce.vue')
const Core = () => import('../components/enterprise/core/core.vue')
const Property = () => import('../components/enterprise/property/property.vue')
const Warp = () => import('../components/enterprise/warp/warp.vue')


const constantRoutes = [
    {
        path: '/',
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
        path: '/industry_analysis',
        component: Industryanalysis
    },
    {
        path: '/management',
        component: Management,
        redirect: '/management/user',
        children: [
            {
                path: 'user',
                name: 'UserManagement',
                component: User,
            },
            {
                path: 'company',
                name: 'CompanyManagement',
                component: Company
            },
            {
                path: 'admin',
                name: 'AdminManagement',
                component: Admin
            },
        ]
    },
    {
        path: '/enterprise_base',
        component: EnterpriseBase
    },
    {
        path: '/enterprise_detail',
        component: EnterpriseInfo,
        redirect: '/enterprise_detail/commerce',
        children: [
            {
                path: 'commerce',
                name: 'Commerce',
                component: Commerce,
            },
            {
                path: 'core',
                name: 'Core',
                component: Core
            },
            {
                path: 'property',
                name: 'Property',
                component: Property
            },
            {
                path: 'warp',
                name: 'Warp',
                component: Warp
            },
        ]
    },
];

const index = createRouter({
    history: createWebHashHistory(),
    routes: constantRoutes,
})

export default index;