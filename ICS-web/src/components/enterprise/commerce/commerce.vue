<script setup>
import {ref, watch} from "vue";
import axios from "axios";
import {useRoute} from "vue-router";

// 使用 useRoute 获取当前路由信息
const route = useRoute()

// 定义响应式变量 businessInformationTable，用于存储企业商务信息的表格数据
const businessInformationTable = ref({
  enterpriseId: '',
  legalRepresentative: '',
  businessRegistrationNumber: '',
  companyType: '',
  registrationStatus: '',
  establishmentDate: '',
  registeredCapital: '',
  englishName: '',
  registeredAddress: '',
  paidInCapital: '',
  organizationCode: '',
  businessScope: '',
});

// 定义非响应式变量 enterpriseName，用于存储当前企业名称
let enterpriseName = '';

// 处理获取企业商务信息的函数，根据传入的企业名称 data 发起请求
function handleCommerceData(data) {
  enterpriseName = data;  // 存储当前企业名称
  axios({
    method: 'get',
    url: '/api/enterprise/commerce',
    params: {
      enterprise: data  // 传入企业名称作为参数
    }
  }).then((res) => {
    businessInformationTable.value = res.data;  // 将返回的企业商务信息更新到 businessInformationTable 中
  })
}

// 监听 route.query.enterpriseName 的变化，调用 handleCommerceData 函数获取企业商务信息（立即执行）
watch(() => route.query.enterpriseName, handleCommerceData, { immediate: true })

</script>


<template>
  <div class="content">
    <div class="background">
      <div class="top-content" style="font-weight: bold">
        企业名称: {{ enterpriseName }}
      </div>
      <div class="mid-content">
        <div class="mid-information">
          <div class="mid-content-element">
            法定代表:
          </div>
          <div class="mid-content-element">
            {{ businessInformationTable.legalRepresentative }}
          </div>
        </div>
        <div class="mid-information">
          <div>
            注册号码:
          </div>
          <div>
            {{ businessInformationTable.businessRegistrationNumber }}
          </div>
        </div>
        <div class="mid-information">
          <div>
            企业类型:
          </div>
          <div>
            {{ businessInformationTable.companyType }}
          </div>
        </div>
        <div class="mid-information">
          <div>
            等级状态:
          </div>
          <div>
            {{ businessInformationTable.registrationStatus }}
          </div>
        </div>
        <div class="mid-information">
          <div>
            成立日期:
          </div>
          <div>
            {{ businessInformationTable.establishmentDate }}
          </div>
        </div>
        <div class="mid-information">
          <div>
            注册资本:
          </div>
          <div>
            {{ businessInformationTable.registeredCapital }}
          </div>
        </div>
        <div class="mid-information">
          <div>
            英文名称:
          </div>
          <div>
            {{ businessInformationTable.englishName }}
          </div>
        </div>
        <div class="mid-information">
          <div>
            注册地址:
          </div>
          <div>
            {{ businessInformationTable.registeredAddress }}
          </div>
        </div>
        <div class="mid-information">
          <div>
            实缴资本:
          </div>
          <div>
            {{ businessInformationTable.paidInCapital }}
          </div>
        </div>
        <div class="mid-information">
          <div>
            组织机构代码:
          </div>
          <div>
            {{ businessInformationTable.organizationCode }}
          </div>
        </div>
      </div>
      <div class="bottom-content">
        <div style="padding-top:  1vh">
          经营范围:
        </div>
        <div class="text">
          <div class="content-text">
            {{ businessInformationTable.businessScope }}
          </div>
        </div>
      </div>
    </div>

  </div>

</template>


<style scoped>
.content {
  color: white;
  height: 100%;
}

.background {
  padding: 2vh;
  background-color: rgba(255, 255, 255, 0.1);
  display: grid;
  grid-template-rows: 5vh 20vh 15vh;
  width: 90%;
  height: 42vh;
  margin: 0 auto;
  justify-content: flex-start;
}

.top-content {
  font-size: 2.5vh;
}

.mid-content {
  display: flex;
  flex-direction: row;
  flex-wrap: wrap;
  justify-content: flex-start;
}

.mid-information {
  width: 55vh;
  display: flex;
  flex-direction: row;
  flex-wrap: wrap;
  justify-content: flex-start;
  gap: 5vh;
}

.bottom-content {
  display: flex;
  justify-content: flex-start;
  gap: 2vh;
}

.text {
  border: 1px solid rgba(255, 255, 255, 0.8);
  padding: 1vh;
  border-radius: 5px;
  height: 99%;
  width: 150vh;
}
</style>