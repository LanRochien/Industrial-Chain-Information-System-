<script setup>

import {ref} from "vue";
import ChainSelector from "../chainselector/chainselector.vue";


// 公司总数
const companyTotal = ref(2500);
const industryTotal = ref(205);
const patentTotal = ref(9751);


// 龙头企业表格
const leadingEnterprisesTableData = [
  {
    rank: '1',
    name: '龙头企业test1',
    industry: '1111',
    value: '11',
  },
  {
    rank: '2',
    name: '龙头企业test2',
    industry: '2222222',
    value: '22',
  },
  {
    rank: '3',
    name: '龙头企业test3',
    industry: '3333333',
    value: '33',
  },
  {
    rank: '4',
    name: '龙头企业test4',
    industry: '4444444',
    value: '44',
  },
  {
    rank: '5',
    name: '龙头企业test5',
    industry: '5555555',
    value: '55',
  },
  {
    rank: '1',
    name: '企业市值test1',
    industry: '1111',
    value: '11',
  },
  {
    rank: '2',
    name: '企业市值test2',
    industry: '2222222',
    value: '22',
  },
  {
    rank: '3',
    name: '企业市值test3',
    industry: '3333333',
    value: '33',
  },
  {
    rank: '4',
    name: '企业市值test4',
    industry: '4444444',
    value: '44',
  },
  {
    rank: '5',
    name: '企业市值test5',
    industry: '5555555',
    value: '55',
  },
];

// 按排名排序,用的elementplus的函数
leadingEnterprisesTableData.sort((a, b) => {
  const rankA = new Date(a.rank);
  const rankB = new Date(b.rank);
  return rankA - rankB;
});
console.log(leadingEnterprisesTableData);


// 龙头企业表格
const valueRankTableData = [
  {
    rank: '1',
    name: '企业市值test1',
    industry: '1111',
    value: '11',
  },
  {
    rank: '2',
    name: '企业市值test2',
    industry: '2222222',
    value: '22',
  },
  {
    rank: '3',
    name: '企业市值test3',
    industry: '3333333',
    value: '33',
  },
  {
    rank: '4',
    name: '企业市值test4',
    industry: '4444444',
    value: '44',
  },
  {
    rank: '5',
    name: '企业市值test5',
    industry: '5555555',
    value: '55',
  },
  {
    rank: '1',
    name: '企业市值test1',
    industry: '1111',
    value: '11',
  },
  {
    rank: '2',
    name: '企业市值test2',
    industry: '2222222',
    value: '22',
  },
  {
    rank: '3',
    name: '企业市值test3',
    industry: '3333333',
    value: '33',
  },
  {
    rank: '4',
    name: '企业市值test4',
    industry: '4444444',
    value: '44',
  },
  {
    rank: '5',
    name: '企业市值test5',
    industry: '5555555',
    value: '55',
  },
];

// 按市值排序
valueRankTableData.sort((a, b) => {
  const valueA = new Date(a.value);
  const valueB = new Date(b.value);
  return valueA - valueB;
});
console.log(valueRankTableData);

// 设置斑马线
const tableRowClassName = ({row, rowIndex}) => {
  if (rowIndex % 2 == 0) {
    return "";
  } else {
    return "warning-row";
  }
};


// 生成多个产业按钮
const upButtonNames = ref([
  {id: 1, name: 'xxx上游测试xxx'},
  {id: 2, name: '生物药'},
  {id: 3, name: '中医药'},
  {id: 4, name: '化学原料及制剂'},
  {id: 5, name: '医疗设备'},
  {id: 6, name: '体外诊断'},
  {id: 7, name: '医疗耗材'},
  {id: 1, name: 'xxx上游测试xxx'},
  {id: 2, name: '生物药'},
  {id: 3, name: '中医药'},
  {id: 4, name: '化学原料及制剂'},
  {id: 5, name: '医疗设备'},
  {id: 6, name: '体外诊断'},
  {id: 7, name: '医疗耗材'},    {id: 1, name: 'xxx上游测试xxx'},
  {id: 2, name: '生物药'},
  {id: 3, name: '中医药'},
  {id: 4, name: '化学原料及制剂'},
  {id: 5, name: '医疗设备'},
  {id: 6, name: '体外诊断'},
  {id: 7, name: '医疗耗材'},    {id: 1, name: 'xxx上游测试xxx'},
  {id: 2, name: '生物药'},
  {id: 3, name: '中医药'},
  {id: 4, name: '化学原料及制剂'},
  {id: 5, name: '医疗设备'},
  {id: 6, name: '体外诊断'},
  {id: 7, name: '医疗耗材'},    {id: 1, name: 'xxx上游测试xxx'},
  {id: 2, name: '生物药'},
  {id: 3, name: '中医药'},
  {id: 4, name: '化学原料及制剂'},
  {id: 5, name: '医疗设备'},
  {id: 6, name: '体外诊断'},
  {id: 7, name: '医疗耗材'},    {id: 1, name: 'xxx上游测试xxx'},
  {id: 2, name: '生物药'},
  {id: 3, name: '中医药'},
  {id: 4, name: '化学原料及制剂'},
  {id: 5, name: '医疗设备'},
  {id: 6, name: '体外诊断'},
  {id: 7, name: '医疗耗材'},
]);

const midButtonNames = ref([
  {id: 1, name: 'xxx中游测试xxx'},
  {id: 2, name: '医疗信息服务'},
  {id: 3, name: '医药电商'},
  {id: 4, name: '数字医保'},
]);

const downButtonNames = ref([
  {id: 1, name: 'xxx中游测试xxx'},
  {id: 2, name: '医疗保险'},
  {id: 3, name: '健康管理'},
]);
function chainChange(chain){
  console.log(chain)
}
</script>


<template>
  <div class="full-screen-background">
    <Header>
      <ChainSelector @chain-change="chainChange">

      </ChainSelector>
      产业图谱展示
    </Header>
    <div class="layout">
      <div class="main">
        <div class="main-option">
        </div>
        <div class="total">
          <div class="total-grid">
            <div class="total-title">公司总数</div>
            <div class="total-grid-column">
              <div class="total-number">{{ companyTotal }}</div>
              <div class="total-unit">家</div>
            </div>
          </div>

          <div class="total-grid">
            <div class="total-title">产业总量</div>
            <div class="total-grid-column">
              <div class="total-number">{{ industryTotal }}</div>
              <div class="total-unit">亿</div>
            </div>
          </div>

          <div class="total-grid">
            <div class="total-title">专利总数</div>
            <div class="total-grid-column">
              <div class="total-number">{{ patentTotal }}</div>
              <div class="total-unit">个</div>
            </div>
          </div>
        </div>
      </div>
      <div class="grid-box">
        <div class="industry-list">
          <div class="up-chain-label">
            <div class="chain-label-text">
              <div class="chain-text">上游产业</div>
            </div>
            <div class="industry-container">
              <div class="chain-list-button" v-for="(item, index) in upButtonNames" :key="item.id">
                <el-button color="#2358b4" size="large">{{ item.name }}</el-button>
              </div>
            </div>
          </div>
          <div class="mid-chain-label">
            <div class="chain-label-text">
              <div class="chain-text">中游产业</div>
            </div>
            <div class="industry-container">
              <div class="chain-list-button" v-for="(item, index) in midButtonNames" :key="item.id">
                <el-button color="#2358b4" size="large">{{ item.name }}</el-button>
              </div>
            </div>
          </div>
          <div class="down-chain-label">
            <div class="chain-label-text">
              <div class="chain-text">下游产业</div>
            </div>
            <div class="industry-container">
              <div class="chain-list-button" v-for="(item, index) in downButtonNames" :key="item.id">
                <el-button color="#2358b4" size="large">{{ item.name }}</el-button>
              </div>
            </div>
          </div>
        </div>


        <div class="recommend">
          <div class="recommend-header">
            <div class="recommend-title">龙头企业推荐</div>
          </div>
          <div class="recommend-table">
            <el-table size="small" height="32vh" :data="leadingEnterprisesTableData"
                      :row-class-name="tableRowClassName">
              <el-table-column width="40vh" prop="rank" label="排名" />
              <el-table-column width="100vh" prop="name" label="企业名"/>
              <el-table-column width="130vh" prop="industry" label="相关产业"/>
              <el-table-column width="80vh" prop="value" label="市值(亿元)"/>
            </el-table>
          </div>
          <div class="recommend-rank-header">
            <div class="recommend-rank-title">企业市值排名列表</div>
          </div>
          <div class="recommend-rank-table">
            <el-table size="small" height="32vh" :data="valueRankTableData" :row-class-name="tableRowClassName" @cell-click="handleRowClick">
              <el-table-column width="40vh" prop="rank" label="排名"/>
              <el-table-column width="100vh" prop="name" label="企业名"/>
              <el-table-column width="130vh" prop="industry" label="相关产业"/>
              <el-table-column width="80vh" prop="value" label="市值(亿元)"/>
            </el-table>
          </div>
        </div>
      </div>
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

.layout {
  display: grid;
  grid-template-rows: 8vh 75vh;
  grid-row-gap: 2vh;
}

.main {
  display: grid;
  width: 100%;
  grid-template-columns: 25% 30%;
  grid-column-gap: 12%;
}


.main-option {
  margin-left: 10vh;
}

.total {
  margin-left: 5vh;
  display: grid;
  grid-template-columns: 12vh 12vh 12vh;
  color: white;
}

.total-grid {
  margin-top: 2vh;
  width: 25vh;
  height: 5vh;
  display: grid;
  grid-template-rows: 2vh 3vh;
}

.total-title {
  font-size: 1.5vh;
}

.total-grid-column {
  font-size: 3vh;
  display: grid;
  /* 第一列自适应，第二列占据剩余空间 */
  grid-template-columns: minmax(min-content, max-content) 1fr;
  grid-column-gap: 0.5vh;
}

.total-number {
  width: fit-content;
  text-align: center;
  font-family: NUMBER;
  margin-top: 1vh;
  color: #3cdcd2;
}

.total-unit {
  margin-top: 2vh;
  font-size: 1vh;
  color: #3cdcd2;
}

.grid-box {
  display: grid;
  grid-column-gap: 1%;
  grid-template-columns: 74% 25%;

}

.industry-list {
  background-color: rgba(0, 0, 0, 0.2);
  margin-left: 1vh;
  display: grid;
  grid-template-columns: 32% 32% 32%;
  grid-column-gap: 1%;
  border-radius: 12px;
}

.up-chain-label, .mid-chain-label, .down-chain-label {
  margin-left: 2vh;
  margin-top: 1vh;
  height: 74vh;
  border-radius: 12px 12px 0px 0px;
  display: grid;
  grid-template-rows: 10vh 64vh;
}

.chain-label-text {
  background-color: rgba(2, 101, 203, 0.8);
  border-radius: 12px;
  font-size: 2.5vh;
  color: white;
  text-align: center;
  display: flex;
  align-items: center; /* 垂直居中 */
  justify-content: center; /*水平居中*/
}

.industry-container {
  margin-left: 1vh;
  margin-top: 1vh;
  display: flex;
  flex-wrap: wrap;
  align-items: flex-start;
  align-content: flex-start;
  max-height: 62vh; /* 设置最大高度 */
  overflow: auto;
}

/* 自定义滚动条的样式 */
.industry-container::-webkit-scrollbar {
  width: 0.8vh;
}

.industry-container::-webkit-scrollbar-thumb {
  background: #888;
  border-radius: 5px;
}

.industry-container::-webkit-scrollbar-thumb:hover {
  background: rgba(255, 255, 255, 0.6);
}

.chain-list-button {
  margin-right: 1vh;
  margin-left: 1vh;
  margin-top: 1.5vh;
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
  --el-table-expanded-cell-bg-color: transparent;
}

/* // 表格斑马自定义颜色 */
::v-deep .el-table__row.warning-row {
  background: rgba(19, 56, 100, 0.8);
}

.recommend {
  display: grid;
  /*对应表单大小*/
  grid-template-rows: 5vh 32vh 6vh 32vh;
  background-color: rgba(0, 0, 0, 0.2);
  border-radius: 12px;
  margin-right: 1vh;
}

.recommend-title, .recommend-rank-title {
  margin-left: 6vh;
  font-size: 1.8vh;
  color: rgba(255, 255, 255, 0.8);
  font-weight: bold;
}

.recommend-title {
  margin-top: 2vh;
}

.recommend-rank-title {
  margin-top: 3vh;
}

.recommend-table, .recommend-rank-table {
  width: 40vh;
  margin: 0vh auto;
}

</style>