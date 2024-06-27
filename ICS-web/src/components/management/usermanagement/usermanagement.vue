<script setup>
import {ref, onMounted, reactive, watch} from "vue";
import {ElInput, ElMessage} from 'element-plus'

import axios from '../../../api/api.js'

const isLoading=ref(true)
const ruleFormRef = ref();
const tableData = ref([]);

// 列表分页
const currentTableData = ref([])  //当前列表数据
const currentPage = ref(1)  //当前页码
const pageSize = 9;
const totalItems = ref(tableData.value.length) //数据总条数
const tables = ref([])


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
}

// 获取数据
const getData = () => {
  for (let i = 0; i < pageSize; i++) {
    if (tableData.value[i]) {
      tables.value.push(tableData.value[i]);
    }
  }
  currentTableData.value = tables.value;
}

function handleUserData() {
  let tempTableData = []
  axios({
    method: 'get',
    url: '/api/manage/getUser'
  }).then((res) => {
      console.log(res.data)
    for (let item of res.data) {
        //处理密码
        item.password='********'
      tempTableData.push(item)
    }
    tableData.value = tempTableData
      isLoading.value=false
  })


}

watch(tableData, getData)
onMounted(() => {
  handleUserData()
})

// 下面为增加、编辑弹窗
// 添加弹窗
const formLabelWidth = '140px'; //宽度
let dialogFormVisible = ref(false); //控制弹窗是否显示
let dialogTape = ref('error');  //判断弹窗类型
let tableForm = ref({
  id: '',
  userName: '',
  password: '',
  expiration: '',
  type: '',
})

// 添加操作
const handleAdd = () => {
  dialogTape.value = 'add';
  dialogFormVisible.value = true;
  tableForm.value = {};
  console.log()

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

// 变更
const dialogConfirm = () => {
  if (!ruleFormRef.value) return
  ruleFormRef.value.validate((valid) => {
    if (valid) {
      dialogFormVisible.value = false;
      // 判断是新增还是编辑
      if (dialogTape.value == 'add') {
        handlePostAdd(tableForm.value)
      } else {
        let index = tableData.value.findIndex(item => item.id === tableForm.value.id)
        console.log(index);
        // 根据当前索引替换对应数据
        tableData.value[index] = tableForm.value
        handlePostEdit(tableForm.value)
      }
    } else {
      console.log('表单验证失败');
    }
  })
}

// 发送编辑请求
function handlePostEdit(data) {
  axios({
    method: 'put',
    url: "/api/manage/editUser",
    params: {
      id: data.id,
      userName: data.userName,
      password: data.password,
      type: data.type,
      expiration: data.expiration
    }
  }).then((res) => {
    if (res.data) {
      if (res.data.msg == "修改信息成功") {
        totalItems.value = tableData.value.length;
        handleCurrentChange(currentPage.value);
        console.log('修改响应测试：',res.data)
        ElMessage({
          message: '修改信息成功.',
          type: 'success',
        })
      } else {
        ElMessage.error('错误')
      }
    }
  })
}

// 发送添加请求
function handlePostAdd(data) {
  axios({
    method: 'post',
    url: "/api/manage/addUser",
    params: {
      userName: data.userName,
      password: data.password,
      type: data.type,
      expiration: data.expiration
    }
  }).then((res) => {
    if (res.data) {
      console.log(res.data)
      if (res.data.msg == "添加成功") {
        tableForm.value.id = res.data.data.userId; // 设置 userId
        // 添加到tableData
        tableData.value.push({
          ...tableForm.value,
        })
        totalItems.value = tableData.value.length;
        handleCurrentChange(currentPage.value);
        console.log(tableData.value)
        ElMessage({
          message: '添加成功.',
          type: 'success',
        })
      } else if (res.data.msg == '-1') {
        ElMessage.error('用户名已存在,不能重复')
      }
    }
  })
}

// 发送删除请求
function handlePostDelete(data) {
  axios({
    method: 'delete',
    url: "/api/manage/delUser/{id}",
    params: {
      id: data.id,
    }
  }).then((res) => {
    if (res.data) {
      console.log('删除响应测试：',res.data)
      if (res.data.msg == "删除成功") {
        ElMessage({
          message: '删除成功.',
          type: 'success',
        })
      } else {
        ElMessage.error('错误')
      }
    }
  })
}

// 删除操作
const handleDelete = (index, row) => {
  console.log("删除操作所在行：", row);
  const deleteIndex = tableData.value.findIndex(item => item.id === row.id)
  if (deleteIndex !== -1) {
    console.log("删除测试");
    tableData.value.splice(deleteIndex, 1);
    handlePostDelete(row);
    totalItems.value = tableData.value.length; // 更新总数据条数
    // 更新分页数据
    handleCurrentChange(currentPage.value);
  }
};


// 以下为输入框校验方法
const validateUserName = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请输入用户名称'));
  } else if (value.length < 3 || value.length > 20) {
    callback(new Error('用户名称长度应在3到20个字符之间'));
  } else if (!/^\w+$/.test(value)) {
    callback(new Error('用户名称只能包含字母、数字和下划线'));
  } else {
    callback();
  }
}

// 验证密码
const validatePass = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请输入登录密码'));
  } else if (value.length < 6 || value.length > 20) {
    callback(new Error('密码长度应在6到20个字符之间'));
  } else if (!/(?=.*[a-zA-Z])(?=.*\d)/.test(value)) {
    callback(new Error('密码应包含至少一个字母和一个数字'));
  } else {
    callback();
  }
}

const validateExpiration = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请输入有效日期'));
  } else if (!/^\d{4}-\d{2}-\d{2}$/.test(value)) {
    callback(new Error('日期格式必须为 YYYY-MM-DD'));
  } else {
    callback();
  }
}

const validateType = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请选择类型'));
  } else {
    callback();
  }
}

//trigger: 'blur' -> 验证逻辑的触发方式:字段失去焦点时
const rules = reactive({
  userName: [{validator: validateUserName, trigger: 'blur'}],
  password: [{validator: validatePass, trigger: 'blur'}],
  expiration: [{validator: validateExpiration, trigger: 'blur'}],
  type: [{validator: validateType, trigger: 'blur'}],
})


// 以下为搜索
const searchKey = ref()
currentTableData.value = tableData.value

watch(searchKey, () => {
  if (searchKey.value == '') {
    currentTableData.value = tableData.value
  }
})

function doSearch(key) {
  let data = tableData.value
// fliter和正则表达式实现模糊搜索
  let reg = new RegExp(key)
  currentTableData.value = data.filter(item => reg.test(item.userName))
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
          placeholder="搜索用户"
      />
      <el-button color="#2358b4" size="large" style="width: 160px;margin-left: 30px;" v-model="searchKey"
                 @click="doSearch(searchKey)">
        搜索
      </el-button>
    </div>


    <div class="table-background">
      <el-table :data="currentTableData" size="large" style="margin-left: 2vh; width:98%;height:72vh"  v-loading="isLoading" element-loading-background="rgba(0, 0, 0, 0.8)">
        <el-table-column  label="用户ID" prop="userId"/>
        <el-table-column width="auto" label="用户名" prop="userName"/>
        <el-table-column width="auto" label="密码" prop="password"/>
        <el-table-column label="类型" prop="type">
          <template #default="scope">
            <!--            当type为0或1时，列表显示普通或高级用户-->
            <span v-if="parseInt(scope.row.type) === 0">普通用户</span>
            <span v-else-if="parseInt(scope.row.type) === 1">高级用户</span>
          </template>
        </el-table-column>
        <el-table-column label="权限到期时间" prop="expiration"/>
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
    </div>
    <div class="pagination">
      <el-pagination class="pagination" background
                     layout="prev, pager, next" :total="totalItems"
                     v-model:current-page="currentPage" @current-change="handleCurrentChange"
                     size="large" style=""
                     :page-size="pageSize"
      />
    </div>
  </div>

  <!--  弹窗-->
  <el-dialog v-model="dialogFormVisible" :title="dialogTape==='add'?'添加用户':'编辑用户信息'" width="100vh">
    <el-form :model="tableForm" ref="ruleFormRef" :rules="rules">
      <el-form-item label="请输入用户名" prop="userName" :label-width="formLabelWidth">
        <el-input v-model="tableForm.userName" autocomplete="off"/>
      </el-form-item>
      <el-form-item label="请输入密码" prop="password" :label-width="formLabelWidth">
        <el-input v-model="tableForm.password" autocomplete="off"/>
      </el-form-item>
      <el-form-item label="请选择类型" prop="type" :label-width="formLabelWidth">
        <el-radio-group v-model="tableForm.type" class="ml-4">
          <el-radio value="0">普通用户</el-radio>
          <el-radio value="1">高级用户</el-radio>
        </el-radio-group>
      </el-form-item>
      <el-form-item label="请输入到期时间" prop="expiration" :label-width="formLabelWidth">
        <el-input v-model="tableForm.expiration" placeholder="YYYY-MM-DD" autocomplete="off"/>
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
  margin-top: -3vh;
  margin-right: 1vh;
}

.el-menu {
  background-color: rgba(255, 255, 255, 0.8);
}

.el-table {
  --el-table-text-color: rgba(255, 255, 255, 1);
  --el-table-header-text-color: rgba(255, 255, 255, 1);
  --el-table-row-hover-bg-color: rgba(255, 255, 255, 0.1);
  --el-table-current-row-bg-color: transparent;
  --el-table-header-bg-color: transparent;
  --el-table-bg-color: transparent;
  --el-table-tr-bg-color: rgba(0, 0, 0, 0);
}

.table-background {
  height: 72vh;
  background-color: rgba(0, 0, 0, 0.2);
  border-radius: 12px;
}

.pagination {
  margin-top: 1vh;
  justify-content: center;
  height: 5vh;
}


.base-searcher {
  width: 60%;
  display: flex;
  flex-direction: row;
  align-items: center;
  margin-left: 200px;
  margin-right: 20px;
  margin-bottom: 10px;
}
</style>