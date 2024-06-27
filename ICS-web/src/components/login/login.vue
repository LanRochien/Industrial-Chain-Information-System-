<script setup>
import {reactive, ref} from 'vue'
import axios from '../../api/api.js'
import {useRouter} from "vue-router";

//定义路由
const router=useRouter()
const ruleFormRef = ref()

const user=1
const admin=0

// 验证用户名
const validateName = (rule, value, callback) => {
  if (value === '') {
    callback(new Error('请输入用户名称'));
  } else if (value.length < 3 || value.length > 20) {
    callback(new Error('用户名长度应在3到20个字符之间'));
  } else if (!/^\w+$/.test(value)) {
    callback(new Error('用户名只能包含字母、数字和下划线'));
  } else {
    callback();
  }
};

// 验证密码
const validatePass = (rule, value, callback) => {
  if (value === '') {
    callback(new Error('请输入登录密码'));
  } else if (value.length < 6 || value.length > 20) {
    callback(new Error('密码长度应在6到20个字符之间'));
  } else if (!/(?=.*[a-zA-Z])(?=.*\d)/.test(value)) {
    callback(new Error('密码应包含至少一个字母和一个数字'));
  } else {
    callback();
  }
};

const ruleForm = reactive({
  name: '',
  pass: ''
})

// 定义数据的验证规则，响应式
//trigger: 'blur' -> 验证逻辑的触发方式:字段失去焦点时
const rules = reactive({
  name: [{validator: validateName, trigger: 'blur'}],
  pass: [{validator: validatePass, trigger: 'blur'}],
})

//有效期判断


//API: validate 任一表单项被校验后触发
const submitForm = (formEl,role) => {
  if (!formEl) return;
//没有token怎么收？
  formEl.validate((valid) => {
    if (valid) {
    if  (role==user)
      {
        let data={
          userName:'',
          password:'',
        }
        data.userName=ruleForm.name
        data.password=ruleForm.pass

        axios({
          method: 'post',
          url: '/api/user/login',
          data: data,

        }).then((response) => {
          if(response.data.userid)
          if(response.data.userid != -1)
          {

          if (timeVerification(response.data.expiration)){
            //跳转
              localStorage.setItem('username',response.data.username)
              localStorage.setItem('expiration',response.data.expiration)
              localStorage.setItem('flag','true')
            router.push({
              path:'/index'
            })
          }
        }
          if (response.data.code==-1) {
          //   用户名或密码错误,弹框
              ElMessage.error('用户名或密码错误')
            ruleForm.name=''
            ruleForm.pass=''
          }
        }).catch ((error)=>{
            ElMessage.error('token错误.')
              localStorage.removeItem('token')

          })
      }
    else if(role == admin){
      let data={
        adminName:'1',
        password:'2'
      }
      data.adminName=ruleForm.name
      data.password=ruleForm.pass
        axios({
        method: 'post',
        url: '/api/admin/login',
        data: data
      }).then((res) => {
        console.log(res.data)
          if(res.data)
          {
            if (res.data.adminid!=-1){
                localStorage.setItem('username',res.data.adminname)
                localStorage.setItem('flag','false')
                router.push({
                path:'/management'
              })
              console.log(res.data)

            }
            else {
              ElMessage.error('请检查用户名和密码')

            }
          }
        })
            .catch ((error)=>{
          ElMessage.error('token错误.')
          localStorage.removeItem('token')
      })
      }
    } else {
      console.log('error submit!');
    }
  });
};

// 字符串转时间戳函数
const charToTime = (dateStr) => {
  let date = dateStr.substring(0, 19);
  // 把字符串 - 替换为 /
  date = date.replace(/\-/g, "/");
  return new Date(date).getTime();
};

// 时间检验函数
const timeVerification = (responseTimestampStr) => {
  const responseTimestamp = charToTime(responseTimestampStr);
  const currentTimestamp = new Date().getTime();
  const expirationTime = responseTimestamp - currentTimestamp;
  // 控制台输出测试
  console.log(`返回时间戳: ${responseTimestamp}`);
  console.log(`当前时间戳: ${currentTimestamp}`);
  if (expirationTime < 0) {
    return false;
  } else {
    return true;
  }
}

</script>

<template>
  <div class="full-screen-background">
    <div class="container">
      <div class="header">
        <img src="../../assets/login/logo.svg" alt="">
        <div class="title">产业链智能推荐及精准招商平台</div>
      </div>
      <div class="topside">
        <img src="../../assets/login/topside.svg" alt="">
      </div>
      <div class="form-container">
        <div class="form-head">
          <div class="form-title">
            用户登录
          </div>
          <div class="form-subtitle">
            USER LOGIN
          </div>
        </div>

        <el-form
            ref="ruleFormRef"
            style="max-width: 600px"
            :model="ruleForm"
            status-icon
            :rules="rules"
            label-width="auto"
            class="login-ruleForm"
        >
          <div class="form-item">
            <svg t="1718808073076" viewBox="0 0 1024 1024" version="1.1" xmlns="http://www.w3.org/2000/svg" p-id="1046"
                 width="40" height="40">
              <path
                  d="M512 512c141.141333 0 256-114.816 256-256s-114.858667-256-256-256-256 114.858667-256 256 114.858667 256 256 256zM42.666667 884.778667v21.034666C42.666667 1008 205.525333 1024 407.722667 1024h208.554666C810.538667 1024 981.333333 1008 981.333333 905.813333v-21.034666C981.333333 689.322667 832.256 554.666667 632.704 554.666667H391.253333C191.701333 554.666667 42.666667 689.28 42.666667 884.778667z"
                  fill="#3cdcd2" p-id="1047"></path>
            </svg>
            <el-form-item prop="name" class="item-input">


              <el-input v-model="ruleForm.name"
                        placeholder="请输入用户名"
                        clearable/>

            </el-form-item>
          </div>
          <div class="form-item">
            <svg t="1718808113018" viewBox="0 0 1024 1024" version="1.1" xmlns="http://www.w3.org/2000/svg" p-id="1406"
                 id="mx_n_1718808113018" width="40" height="40">
              <path
                  d="M884.363636 325.818182a93.090909 93.090909 0 0 1 93.090909 93.090909v512a93.090909 93.090909 0 0 1-93.090909 93.090909H139.636364a93.090909 93.090909 0 0 1-93.090909-93.090909V418.909091a93.090909 93.090909 0 0 1 93.090909-93.090909h744.727272z m-372.363636 186.181818a93.090909 93.090909 0 0 0-46.545455 173.707636V791.272727a46.545455 46.545455 0 0 0 93.09091 0l0.046545-105.565091A93.090909 93.090909 0 0 0 512 512z"
                  fill="#3cdcd2" p-id="1407"></path>
              <path
                  d="M512 0c175.197091 0 319.534545 127.627636 325.632 289.373091l0.186182 10.565818V372.363636h-93.090909V299.938909C744.727273 186.786909 641.489455 93.090909 512 93.090909 386.094545 93.090909 285.044364 181.620364 279.505455 290.583273L279.272727 299.938909V372.363636H186.181818V299.938909C186.181818 133.213091 333.032727 0 512 0z"
                  fill="#3cdcd2" p-id="1408"></path>
            </svg>

            <el-form-item prop="pass" class="item-input">

              <el-input v-model="ruleForm.pass"
                        placeholder="请输入密码"
                        type="password"
                        autocomplete="off"/>

            </el-form-item>
          </div>
          <el-form-item>

          <el-button color="#50c8be" class="form-submit" type="primary" @click="submitForm(ruleFormRef,user)">
            登录
          </el-button>

        </el-form-item>
       <el-form-item>

         <el-button color="#50c8be" class="form-submit" type="primary" @click="submitForm(ruleFormRef,admin)">
           管理员登录
         </el-button>

       </el-form-item>
      </el-form>

    </div>
      <div class="bottom-side">
        <img src="../../assets/login/bottomside.svg" alt="">
      </div>
    </div>
  </div>

</template>

<style scoped>
.header{
  color:#3cdcd2;
  font-weight: bold;
  font-size: 28px;
  margin: 20px auto;
  width: fit-content;
  display: flex;
  flex-flow: row;

}

.full-screen-background {
  background-image: url('../../assets/login/index0.jpg');
  background-size: cover;
  background-repeat: no-repeat;
  background-position: center;
  width: 100%;
  height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
}

/* 设置盒子容器的样式 */
.form-container {
  background-image: url("../../assets/login/bg2.svg");
  width: 100%;
  padding:40px 40px ;

}
.form-head{
  position: relative;
  display: flex;
  align-items: baseline;
  color:#3cdcd2 ;
  margin-bottom: 20px;
  padding-left: 18px;
}
.form-head::before {
  content: "";
  width: 8px;
  height:28px;
  position: absolute;
  top: 50%;
  left: 0;
  transform:translatey(-40%);
  background: #3cdcd2;
}
.form-title{
  font-size: 26px;
  font-weight: bold;

}
.form-subtitle{
  font-size: 18px;
  margin-left: 10px;
}
.form-submit{
  margin: 0 auto;
  width:100%;
}
.form-item{
  display: flex;
  margin-bottom: 20px;
}
.item-input{
  margin-left: 20px;
  height:40px;
  width: 80%;

}





</style>

