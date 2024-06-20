import axios from 'axios';

axios.defaults.baseURL ='https://mock.apipark.cn/m1/4680660-4332085-default'; //配置请求地址
axios.defaults.timeout = 50000; //超时终止请求
axios.defaults.headers.post['Content-Type'] = 'application/x-www-form-urlencoded';
axios.defaults.withCredentials = true;

const request=axios.create()
export default request;