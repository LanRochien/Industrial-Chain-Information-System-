<script setup>
import {watch, ref} from "vue";
import axios from "axios";
import {useRoute} from "vue-router";

const route = useRoute()
const propertyTableData = ref([
  {
    enterpriseId: '',
    patentName: '',
    patentType: '',
    patentStatus: '',
    inventor: '',
    configuration: ''
  },
]);

function handlePropertyData(data) {
  let tempTableData = []
  axios({
    method: 'get',
    url: '/api/enterprise/property',
    params: {
      enterpriseName: data
    }
  }).then((res) => {
    console.log(res.data)
    for (let item of res.data) {
      tempTableData.push(item);
    }
    propertyTableData.value = tempTableData;
  })
}

function getIndex(index) {
  return index + 1
}

// 设置斑马线
const tableRowClassName = ({row, rowIndex}) => {
  if (rowIndex % 2 == 0) {
    return "";
  } else {
    return "warning-row";
  }
};

watch(() => route.query.enterpriseName, handlePropertyData, {immediate: true})


</script>

<template>
  <div class="container">
    <div class="table-background">
      <el-table size="small" :data="propertyTableData"
                :row-class-name="tableRowClassName"
                style="font-size: 2vh; height: 100%;width:95%; padding-top: 1vh; margin: 0 auto">
        <el-table-column width="120vh" type="index" :index="getIndex" label="序号"/>
        <el-table-column width="300vh" prop="patentName" label="专利名称"/>
        <el-table-column width="200vh" prop="patentType" label="专利类型"/>
        <el-table-column width="200vh" prop="patentStatus" label="专利状态"/>
        <el-table-column width="240vh" prop="inventor" label="发明人"/>
        <el-table-column width="400vh" prop="configuration" label="申请号"/>
      </el-table>
    </div>
  </div>
</template>

<style scoped>
.container {
  height: 100%;
}

.table-background {
  background-color: rgba(255, 255, 255, 0.1);
  margin: 0 auto;
  height: 100%;
  width: 90%;
}

.el-table {
  --el-table-border-color: transparent;
  --el-table-border: none;
  --el-table-text-color: rgba(255, 255, 255, 1);
  --el-table-header-text-color: rgba(255, 255, 255, 1);
  --el-table-row-hover-bg-color: rgba(255, 255, 255, 0.1);
  --el-table-header-bg-color: rgba(19, 56, 100, 0.5);
  --el-table-bg-color: transparent;
  --el-table-tr-bg-color: rgba(0, 0, 0, 0);
}


/* // 表格斑马自定义颜色 */
:deep(.el-table__row.warning-row) {
  background: rgba(19, 56, 100, 0.5);
}
</style>