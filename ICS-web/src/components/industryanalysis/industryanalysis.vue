<script setup>
  import Header from '../header/header.vue'
  import {ref} from 'vue'
  import Doughnutcharts from "../../echarts/doughnutcharts.vue";

  // 设置斑马线
  const tableRowClassName = ({row, rowIndex}) => {
    if (rowIndex % 2 == 0) {
      return "";
    } else {
      return "warning-row";
    }
  };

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

  const topIndustry = ref([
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
    {id: 7, name: '医疗耗材'},
    {id: 1, name: 'xxx上游测试xxx'},
    {id: 2, name: '生物药'},
    {id: 3, name: '中医药'},
    {id: 4, name: '化学原料及制剂'},
    {id: 5, name: '医疗设备'},
    {id: 6, name: '体外诊断'},
    {id: 7, name: '医疗耗材'},
  ]);
  function getIndustry(chain){
    console.log(chain)

  }
</script>

<template>

  <div class="analysis-container">

    <Header :visible="true" >
      <ChainSelector @chain-change="getIndustry">
      </ChainSelector>
      产业链智能分析
    </Header>
    <div class="analysis-docker">
      <div class="analysis-left">
        <div class="chain-docker">
            <div class="chain-part">
              上游
            </div>
          <div class="industry-container">
            <div class="industry-docker">
            <div class="industry-option" v-for="(item, index) in topIndustry" :key="item.id">
              <el-button color="#2358b4" size="large">{{ item.name }}</el-button>
            </div>
          </div>
          </div>
        </div>
        <div class="chain-docker">
          <div class="chain-part">
              中游
          </div>
          <div class="industry-container">
            <div class="industry-docker">
              <div class="industry-option" v-for="(item, index) in topIndustry" :key="item.id">
                <el-button color="#2358b4" size="large">{{ item.name }}</el-button>
              </div>
            </div>
          </div>
        </div>
        <div class="chain-docker">
          <div class="chain-part">
              下游
          </div>
          <div class="industry-container">
            <div class="industry-docker">
              <div class="industry-option" v-for="(item, index) in topIndustry" :key="item.id">
                <el-button color="#2358b4" size="large">{{ item.name }}</el-button>
              </div>
            </div>
          </div>
        </div>
      </div>
      <div class="analysis-mid">
        <div class="mid-container"></div>
        <div class="mid-container bi-area">
          <div class="mid-mid">
              <doughnutcharts>

              </doughnutcharts>
          </div>
          <div class="recommend-grid">
            <div class="recommend-header">
              <div class="recommend-title">重点招商企业推荐</div>
            </div>
            <div class="table-container">
              <el-table size="small"  height="100%" :data="leadingEnterprisesTableData"
                        :row-class-name="tableRowClassName">
                <el-table-column  prop="rank" label="排名" />
                <el-table-column  prop="name" label="企业名"/>
                <el-table-column  prop="industry" label="相关产业"/>
                <el-table-column  prop="value" label="市值(亿元)"/>
              </el-table>
            </div>
          </div>
        </div>
        <div class="mid-container bi-area" >
          <div class="recommend-grid">
            <div class="recommend-header">
              <div class="recommend-title">重点招商企业推荐</div>
            </div>
            <div class="table-container">
              <el-table size="small"  height="100%" :data="leadingEnterprisesTableData"
                        :row-class-name="tableRowClassName">
                <el-table-column  prop="rank" label="排名" />
                <el-table-column  prop="name" label="企业名"/>
                <el-table-column  prop="industry" label="相关产业"/>
                <el-table-column  prop="value" label="市值(亿元)"/>
              </el-table>
          </div>
        </div>
        <div class="recommend-grid">
          <div class="recommend-header">
            <div class="recommend-title">重点招商企业推荐</div>
          </div>
          <div class="table-container">
            <el-table size="small"  height="100%" :data="leadingEnterprisesTableData"
                      :row-class-name="tableRowClassName">
              <el-table-column  prop="rank" label="排名" />
              <el-table-column  prop="name" label="企业名"/>
              <el-table-column  prop="industry" label="相关产业"/>
              <el-table-column  prop="value" label="市值(亿元)"/>
            </el-table>
          </div>
        </div>
      </div>
      <div class="analysis-right"></div>
    </div>
  </div>
  </div>
</template>

<style scoped>

.analysis-container{
  background-image: url("../../assets/industryanalysis/bg.jpg");
  background-repeat: no-repeat;
  background-size: cover;
  width: 100%;
  height: 100vh;
}

.analysis-docker{
  width: 100%;
  height: 88vh;
  //overflow: hidden;
  display: grid;
  grid-template-columns: 25% 50% 25%;
}
.analysis-left{
  display: grid;
  height: inherit;
  grid-template-rows:  33.33% 33.33% 33.33%;
}
.chain-docker{
  display: flex;
  flex-direction: column;
  margin-left: 20px;
  margin-top: 8px;
}
.chain-part{
  border-radius: 12px;
  width: fit-content;
  height: fit-content;
  color: white;
  font-size: 16px;
  font-weight: bold;
  padding: 20px 40px;
  margin-bottom: 20px;
  background-color: rgba(2, 101, 203, 0.8);
}
.analysis-mid{
  height: inherit;
  display: grid;
  grid-template-rows: 33.33% 33.33% 33.33%;

}
.industry-container{
  overflow: auto;
}
/* 自定义滚动条的样式 */
.industry-container::-webkit-scrollbar {
  width: 0.8vh;
}

.industry-container::-webkit-scrollbar-thumb{
  background: #888;
  border-radius: 5px;
}

.industry-container::-webkit-scrollbar-thumb:hover {
  background: rgba(255, 255, 255, 0.6);
}
.industry-docker{
  display: flex;
  flex-wrap: wrap;
  align-items: flex-start;
  align-content: flex-start;
}
.industry-option{
  margin-bottom: 10px ;
  margin-right: 10px;
}
.mid-container{
  border:1px solid white;
  height: 100%;
}
.bi-area{
  display: grid;
  grid-template-columns: 50% 50%;
}
.recommend-grid{
  background-color: black;
  width: 100%;
  height: 100%;
  border: 1px solid white;
  display: flex;
  flex-direction: column;
}
.recommend-title{
  font-size: 1.8vh;
  color: rgba(255, 255, 255, 0.8);
  font-weight: bold;
}
.table-container{
  position: relative;
  width: 100%;
  height: 100%;
}

.el-table {
  position: absolute;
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
:deep(.el-table__row.warning-row) {
  background: rgba(19, 56, 100, 0.8);
}

</style>