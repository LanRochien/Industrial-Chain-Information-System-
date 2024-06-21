<script setup>
import {ref} from 'vue'
import {useTransition} from '@vueuse/core'
import {SwitchButton, ChatLineRound, Male} from '@element-plus/icons-vue'

// 产业链下拉框
const value = ref('')
const options = [
  {
    value: 'Option1',
    label: 'Option1',
  },
  {
    value: 'Option2',
    label: 'Option2',
  },
  {
    value: 'Option3',
    label: 'Option3',
  },
  {
    value: 'Option4',
    label: 'Option4',
  },
  {
    value: 'Option5',
    label: 'Option5',
  },
]


// 按钮跳转测试
function goToTest() {
  window.location.href = 'https://www.baidu.com';
}


// 总数统计
const source = ref(0)
const outputValue = useTransition(source, {
  duration: 1500,
})
source.value = 18


// 表格
const tableData = [
  {
    date: '1',
    name: 'Tom',
    address: 'No',
  },
  {
    date: '2',
    name: 'Tom',
    address: 'No',
  },
  {
    date: '3',
    name: 'Tom',
    address: 'No',
  },
  {
    date: '4',
    name: '测试测试测试',
    address: 'No',
  },
  {
    date: '4',
    name: 'Tom',
    address: '10000000',
  },
  {
    date: '4',
    name: 'Tom',
    address: 'No',
  },
  {
    date: '4',
    name: 'Tom',
    address: 'No',
  },
  {
    date: '4',
    name: 'Tom',
    address: 'No',
  },
  {
    date: '4',
    name: 'Tom',
    address: 'No',
  },
];

// 按日期排序
tableData.sort((a, b) => {
  const dateA = new Date(a.date);
  const dateB = new Date(b.date);
  return dateA - dateB;
});

console.log(tableData);


const tableRowClassName = ({row, rowIndex}) => {
  if (rowIndex % 2 == 0) {
    return "";
  } else {
    return "warning-row";
  }
};


</script>


<template>
  <div class="full-screen-background">
    <div class="title-date">
      <div class="title-day">2024年6月20日</div>
      <div class="title-week">星期四</div>
    </div>
    <div class="title-background">
      <div class="title">产业图谱展示</div>
    </div>
    <div class="back-index">
      <button @click="goToTest" class="back-icon">
        <el-icon size="25" color="white">
          <SwitchButton/>
        </el-icon>
      </button>
      返回首页
    </div>
    <div class="main">
      <div class="main-option">
        <div class="flex flex-wrap gap-4 items-center">
          <el-select v-model="value" placeholder="Select" style="width: 240px ">
            <el-option
                v-for="item in options"
                :key="item.value"
                :label="item.label"
                :value="item.value"
            />
          </el-select>
        </div>
      </div>
      <div class="main-statistics">
        <el-row>
          <el-col :span="6">
            公司总数
            <el-statistic value-style="color:white" :value="outputValue">
              <template #suffix>
                家
              </template>
            </el-statistic>
          </el-col>

          <el-col :span="6">
            产业总量
            <el-statistic value-style="color:white" :value="562">
              <template #suffix>
                亿
              </template>
            </el-statistic>
          </el-col>
          <el-col :span="6">
            专利总数
            <el-statistic value-style="color:white" :value="975">
              <template #suffix>
                个
              </template>
            </el-statistic>
          </el-col>
        </el-row>

      </div>
    </div>


    <div class="recommend">
      <div class="recommend-header">
        <div class="recommend-title">产业链智能推荐系统</div>
      </div>
      <div class="recommend-table">
        <el-table size="small" height="39vh" :data="tableData" :row-class-name="tableRowClassName">
          <el-table-column width="50" prop="date" label="排名"/>
          <el-table-column width="90" prop="name" label="企业名"/>
          <el-table-column width="130" prop="name" label="相关产业"/>
          <el-table-column width="80" prop="address" label="市值(亿元)"/>
        </el-table>
      </div>
      <div class="recommend-rank-header">
        <div class="recommend-rank-title">产业链智能推荐系统</div>
      </div>
      <div class="recommend-rank-table">
        <el-table size="small" height="39vh" :data="tableData" :row-class-name="tableRowClassName">
          <el-table-column width="50" prop="date" label="排名"/>
          <el-table-column width="90" prop="name" label="企业名"/>
          <el-table-column width="130" prop="name" label="相关产业"/>
          <el-table-column width="80" prop="address" label="市值(亿元)"/>
        </el-table>
      </div>
    </div>
    <div class="industryChainRecommend">

    </div>
  </div>
</template>

<style scoped>
.full-screen-background {
  background-image: url('../../assets/industrymap/background.jpg');
  background-size: cover;
  background-repeat: no-repeat;
  background-position: center;
  width: 100%;
  height: 100vh;
  align-items: center;
  justify-content: center;
}

.title-background {
  width: 100%;
  height: 12vh;
  background-image: url("../../assets/industrymap/titlebackground.png");
  display: flex;
  position: absolute;
  top: 0;
  background-position: center;
  background-size: cover;
}

.title-date {
  width: auto;
  font-size: 13px;
  color: white;
  display: flex;
}

.title-day {
  margin-left: 2vh;
  margin-top: 1vh;
}

.title-week {
  margin-top: 1vh;
  margin-left: 1vh;
}

.title {
  position: relative;
  font-size: 3vh;
  font-weight: bold;
  color: white;
  width: fit-content;
  margin-left: auto;
  margin-right: auto;
  margin-top: 3vh;
}

.back-index {
  position: absolute;
  color: white;
  font-size: 13px;
  width: 55px;
  top: 6%;
  left: 15%;
}

.back-icon {
  background-color: rgba(0, 0, 0, 0);
  margin-left: 8px;
  height: 35px;
  width: 35px;
  border-radius: 100%;
  border: 2px solid rgba(255, 255, 255, 0.5);
}

.main {
  background-color: bisque;
  position: absolute;
  top: 15%;
  left: 0;
  height: 10vh;
  width: 100%;
  display: flex;
}

.main-option {
  position: relative;
  left: 15vh;
}

.main-statistics {
  color: white;
  font-size: 1.5vh;
  margin-left: 30vh;
}

.el-col {
  text-align: center;
  width: 18vh;
}

.el-statistics {
  margin-top: 1vh;
}

.recommend {
  background-color: rgba(0, 0, 0, 0.2);
  width: 51vh;
  height: 90vh;
  position: relative;
  left: 85%;
  transform: translateX(-50%);
  top: 5vh;
  border-radius: 20px;
}


.el-table {
  --el-table-border-color: transparent;
  --el-table-border: none;
  --el-table-text-color: rgba(255, 255, 255, 0.7);
  --el-table-header-text-color: rgba(255, 255, 255, 0.8);
  --el-table-row-hover-bg-color: transparent;
  --el-table-current-row-bg-color: transparent;
  --el-table-header-bg-color: transparent;
  --el-table-bg-color: transparent;
  --el-table-tr-bg-color: rgba(0, 0, 0, 0);
  //--el-table-expanded-cell-bg-color: transparent;
}

.recommend-title {
  position: absolute;
  top: 1vh;
  left: 35%;
  transform: translateX(-50%);
  font-size: 2vh;
  color: rgba(255, 255, 255, 0.8);
  font-weight: bold;
}

.recommend-table {
  position: absolute;
  //background-color: red;
  left: 50%;
  transform: translateX(-50%);
  top: 4vh;
}

.recommend-rank-title {
  position: absolute;
  top: 48vh;
  left: 35%;
  transform: translateX(-50%);
  font-size: 2vh;
  color: rgba(255, 255, 255, 0.8);
  font-weight: bold;
}

.recommend-rank-table {
  position: absolute;
  left: 50%;
  transform: translateX(-50%);
  bottom: 0;
}

/* // 表格斑马自定义颜色 */
::v-deep .el-table__row.warning-row {
  background: rgba(19, 56, 100, 0.8);
}

.industryChainRecommend {
  position: absolute;
  width: 123vh;
  height: 75%;
  background-color: red;
  top: 52%;
  transform: translateY(-40%);
}

</style>