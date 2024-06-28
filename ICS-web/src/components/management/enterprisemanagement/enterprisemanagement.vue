<script setup>
import {ref, nextTick, onMounted, reactive, watch} from "vue";
import {ElInput, ElMessage} from 'element-plus'
import axios from "../../../api/api.js";

const isLoading = ref(true);  // 是否正在加载数据的状态
const ruleFormRef = ref();  // 表单的引用
const tableData = ref([]);  // 企业管理列表的数据
const currentTableData = ref([]);  // 当前显示的列表数据
const currentPage = ref(1);  // 当前页码，默认为第一页
const pageSize = 10;  // 每页显示的数据条数
const totalItems = ref(1);  // 数据总条数
const tables = ref([]);  // 存放分页显示的数据

// 页码变化时的处理函数
function handleCurrentChange(page) {
  currentPage.value = page;  // 更新当前页码
  tables.value = [];
  for (let i = 0; i < pageSize; i++) {
    if (tableData.value[i]) {
      tables.value.push(tableData.value[i]);
    }
  }
  currentTableData.value = tables.value;

  // 更新总页数
  const totalPages = Math.ceil(totalItems.value / pageSize);
  if (currentPage.value > totalPages) {
    currentPage.value = totalPages;  // 如果当前页码大于总页数，则调整到最后一页
  }
}

// 获取企业数据的函数，根据传入的页码发起请求
function handleEnterpriseData(page) {
  isLoading.value = true;  // 设置加载状态为 true
  let tempTableData = [];
  axios({
    method: 'get',
    url: '/api/manage/getEnterprise',
    params: {
      start: page - 1,  // 计算起始索引
      limit: pageSize  // 每页条数
    }
  }).then((res) => {
    totalItems.value = res.data.total;  // 更新总条数
    for (let item of res.data.enterprises) {
      tempTableData.push(item);
    }
    tableData.value = tempTableData;  // 更新表格数据
    handleCurrentChange(page);  // 处理当前页码变化
    isLoading.value = false;  // 加载完成，设置加载状态为 false
  })
}

// 发送添加企业请求的函数
function handlePostAdd(data) {
  axios({
    method: 'post',
    url: "/api/manage/addEnterprise",
    data: data
  }).then((res) => {
    if (res.data && res.data.code === "200") {
      // 添加成功后更新表格数据
      tableData.value.push({ ...data });  // 将新增的企业数据添加到表格数据中
      handleCurrentChange(currentPage.value);  // 处理当前页码变化
      ElMessage({
        message: '添加成功.',
        type: 'success',
      });
    } else if (res.data && res.data.code === '-1') {
      ElMessage.error('添加失败，企业已存在');
    }
  })
}

// 发送删除企业请求的函数
function handlePostDelete(data) {
  axios({
    method: 'delete',
    url: "/api/manage/delEnterprise",
    params: {
      enterprise: data.enterprise,
    }
  }).then((res) => {
    if (res.data && res.data.msg === "删除成功") {
      // 删除成功后更新表格数据
      const deleteIndex = tableData.value.findIndex(item => item.enterpriseId === data.enterpriseId);
      if (deleteIndex !== -1) {
        tableData.value.splice(deleteIndex, 1);  // 从表格数据中删除对应的企业数据
        handleCurrentChange(currentPage.value);  // 处理当前页码变化
        ElMessage({
          message: '删除成功.',
          type: 'success',
        });
      }
    } else {
      ElMessage.error('删除失败');
    }
  })
}

// 页面加载时初始化数据
onMounted(() => {
  handleEnterpriseData(1);  // 加载第一页的企业数据
})

// 添加弹窗相关逻辑
const formLabelWidth = '140px';  // 表单标签宽度
let dialogFormVisible = ref(false);  // 控制添加/编辑弹窗显示与隐藏
let dialogTape = ref('error');  // 弹窗类型（新增/编辑）
let tableForm = ref({
  id: '',
  enterprise: '',
  phone: '',
  email: '',
  site: '',
  district: '',
  status: '',
  tag: [],
  person: '',
  patent: '',
  output: '',
  performance: '',
  marketvalue: '',
  industryName: ''
});

// 添加操作
const handleAdd = () => {
  dialogTape.value = 'add';
  dialogFormVisible.value = true;
  tableForm.value = {};  // 清空表单数据
  dynamicTags.value = [];  // 清空标签数据
}

// 确认添加/编辑操作
const dialogConfirm = () => {
  if (!ruleFormRef.value) return;

  ruleFormRef.value.validate((valid) => {
    if (valid) {
      dialogFormVisible.value = false;
      // 判断是新增还是编辑
      if (dialogTape.value === 'add') {
        handlePostAdd(tableForm.value);  // 执行添加操作
      } else {
        let updateIndex = tableData.value.findIndex(item => item.id === tableForm.value.id);
        if (updateIndex !== -1) {
          tableData.value[updateIndex] = tableForm.value;  // 更新对应索引的企业数据
          handleCurrentChange(currentPage.value);  // 处理当前页码变化
        }
      }
    } else {
      console.log('表单验证失败');
    }
  })
}

// 删除操作
const handleDelete = (index, row) => {
  const deleteIndex = tableData.value.findIndex(item => item.enterpriseId === row.enterpriseId);
  if (deleteIndex !== -1) {
    tableData.value.splice(deleteIndex, 1);  // 从表格数据中删除对应的企业数据
    handlePostDelete(row);  // 执行删除请求
    handleCurrentChange(currentPage.value);  // 处理当前页码变化
  }
};

// 表单数据的验证规则
const rules = reactive({
  enterprise: [{ validator: validateEnterprise, trigger: 'blur' }],
  phone: [{ validator: validatePhone, trigger: 'blur' }],
  email: [{ validator: validateEmail, trigger: 'blur' }],
  site: [{ validator: validateSite, trigger: 'blur' }],
  district: [{ validator: validateDistrict, trigger: 'blur' }],
  tag: [{ validator: validateTag, trigger: 'blur' }],
  person: [{ validator: validatePerson, trigger: 'blur' }],
  patent: [{ validator: validatePatent, trigger: 'blur' }],
  output: [{ validator: validateOutput, trigger: 'blur' }],
  industryName: [{ validator: validateIndustryName, trigger: 'blur' }],
  performance: [{ validator: validatePerformance, trigger: 'blur' }],
  marketvalue: [{ validator: validateMarketValue, trigger: 'blur' }],
  status: [{ validator: validateStatus, trigger: 'blur' }],
});

// 标签相关操作
const inputValue = ref('');
const dynamicTags = ref([]);
const inputVisible = ref(false);
const InputRef = ref(null);

const handleClose = (tag) => {
  const index = dynamicTags.value.indexOf(tag);
  if (index >= 0) {
    dynamicTags.value.splice(index, 1);  // 移除指定标签
    tableForm.value.tag = [...dynamicTags.value];  // 更新表单中的标签数据
  }
}

const showInput = () => {
  inputVisible.value = true;  // 显示输入框
  nextTick(() => {
    if (InputRef.value) {
      InputRef.value.input.focus();  // 获取焦点
    }
  })
}

const handleInputConfirm = () => {
  if (inputValue.value) {
    dynamicTags.value.push(inputValue.value);  // 添加标签
    tableForm.value.tag = [...dynamicTags.value];  // 更新表单中的标签数据
  }
  inputVisible.value = false;  // 隐藏输入框
  inputValue.value = '';  // 清空输入框内容
}

// 搜索相关操作
const searchKey = ref();

watch(searchKey, () => {
  if (!searchKey.value) {
    currentTableData.value = tableData.value;  // 搜索关键字为空时，显示全部数据
  } else {
    doSearch(searchKey.value);  // 执行搜索操作
  }
});

function doSearch(key) {
  let data = tableData.value;
  let reg = new RegExp(key, 'i');  // 创建不区分大小写的正则表达式
  currentTableData.value = data.filter(item => reg.test(item.enterprise));  // 根据企业名称进行模糊搜索
  totalItems.value = currentTableData.value.length;  // 更新总数据条数
}

// 产业选择相关操作
const handleChange = (value) => {
  console.log('产业名测试', value);
};

const options = [
  // 产业选项数据
];


</script>

<template>
  <div class="right-content">
    <div class="base-searcher">
      <el-input
          v-model="searchKey"
          style="width: 75%;flex-grow: 1;height: 50px"
          size="large"
          placeholder="搜索企业"
      />
      <el-button color="#2358b4" size="large" style="width: 160px;margin-left: 30px;" v-model="searchKey"
                 @click="doSearch(searchKey)">
        搜索
      </el-button>
    </div>
    <div class="table-background">
      <el-table :data="currentTableData" size="large" style="margin-left: 1vh; width:99%;height:72vh" v-loading="isLoading" element-loading-background="rgba(0, 0, 0, 0.8)">
        <el-table-column fixed prop="enterpriseId" label="企业ID" width="80"/>
        <el-table-column fixed prop="enterprise" label="企业名" width="150"/>
        <el-table-column prop="industryName" label="产业名" width="150"/>
        <el-table-column label="上市状态" prop="status" width="100">
          <template #default="scope">
            <span v-if="scope.row.status === '否'">未上市</span>
            <span v-else-if="scope.row.status=== '是'">已上市</span>
          </template>
        </el-table-column>
        <el-table-column prop="phone" label="电话" width="150"/>
        <el-table-column prop="email" label="邮箱" width="250"/>
        <el-table-column prop="site" label="网址" width="280"/>
        <el-table-column prop="district" label="地址" width="250"/>
        <el-table-column prop="person" label="联系人" width="100"/>
        <el-table-column prop="patent" label="专利数" width="100"/>
        <el-table-column prop="output" label="产值" width="100"/>
        <el-table-column prop="performance" label="业绩" width="100"/>
        <el-table-column prop="marketvalue" label="市值" width="100"/>
        <el-table-column prop="tag" label="标签" width="180">
          <template #default="scope">
            <el-tag
                class="tag-margin"
                type="primary"
                v-for="(tag, index) in scope.row.tag"
                :key="index"
                @close="handleClose(tag)"
            >
              {{ tag }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column fixed="right" width="180px" style="justify-content: center">
          <template #header>
            <el-button @click="handleAdd" style="width:15vh;margin-left: 5px" color="#169bd4" size="large">添加
            </el-button>
          </template>
          <template #default="scope">
            <el-button size="large" type="danger" style="width:15vh;margin-left: 5px"
                       @click="handleDelete(scope.$index, scope.row)">删除
            </el-button>
          </template>
        </el-table-column>
      </el-table>

      <div class="pagination">
        <el-pagination class="pagination" background
                       layout="prev, pager, next" :total="totalItems"
                       v-model:current-page="currentPage" @current-change="handleEnterpriseData"
                       size="large" style=""
                       :page-size="pageSize"
        />
      </div>
    </div>
  </div>


  <!--  弹窗-->
  <el-dialog v-model="dialogFormVisible" destroy-on-close="true" top="8vh" title="新增企业信息" width="100vh">
    <el-form :model="tableForm" ref="ruleFormRef" :rules="rules">
      <el-form-item label="企业名" prop="enterprise" :label-width="formLabelWidth">
        <el-input v-model="tableForm.enterprise" placeholder="请输入企业名称" autocomplete="off"/>
      </el-form-item>
      <el-form-item label="电话" prop="phone" :label-width="formLabelWidth">
        <el-input v-model="tableForm.phone" placeholder="请输入电话" autocomplete="off"/>
      </el-form-item>
      <el-form-item label="邮箱" prop="email" :label-width="formLabelWidth">
        <el-input v-model="tableForm.email" placeholder="请输入邮箱" autocomplete="off"/>
      </el-form-item>
      <el-form-item label="网址" prop="site" :label-width="formLabelWidth">
        <el-input v-model="tableForm.site" placeholder="请输入网址" autocomplete="off"/>
      </el-form-item>
      <el-form-item label="地址" prop="district" :label-width="formLabelWidth">
        <el-input v-model="tableForm.district" placeholder="请输入地址" autocomplete="off"/>
      </el-form-item>
      <el-form-item label="联系人" prop="person" :label-width="formLabelWidth">
        <el-input v-model="tableForm.person" placeholder="请输入联系人" autocomplete="off"/>
      </el-form-item>
      <el-form-item label="专利数" prop="patent" :label-width="formLabelWidth">
        <el-input v-model="tableForm.patent" placeholder="请输入专利数" autocomplete="off"/>
      </el-form-item>
      <el-form-item label="产值" prop="output" :label-width="formLabelWidth">
        <el-input v-model="tableForm.output" placeholder="请输入产值" autocomplete="off"/>
      </el-form-item>
      <el-form-item label="业绩" prop="performance" :label-width="formLabelWidth">
        <el-input v-model="tableForm.performance" placeholder="请输入业绩" autocomplete="off"/>
      </el-form-item>
      <el-form-item label="市值" prop="marketvalue" :label-width="formLabelWidth">
        <el-input v-model="tableForm.marketvalue" placeholder="请输入市值" autocomplete="off"/>
      </el-form-item>
      <el-form-item label="所属产业" prop="industryName" :label-width="formLabelWidth">
        <el-cascader v-model="tableForm.industryName" :options="options" :props="{emitPath:false}" @change="handleChange"/>
      </el-form-item>
      <el-form-item label="上市状态" prop="status" :label-width="formLabelWidth">
        <el-radio-group v-model="tableForm.status" class="ml-4">
          <el-radio value="否">未上市</el-radio>
          <el-radio value="是">已上市</el-radio>
        </el-radio-group>
      </el-form-item>
      <el-form-item label="标签" prop="tag" :label-width="formLabelWidth">
        <div class="flex gap-2">
          <el-tag
              style="margin: auto 1vh"
              v-for="tag in dynamicTags"
              :key="tag"
              closable
              :disable-transitions="false"
              @close="handleClose(tag)"
          >
            {{ tag }}
          </el-tag>
          <el-input
              v-if="inputVisible"
              ref="InputRef"
              v-model="inputValue"
              class="w-20"
              size="small"
              @keyup.enter="handleInputConfirm"
              @blur="handleInputConfirm"
          />
          <el-button v-else class="button-new-tag" size="small" @click="showInput">
            + New Tag
          </el-button>
        </div>
      </el-form-item>
    </el-form>
    <template #footer>
      <div class="dialog-footer">
        <el-button @click="dialogFormVisible = false">取消</el-button>
        <el-button type="primary" @click="dialogConfirm">
          确认
        </el-button>
      </div>
    </template>
  </el-dialog>
</template>


<style scoped>
.right-content {
  margin-right: 1vh;
}

.base-searcher {
  width: 60%;
  display: flex;
  flex-direction: row;
  align-items: center;
  margin: -25px 20px 10px 200px;
}

.el-table {
  /*  //--el-table-border-color: transparent;
    //--el-table-border: none;*/
  --el-table-text-color: rgba(255, 255, 255, 0.8);
  --el-table-header-text-color: rgba(255, 255, 255, 1);
  --el-table-row-hover-bg-color: #4e699d;
  --el-table-current-row-bg-color: transparent;
  --el-table-header-bg-color: #3a5892;
  --el-table-bg-color: rgba(63, 86, 146, 0.8);
  --el-table-tr-bg-color: #3a5892;
  /*  //--el-table-expanded-cell-bg-color: transparent;*/
}

.table-background {
  height: 72vh;
  border-radius: 12px;
}

.pagination {
  margin-top: 1vh;
  justify-content: center;
  height: 5vh;
}

.tag-margin {
  margin-left: 1vh;
  margin-top: 5px;
}

.el-alert {
  margin: 20px 0 0;
}

.el-alert:first-child {
  margin: 0;
}
</style>