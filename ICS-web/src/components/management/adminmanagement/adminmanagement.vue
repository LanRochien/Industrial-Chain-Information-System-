<script setup>
import {ref, onMounted, reactive, watch} from "vue";
import {ElInput, ElMessage} from 'element-plus';
import axios from "../../../api/api.js";

const isLoading=ref(true)

const ruleFormRef = ref();
const tableData = ref([]);

// 分页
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
  tables.value = []
  console.log(index, nums, tableData.value.length)
  for (let i = index; i < nums && i < tableData.value.length; i++) {
    if (tableData.value[i]) {
      tables.value.push(tableData.value[i]);
    }
  }
  console.log(tables);
  currentTableData.value = tables.value;

  // // 更新总页数
  // const totalPages = Math.ceil(totalItems.value / pageSize);
  // if (currentPage.value > totalPages) {
  //   currentPage.value = totalPages; // 如果当前页码大于总页数，则调整到最后一页
  // }
}

// 获取数据
const getData = () => {
  for (let i = 0; i < pageSize; i++) {
    if (tableData.value[i]) {
      tables.value.push(tableData.value[i])
    }
  }
  currentTableData.value = tables.value
}

function handleAdminData() {
  let tempTableData = []
  axios({
    method: 'get',
    url: '/api/manage/getAdmin'
  }).then((res) => {
    for (let item of res.data) {
        item.password='********'
      tempTableData.push(item)
    }
    tableData.value = tempTableData
      isLoading.value=false
  })
}




// 发送添加请求
function handlePostAdd(data) {
    let admin={
        adminName:data.name,
        password:data.password
    }
    axios({
        method: 'post',
        url: "/api/manage/addAdmin",
        data:admin

    }).then((res) => {
        if (res.data) {
            console.log(res.data)
            if (res.data.msg == "添加成功") {
                tableForm.value.adminId = res.data.data.adminId; // 设置 userId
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
            } else {
                ElMessage.error('错误')
            }
        }
    })
}
watch(tableData, ()=>(handleCurrentChange(currentPage.value)))

onMounted(() => {
    handleAdminData()
})
// 发送删除请求
function handlePostDelete(data) {
    let tempTableData = []

    axios({
        method: 'delete',
        url: `/api/manage/delAdmin/${data}`,
    }).then((res) => {
        if (res.data) {
            console.log('删除响应测试：', res.data)
            if (res.data.msg == "删除成功") {
                ElMessage({
                    message: '删除成功.',
                    type: 'success',
                })
                for (let item of res.data.data) {
                    item.password='********'
                    tempTableData.push(item)
                }
                tableData.value = tempTableData
            } else {
                ElMessage.error('错误')
            }
        }
    })
}
// 下面为增加、编辑弹窗
// 添加弹窗
const formLabelWidth = '140px'; //宽度
let dialogFormVisible = ref(false); //控制弹窗是否显示
let dialogTape = ref('error');  //判断弹窗类型
let tableForm = ref({
  id: '',
  name: '',
  password: '',
})




// 添加操作
const handleAdd = (data) => {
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
        // handlePostEdit(tableForm.value)
      }
    } else {
      console.log('表单验证失败');
    }
  })
}



// 删除操作
const handleDelete = (index, row) => {
  console.log("删除操作所在行：", row);
  const deleteIndex = tableData.value.findIndex(item => item.id === row.id)
  if (deleteIndex !== -1) {
    console.log("删除测试");
    // tableData.value.splice(deleteIndex, 1);
    handlePostDelete(row.adminId)
    totalItems.value = tableData.value.length; // 更新总数据条数
    // 更新分页数据
    handleCurrentChange(currentPage.value);
  }
};


// 以下为校验方法
const validateName = (rule, value, callback) => {
  if (value === undefined || value === '') {
    callback(new Error('请输入管理员名称'));
  } else if (value.length < 3 || value.length > 20) {
    callback(new Error('管理员名称长度应在3到20个字符之间'));
  } else if (!/^\w+$/.test(value)) {
    callback(new Error('管理员名称只能包含字母、数字和下划线'));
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

// 定义数据的验证规则
//trigger: 'blur' -> 验证逻辑的触发方式:字段失去焦点时
const rules = reactive({
    adminId: [{validator: validateName, trigger: 'blur'}],
  password: [{validator: validatePass, trigger: 'blur'}],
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
  currentTableData.value = data.filter(item => reg.test(item.name))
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
          placeholder="搜索管理员"
      />
      <el-button color="#2358b4" size="large" style="width: 160px;margin-left: 30px;" v-model="searchKey"
                 @click="doSearch(searchKey)">
        搜索
      </el-button>
    </div>
    <div class="table-background">
      <el-table :data="currentTableData" size="large" style="margin-left: 2vh; width:98%;height:72vh"  v-loading="isLoading" element-loading-background="rgba(0, 0, 0, 0.8)">
        <el-table-column width="200%" label="管理员ID" prop="adminId"/>
        <el-table-column width="auto" label="管理员名" prop="name"/>
        <el-table-column label="密码" prop="password"/>
        <el-table-column fixed="right" width="180px" style="justify-content: center">
          <template #header>
            <el-button @click="handleAdd" style="width:15vh;margin-left: 5px" color="#169bd4" size="large">添加
            </el-button>
          </template>
          <template #default="scope">
            <el-button size="large" type="danger"  style="width:15vh;margin-left: 5px" @click="handleDelete(scope.$index, scope.row)">删除</el-button>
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
  <el-dialog v-model="dialogFormVisible" :title="dialogTape==='add'?'添加管理员':'编辑管理员信息'" width="100vh">
    <el-form :model="tableForm" ref="ruleFormRef" :rules="rules">
      <el-form-item label="请输入管理员名" prop="name" :label-width="formLabelWidth">
        <el-input v-model="tableForm.name" autocomplete="off"/>
      </el-form-item>
      <el-form-item label="请输入密码" prop="password" :label-width="formLabelWidth">
        <el-input v-model="tableForm.password" autocomplete="off"/>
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
</style>