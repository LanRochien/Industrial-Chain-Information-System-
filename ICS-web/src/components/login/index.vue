<script setup>
// import {reactive} from 'vue'

const form = reactive({
  name: '',
  password: '',
})

const onSubmit = () => {
  console.log('submit!')
}

import { reactive, ref } from 'vue'

const ruleFormRef = ref()

const checkAge = (rule, value, callback) => {
  if (!value) {
    return callback(new Error('请输入验证码'))
  }
  setTimeout(() => {
    if (!Number.isInteger(value)) {
      callback(new Error('Please input digits'))
    } else {
      if (value < 18) {
        callback(new Error('Age must be greater than 18'))
      } else {
        callback()
      }
    }
  }, 1000)
}

// 判断密码输入
const validatePass = (rule, value, callback) => {
  if (value === '') {
    callback(new Error('请输入密码'))
  }
}

// 判断验证码输入
const validateCode = (rule, value, callback) => {
  if (value === '') {
    callback(new Error('Please input the password'))
  } else {
    if (ruleForm.checkPass !== '') {
      if (!ruleFormRef.value) return
      ruleFormRef.value.validateField('checkPass')
    }
    callback()
  }
}

const ruleForm = reactive({
  pass: '',
  code:''
})

const rules = reactive({
  pass: [{ validator: validatePass, trigger: 'blur' }],
  age: [{ validator: checkAge, trigger: 'blur' }],
})

const submitForm = (formEl) => {
  if (!formEl) return
  formEl.validate((valid) => {
    if (valid) {
      console.log('submit!')
    } else {
      console.log('error submit!')
    }
  })
}
</script>

<template>
  <div class="full-screen-background">
    <div class="form-container">
      <h2>产业链智能推荐系统</h2>
      <el-form
          ref="ruleFormRef"
          style="max-width: 600px"
          :model="ruleForm"
          status-icon
          :rules="rules"
          label-width="auto"
          class="login-ruleForm"
      >
        <el-form-item label="用户名">
          <el-input v-model="form.name"
                    placeholder="请输入用户名"
                    clearable/>
        </el-form-item>
        <el-form-item label="密码" prop="pass">
          <el-input v-model="ruleForm.pass" type="password" autocomplete="off" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="submitForm(ruleFormRef)">
            Submit
          </el-button>

        </el-form-item>
      </el-form>
    </div>
  </div>

</template>

<style scoped>

.full-screen-background {
  background-image: url('../../assets/index0.jpg'); /* 替换为你的背景图片路径 */
  background-size: cover;
  background-position: center;
  width: 100vw;
  height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
}

/* 设置盒子容器的样式 */
.form-container {
  background-color: rgba(0, 128, 0, 0.3); /* 半透明背景 */
  padding: 20px;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
  width: 350px;
  height: 450px;
}

.el-form-item {
  margin-bottom: 15px;
}

.el-button--primary {
  width: 100%;
  margin-top: 10px;
}

.el-input__inner {
  height: 40px;
}

h2 {
  text-align: center;
  margin-bottom: 20px;
}

</style>

