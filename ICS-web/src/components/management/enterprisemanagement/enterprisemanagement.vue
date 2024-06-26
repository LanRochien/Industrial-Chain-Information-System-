<script setup>
import {ref, nextTick, onMounted, reactive, watch} from "vue";
import {ElInput} from 'element-plus'
import axios from "../../../api/api.js";

const ruleFormRef = ref()
// 企业管理列表
const tableData = ref([
  {
    id: '1',
    enterprise: 'babababa公司',
    phone: '12345678912',
    email: '11111111111@qq.com',
    site: 'https://element-plus.org/zh-CN/component/table.html',
    district: '中国石油大学',
    person: '林万年',
    patent: '111',
    output: '111',
    performance: '111',
    marketvalue: '111',
    tag: ['1111', '1111'],
    status:'是'
  },
  {
    id: '2',
    enterprise: 'babababa公司',
    phone: '12345678912',
    email: '11111111111@qq.com',
    site: 'https://element-plus.org/zh-CN/component/table.html',
    district: '中国石油大学',
    person: '林万年',
    patent: '111',
    output: '111',
    performance: '111',
    marketvalue: '111',
  },
  {
    id: '3',
    enterprise: 'babababa公司',
    phone: '12345678912',
    email: '11111111111@qq.com',
    site: 'https://element-plus.org/zh-CN/component/table.html',
    district: '中国石油大学',
    person: '林万年',
    patent: '111',
    output: '111',
    performance: '111',
    marketvalue: '111',
  },
  {
    id: '4',
    enterprise: 'babababa',
    phone: '12345678912',
    email: '11111111111@qq.com',
    site: 'https://element-plus.org/zh-CN/component/table.html',
    district: '中国石油大学',
    person: '林万年',
    patent: '111',
    output: '111',
    performance: '111',
    marketvalue: '111',
  },
  {
    id: '5',
    enterprise: 'babababa公司',
    phone: '12345678912',
    email: '11111111111@qq.com',
    site: 'https://element-plus.org/zh-CN/component/table.html',
    district: '中国石油大学',
    person: '林万年',
    patent: '111',
    output: '111',
    performance: '111',
    marketvalue: '111',
  },
  {
    id: '6',
    enterprise: 'babababa公司',
    phone: '12345678912',
    email: '11111111111@qq.com',
    site: 'https://element-plus.org/zh-CN/component/table.html',
    district: '中国石油大学',
    person: '林万年',
    patent: '111',
    output: '111',
    performance: '111',
    marketvalue: '111',
  },
  {
    id: '7',
    enterprise: 'babababa公司',
    phone: '12345678912',
    email: '11111111111@qq.com',
    site: 'https://element-plus.org/zh-CN/component/table.html',
    district: '中国石油大学',
    person: '林万年',
    patent: '111',
    output: '111',
    performance: '111',
    marketvalue: '111',
  },
  {
    id: '8',
    enterprise: 'babababa公司',
    phone: '12345678912',
    email: '11111111111@qq.com',
    site: 'https://element-plus.org/zh-CN/component/table.html',
    district: '中国石油大学',
    person: '林万年',
    patent: '111',
    output: '111',
    performance: '111',
    marketvalue: '111',
  },
  {
    id: '9',
    enterprise: 'babababa公司',
    phone: '12345678912',
    email: '11111111111@qq.com',
    site: 'https://element-plus.org/zh-CN/component/table.html',
    district: '中国石油大学',
    person: '林万年',
    patent: '111',
    output: '111',
    performance: '111',
    marketvalue: '111',
  },
  {
    id: '10',
    enterprise: 'babababa公司',
    phone: '12345678912',
    email: '11111111111@qq.com',
    site: 'https://element-plus.org/zh-CN/component/table.html',
    district: '中国石油大学',
    person: '林万年',
    patent: '111',
    output: '111',
    performance: '111',
    marketvalue: '111',
  },
  {
    id: '11',
    enterprise: 'babababa公司',
    phone: '12345678912',
    email: '11111111111@qq.com',
    site: 'https://element-plus.org/zh-CN/component/table.html',
    district: '中国石油大学',
    person: '林万年',
    patent: '111',
    output: '111',
    performance: '111',
    marketvalue: '111',
  },
  {
    id: '12',
    enterprise: 'babababa公司',
    phone: '12345678912',
    email: '11111111111@qq.com',
    site: 'https://element-plus.org/zh-CN/component/table.html',
    district: '中国石油大学',
    person: '林万年',
    patent: '111',
    output: '111',
    performance: '111',
    marketvalue: '111',
  },
  {
    id: '13',
    enterprise: 'Tech Innovations Inc.',
    phone: '+1 234 567 8901',
    email: 'contact@techinnovations.com',
    site: 'https://www.techinnovations.com',
    district: 'Silicon Valley, CA',
    tag: ['Tech', 'Innovation', 'Startup'],
    person: 'John Doe',
    patent: '15',
    output: '10M',
    performance: 'Growing',
    marketvalue: '50M',
  },
]);
// 列表分页
const currentTableData = ref([])  //当前列表数据
const currentPage = ref(1)  //当前页码
const pageSize = 9;
const totalItems = ref(tableData.value.length) //数据总条数
const tables = ref([])


function apiHandler(raw,flow){
  //flow=0 api转local
  // flow=1 local转api
  let api={
    enterpriseAppear:'',
    enterpriseMarketvalue:'',
    enterprisePerformance:'',
    enterpriseOutput:'',
    enterprisePatent:'',
    enterprisePerson:'',
    enterpriseAddress:'',
    enterpriseWebsite:'',
    enterpriseEmail:'',
    enterprisePhone:'',
    enterpriseName:'',
    enterpriseId:'',
    packagingProject:'',
    enterpriseRating:'',
    tag:[]
  }
  let local={
    id: '',
    enterprise: '',
    phone: '',
    email: '',
    site: '',
    district: '',
    status:'',
    tag: [],
    person: '',
    patent: '',
    output: '',
    performance: '',
    marketvalue: '',
  }
  if (flow==0){
    api=raw
    local.id=api.enterpriseId
    local.enterprise=api.enterpriseName
    local.email=api.enterpriseEmail
    local.phone=api.enterprisePhone
    local.site=api.enterpriseWebsite
    local.district=api.enterpriseAddress
    local.status=api.enterpriseAppear
    local.tag=api.tag
    local.person=api.enterprisePerson
    local.patent=api.enterprisePatent
    local.output=api.enterpriseOutput
    local.performance=api.enterprisePerformance
    local.marketvalue=api.enterpriseMarketvalue

    return local
  }
  if (flow==1){

    return api
  }
}
//页码变化
const handleCurrentChange = page => {
  currentPage.value = page;
  let index = pageSize * (page - 1);
  const nums = pageSize * page;
  tables.value = [];
  console.log(index, nums, tableData.value.length);
  for (let i = index; i < nums && i < tableData.value.length; i++) {
    if (tableData.value[i]) {
      tables.value.push(tableData.value[i]);
    }
  }
  console.log(tables);
  currentTableData.value = tables.value;

  // 更新总页数
  const totalPages = Math.ceil(totalItems.value / pageSize);
  if (currentPage.value > totalPages) {
    currentPage.value = totalPages; // 如果当前页码大于总页数，则调整到最后一页
  }
}

// 获取数据
const getData = async () => {
  for (let i = 0; i < pageSize; i++) {
    if (tableData.value[i]) {
      tables.value.push(tableData.value[i]);
    }
  }
  currentTableData.value = tables.value;
}
function handleEnterpriseData(){
  let tempTableData=[]
  axios({
    method:'get',
    url:'/api/manage/getEnterprise'
  }).then((res)=>{

    for (let item of res.data){
      tempTableData.push(apiHandler(item,0))
    }
    tableData.value=tempTableData
  })
}
watch(tableData,getData)
onMounted(async () => {
  handleEnterpriseData()
})


// 下面为增加、编辑弹窗
// 添加弹窗
const formLabelWidth = '140px'; //宽度
let dialogFormVisible = ref(false); //控制弹窗是否显示
let dialogTape = ref('error');  //判断弹窗类型
let tableForm = ref({
  id: '',
  enterprise: '',
  phone: '',
  email: '',
  site: '',
  district: '',
  status:'',
  tag: [],
  person: '',
  patent: '',
  output: '',
  performance: '',
  marketvalue: '',
})



// 添加操作
const handleAdd = () => {
  dialogTape.value = 'add';
  dialogFormVisible.value = true;
  tableForm.value = {};

  // 重置表单验证状态
  if (ruleFormRef.value) {
    ruleFormRef.value.resetFields();
  }
}

//编辑操作
const handleEdit = (index, row) => {
  dialogFormVisible.value = true;
  dialogTape.value = 'edit';
  console.log(row);
  tableForm.value = {...row};

  // 重置表单验证状态
  if (ruleFormRef.value) {
    ruleFormRef.value.resetFields();
  }
}

const dialogConfirm = async () => {
  if (!ruleFormRef.value) return

  await ruleFormRef.value.validate(async (valid) => {
    if (valid) {
      dialogFormVisible.value = false;
      // 判断是新增还是编辑
      if (dialogTape.value === 'add') {
        // 添加到tableData
        tableData.value.push({
          ...tableForm.value,
        })
      } else {
        let updateIndex = tableData.value.findIndex(item => item.id === tableForm.value.id)
        console.log("editIndex:"+updateIndex);
        // 根据当前索引替换对应数据
        tableData.value[updateIndex] = tableForm.value
        console.log(tableData.value)
      }
      totalItems.value = tableData.value.length; // 更新总数据条数
      // 更新分页数据
      handleCurrentChange(currentPage.value);
    } else {
      console.log('表单验证失败');
    }
  })
}

// 删除操作
const handleDelete = (index, row) => {
  console.log(index, row.id);
  const deleteIndex = tableData.value.findIndex(item => item.id === row.id)
  if (deleteIndex !== -1) {
    tableData.value.splice(deleteIndex, 1);
    totalItems.value = tableData.value.length; // 更新总数据条数
    // 更新分页数据
    handleCurrentChange(currentPage.value);
  }
};


// 校验方法
const validateEnterprise = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请输入企业名称'));
  } else {
    callback();
  }
}

const validatePhone = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请输入电话'));
  } else {
    callback();
  }
}

const validateEmail = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请输入邮箱'));
  } else if (!/^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$/.test(value)) {
    callback(new Error('请输入有效的邮箱地址'));
  } else {
    callback();
  }
}

const validateSite = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请输入网址'));
  } else if (!/^(https?|ftp):\/\/[^\s/$.?#].[^\s]*$/.test(value)) {
    callback(new Error('请输入有效的网址'));
  } else {
    callback();
  }
}

const validatePerson = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请输入联系人'));
  } else {
    callback();
  }
}

const validateDistrict = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请输入地址'));
  } else {
    callback();
  }
}

const validatePatent = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请输入企业专利数'));
  } else {
    callback();
  }
}

const validateOutput = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请输入企业产值'));
  } else {
    callback();
  }
}

const validatePerformance = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请输入企业业绩'));
  } else {
    callback();
  }
}

const validateMarketValue = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请输入企业市值'));
  } else {
    callback();
  }
}

const validateStatus = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请选择状态'));
  } else {
    callback();
  }
}

// 定义数据的验证规则
//trigger: 'blur' -> 验证逻辑的触发方式:字段失去焦点时
const rules = reactive({
  enterprise: [{validator: validateEnterprise, trigger: 'blur'}],
  phone: [{validator: validatePhone, trigger: 'blur'}],
  email: [{validator: validateEmail, trigger: 'blur'}],
  site: [{validator: validateSite, trigger: 'blur'}],
  district: [{validator: validateDistrict, trigger: 'blur'}],
  // tag: [{validator: validateTag, trigger: 'blur'}],
  person: [{validator: validatePerson, trigger: 'blur'}],
  patent: [{validator: validatePatent, trigger: 'blur'}],
  output: [{validator: validateOutput, trigger: 'blur'}],
  performance: [{validator: validatePerformance, trigger: 'blur'}],
  marketvalue: [{validator: validateMarketValue, trigger: 'blur'}],
  status: [{validator: validateStatus, trigger: 'blur'}],
})

//以下为tag标签
const inputValue = ref('')
const dynamicTags = ref([])
const inputVisible = ref(false)
const InputRef = ref(null)

const handleClose = (tag) => {
  const index = dynamicTags.value.indexOf(tag)
  if (index >= 0) {
    dynamicTags.value.splice(index, 1)
  }
}

const showInput = () => {
  inputVisible.value = true
  nextTick(() => {
    if (InputRef.value) {
      InputRef.value.input.focus()
    }
  })
}

const handleInputConfirm = () => {
  if (inputValue.value) {
    dynamicTags.value.push(inputValue.value)
  }
  inputVisible.value = false
  inputValue.value = ''
}


// 以下为搜索
const searchKey=ref()
currentTableData.value=tableData.value

watch(searchKey,()=>{
  if (searchKey.value==''){
    currentTableData.value=tableData.value
  }

  // // 使用 nextTick 确保视图更新
  // this.$nextTick(() => {
  //   handleCurrentChange(currentPage.value); // 重新计算分页
  // });
})

function doSearch(key){
  let data = tableData.value
// fliter和正则表达式实现模糊搜索
  let reg = new RegExp(key)
  currentTableData.value = data.filter(item => reg.test(item.enterprise))
  console.log('搜索结果:', currentTableData.value) // 添加日志输出
  totalItems.value = currentTableData.value.length; // 更新总数据条数
}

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
      <el-table :data="currentTableData" size="large" style="margin-left: 1vh; width:99%;height:72vh">
        <el-table-column fixed prop="id" label="企业ID" width="80"/>
        <el-table-column fixed prop="enterprise" label="企业名" width="150"/>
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
            <el-button size="large" @click="handleEdit(scope.$index, scope.row)">编辑</el-button>
            <el-button size="large" type="danger" @click="handleDelete(scope.$index, scope.row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <div class="pagination">
        <el-pagination class="pagination" background
                       layout="prev, pager, next" :total="totalItems"
                       v-model:current-page="currentPage" @current-change="handleCurrentChange"
                       size="large" style=""
                       :page-size="pageSize"
        />
      </div>
    </div>
  </div>


  <!--  弹窗-->
  <el-dialog v-model="dialogFormVisible" :title="dialogTape==='add'?'新增企业信息':'编辑企业信息'" width="100vh">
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
      <el-form-item label="上市状态" prop="status" :label-width="formLabelWidth">
        <el-radio-group v-model="tableForm.type" class="ml-4">
          <el-radio value="否">未上市</el-radio>
          <el-radio value="是">已上市</el-radio>
        </el-radio-group>
      </el-form-item>
<!--      <el-form-item label="标签" :label-width="formLabelWidth">-->
<!--        <div class="flex gap-2">-->
<!--          <el-tag-->
<!--              style="margin: auto 1vh"-->
<!--              v-for="tag in dynamicTags"-->
<!--              :key="tag"-->
<!--              closable-->
<!--              :disable-transitions="false"-->
<!--              @close="handleClose(tag)"-->
<!--          >-->
<!--            {{ tag }}-->
<!--          </el-tag>-->
<!--          <el-input-->
<!--              v-if="inputVisible"-->
<!--              ref="InputRef"-->
<!--              v-model="inputValue"-->
<!--              class="w-20"-->
<!--              size="small"-->
<!--              @keyup.enter="handleInputConfirm"-->
<!--              @blur="handleInputConfirm"-->
<!--          />-->
<!--          <el-button v-else class="button-new-tag" size="small" @click="showInput">-->
<!--            + New Tag-->
<!--          </el-button>-->
<!--        </div>-->
<!--      </el-form-item>-->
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

.tag-margin{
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