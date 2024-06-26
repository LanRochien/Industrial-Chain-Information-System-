<script setup>
import {ref} from 'vue'

// 模拟数据
const enterprise = ref(
    {
      id: '1',
      enterprise: '江苏恒瑞医药有限公司',
      phone: '16190876576',
      email: '16190876576@qq.com',
      site: 'https://element-plus.org/zh-CN/component/table.html',
      district: '中国石油大学',
      person: '林某年',
      patent: '105',
      output: '4532',
      performance: '1215',
      marketvalue: '6528',
      status: '是',
      tag: ['创药', 'A股(正常上市)', '高新技术产业', '企业技术中心', '技术创新示范企业', '火炬计划'],
      project: '嫦娥六号带回的月背样品有多宝贵？\n' +
          '虽然人类已经在月球上进行过10次采样，但前9次采样主要集中在月球正面的低纬度地区，样品的地质年龄约为30亿年，而嫦娥五号的采样揭开了月球正面高纬度地区的神秘面纱，也取到了迄今为止最年轻的、地质年龄约为20亿年的月球样品，其中还发现了月球第六种新矿物“嫦娥石”，但月球的形成和演化依然有许多未解之谜，答案可能就藏在月背。于是，嫦娥六号选取了月球上最大、最深、最古老的撞击坑南极-艾特肯盆地进行采样，科学家推测，曾有一颗小行星或彗星高速撞击过这一区域，将月球内部的部分地幔物质掀到了月面，嫦娥六号的样品地质年龄预期将达到40亿年。\n' +
          '谁能和月球样品近距离接触？\n' +
          '这么珍贵的月球样品到达地球后怎么分？不管派出嫦娥多少号，探月与航天工程中心制定的《月球样品管理办法》都使月球样品的保存、管理和使用有章可循。\n' +
          '我们来看看嫦娥五号的经历吧。\n' +
          '嫦娥五号返回器归来后，国家航天局将月球样品移交给位于中国科学院国家天文台的月球样品实验室。一部分月球样品被永久储存，另一部分则被用来进行科学研究和科普教育展出。\n' +
          '科学家们经过申请和审核，在签署《月球样品借用协议》后，就可以领取相应的月球样品。截至目前，国家航天局已向国内131个研究团队发放7批次共85.48克科研样品。\n' +
          '都有谁能申领一小块月球？月球样品的芳踪一点都不神秘，月球样本信息数据库就能满足大家的求知欲。数据库中有176条样品信息，目前有92个样品处于可申请状态，83个样品已被借用。其中最重的一个样品为43500毫克，也就是43.5克，最轻的仅0.5毫克，比一根头发还要轻。没办法，即使是一微克的月壤都很珍贵，科学家们也为了减小损耗绞尽脑汁。就用这85.48克月壤，科学家们产出105篇科技论文。\n' +
          '如果你没有论文想发，欢迎移步中国国家博物馆，这里珍藏着嫦娥五号月球样品的第一份公益样品，换句话说，其实每个人都能与月壤零门槛、近距离接触。\n' +
          '月壤能用来做什么？\n' +
          '费这么大力气跑到月球上挖土，月球的土和地球的土究竟有什么不一样？\n' +
          '原来，月球没有磁场和大气层的屏蔽，月壤长期直接暴露在太阳风和其他宇宙辐射当中，研究月壤可以为揭示地球附近的空间环境或者太阳活动的长期变化提供帮助。可以说，月壤是人类认识太阳系的一块敲门砖。\n' +
          '月球上资源众多，其中最重要的是可控核聚变需要用到的氦-3，这种在地球上很稀缺的同位素，在月壤中却很丰富。在月球上就地取材利用月壤的方法，被科学家们称为“原位利用”。除了提取氦-3，月壤还能用来生产各种金属，以及我们赖以生存的氧气。中国科学家还找到了用月壤盖房子的方式，用真空微波炉将月壤加热到一千摄氏度以上，致密的“月球砖”就出炉啦，再用上3D打印，我们就能快速地在月球拥有一座大房子。在未来，建造大型月球科研站甚至移民月球都不是梦。\n' +
          '说了这么多，现在最让中国网友关注的还是月壤能不能种菜。事实上，科学家们还真的研究过，结论是，月壤不含有机质，直接用于栽种会使植物营养不良。不过，如果找到方法改造月壤，它也能和地球土壤一样孕育生命。中国科学家就用改良后的模拟月壤种出了生菜。那么，问题来了，用如此珍贵的月壤种出的菜，定价多少钱一斤合适？',
    }
)



</script>


<template>
  <div class="background">
    <Header :visible=true>
      企业详情页面
    </Header>
    <div class="content">
      <div class="top-content">
        <div class="enterprise-image">
          <h3 style="color: white">此处为图像</h3>
        </div>
        <div class="enterprise-information">
          <div class="enterprise-title">
            <div class="title">
              {{ enterprise.enterprise }}
            </div>
          </div>
          <div class="enterprise-information-tag">
            <div v-for="(tag, index) in enterprise.tag" :key="index">
              <el-tag size="large" style="width: 16vh">{{ tag }}</el-tag>
            </div>
          </div>
        </div>
        <div class="enterprise-score">
          <h3 style="color: white">此处为得分</h3>
        </div>
      </div>

      <div class="mid-content">
        <div class="mid-information">电话：{{ enterprise.phone }}</div>
        <div class="mid-information">联系人：{{ enterprise.person }}</div>
        <div class="mid-information-performance">企业业绩：{{ enterprise.performance }}</div>
        <div class="mid-information">邮箱：{{ enterprise.email }}</div>
        <div class="mid-information">上市状态：{{ enterprise.status === '是' ? '上市' : '未上市' }}</div>
        <div class="mid-information-output">企业产值：{{ enterprise.output }}</div>
        <div class="mid-information">网址：{{ enterprise.site }}</div>
        <div class="mid-information">企业专利数：{{ enterprise.patent }}</div>
        <div class="mid-information-marketvalue">企业市值：{{ enterprise.marketvalue }}</div>
        <div class="mid-information">地址：{{ enterprise.district }}</div>
      </div>

      <div class="down-content">
        <el-menu
            router
            class="el-menu-demo"
            mode="horizontal"
            background-color="#1779bf"
            text-color="#fff"
            active-text-color="#ffd04b"
        >
          <el-menu-item style="width: 40vh;font-size: 2.5vh" index="/enterprise_detail/commerce">工商信息</el-menu-item>
          <el-menu-item style="width: 40vh;font-size: 2.5vh" index="/enterprise_detail/core">核心配置</el-menu-item>
          <el-menu-item style="width: 40vh;font-size: 2.5vh" index="/enterprise_detail/property">知识产权</el-menu-item>
          <el-menu-item style="width: 40vh;font-size: 2.5vh" index="/enterprise_detail/warp">包装项目</el-menu-item>
        </el-menu>
        <div>
          <router-view></router-view>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.background {
  background-image: url('../../assets/enterprisebase/bg.jpg');
  background-size: cover;
  background-repeat: no-repeat;
  background-position: center;
  width: 100%;
  height: 100vh;
  align-items: center;
  justify-content: center;
}

.content {
  display: grid;
  grid-template-rows: 18vh 20vh 50vh;
}

.title {
  color: white;
  margin-top: 1.5vh;
  margin-left: 1.5vh;
  font-size: 3vh;
  display: inline-block; /* 设置为内联块级元素 */
  border: 1px solid rgba(255, 255, 255, 0.8);
  padding: 10px;
  white-space: nowrap; /* 防止文字换行 */
}

.top-content {
  margin-top: -5vh;
  display: grid;
  grid-template-columns: 17% 50% 33%;
}

.enterprise-image {
  border: 1px solid rgba(255, 255, 255, 0.8);
}

.enterprise-information {
  display: grid;
  grid-template-rows: 10vh 13vh;
}

.enterprise-score {
  border: 1px solid rgba(255, 255, 255, 0.8);
}

/*标签*/
.enterprise-information-tag {
  overflow: auto;
  height: 12vh;
  width: 55vh;
  display: flex;
  flex-wrap: wrap;
  justify-content: flex-start;
}

/* 自定义滚动条的样式 */
.enterprise-information-tag::-webkit-scrollbar {
  width: 0.8vh;
}

.enterprise-information-tag::-webkit-scrollbar-thumb {
  background: #888;
  border-radius: 5px;
}

.enterprise-information-tag::-webkit-scrollbar-thumb:hover {
  background: rgba(255, 255, 255, 0.6);
}

.el-tag {
  margin: 5px;
}

.mid-content {
  color: white;
  margin-left: 10%;
  display: grid;
  width: 80%;
  justify-content: space-evenly;
  grid-template-columns: 60vh 20vh 20vh;
}

.mid-information {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.down-content {
  display: grid;
  grid-template-rows: 14% 85%;
}

.el-menu-demo {
  border-radius: 5px 5px 0px 0px;
  width: 90%;
  margin: 0 auto;
  justify-content: center;
}


</style>