// 从vue-router库中导入createRouter和createWebHashHistory函数，用于创建路由实例
import { createRouter, createWebHashHistory } from 'vue-router';

// 引入组件，用于定义路由路径对应的组件
import Login from '../components/login/login.vue'
import Index from '../components/index/index.vue'
import Management from '../components/management/management.vue'
import User from '../components/management/usermanagement/usermanagement.vue'
import IndustryMap from '../components/industrymap/industrymap.vue'
import Industryanalysis from "../components/industryanalysis/industryanalysis.vue"
import EnterpriseBase from "../components/enterprise/enterprisebase.vue"
import EnterpriseInfo from "../components/enterprise/interpriseinfo.vue"

// 使用异步加载方式引入子级路由组件，提高首屏加载速度
const Company = () => import('../components/management/enterprisemanagement/enterprisemanagement.vue')
const Admin = () => import('../components/management/adminmanagement/adminmanagement.vue')
const Commerce = () => import('../components/enterprise/commerce/commerce.vue')
const Core = () => import('../components/enterprise/core/core.vue')
const Property = () => import('../components/enterprise/property/property.vue')
const Warp = () => import('../components/enterprise/warp/warp.vue')

// 定义路由配置
const constantRoutes = [
    {
        path: '/', // 根路径，重定向到登录页面
        component: Login
    },
    {
        path: '/index', // 首页路径
        component: Index
    },
    {
        path: '/login', // 登录路径
        component: Login
    },
    {
        path: '/industry_map', // 行业地图页面路径
        component: IndustryMap
    },
    {
        path: '/industry_analysis', // 行业分析页面路径
        component: Industryanalysis
    },
    {
        path: '/management', // 管理页面路径
        component: Management,
        redirect: '/management/user', // 重定向到用户管理页面
        children: [
            {
                path: 'user', // 用户管理页面路径
                name: 'UserManagement',
                component: User,
            },
            {
                path: 'company', // 企业管理页面路径
                name: 'CompanyManagement',
                component: Company
            },
            {
                path: 'admin', // 管理员管理页面路径
                name: 'AdminManagement',
                component: Admin
            },
        ]
    },
    {
        path: '/enterprise_base', // 企业基本信息页面路径
        component: EnterpriseBase
    },
    {
        path: '/enterprise_detail', // 企业详细信息页面路径
        component: EnterpriseInfo,
        redirect: '/enterprise_detail/commerce', // 重定向到商业信息页面
        children: [
            {
                path: 'commerce', // 商业信息页面路径
                name: 'Commerce',
                component: Commerce,
            },
            {
                path: 'core', // 核心信息页面路径
                name: 'Core',
                component: Core
            },
            {
                path: 'property', // 资产信息页面路径
                name: 'Property',
                component: Property
            },
            {
                path: 'warp', // 损耗信息页面路径
                name: 'Warp',
                component: Warp
            },
        ]
    },
];

// 创建路由实例，并配置路由模式和路由规则
const index = createRouter({
    history: createWebHashHistory(), // 使用hash模式的历史记录
    routes: constantRoutes, // 使用定义好的路由规则
})

// 导出路由实例，以便在Vue应用中使用
export default index;
