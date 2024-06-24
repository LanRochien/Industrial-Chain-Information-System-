<script setup>
  import Header from '../header/header.vue'
  import {ref ,watch} from 'vue'
  import doughnut from '../../echarts/doughnutcharts.vue'
  import {chainName,part} from "../selector/index.js";
  import PartSelector from "../selector/partselector.vue";
  import regpolar from '../../echarts/regenterprisepolar.vue'
  import performancebar from '../../echarts/performancebar.vue'
  import patentbar from '../../echarts/patentbar.vue'



  const highIndustries=ref(['abc','123','阿里巴巴','abc','123','阿里巴巴','abc','123','阿里巴巴','abc','123','阿里巴巴','abc','123','阿里巴巴','abc','123','阿里巴巴','abc','123','阿里巴巴','abc','123','阿里巴巴','abc','123','阿里巴巴',])
  const middleIndustries=ref(['abc','123','阿里巴巴',])
  const lowIndustries=ref()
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
  watch(chainName,getIndustry)
  watch(part,getEnterprise)
  function getIndustry(chain){
    chainName.value=chain
    console.log(chainName)

  }
  function getEnterprise(part){
    console.log(part)
  }
</script>

<template>

  <div class="analysis-container">

    <Header :visible="true" >
      <ChainSelector >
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
        <div class="mid-container">
          <div class="mid-top">
            <div class="side">
              <div class="evaluate">强</div>
              <div class="evaluate">中</div>
              <div class="evaluate">弱</div>
            </div>
            <div class="industry-set">
              <div class="evaindustry-docker">
                <div class="industry-list" v-for="name in highIndustries">
                      {{name}}
                </div>
              </div>
              <div class="evaindustry-docker">
                <div class="industry-list" v-for="name in middleIndustries">
                  {{name}}
                </div>
              </div>
              <div class="evaindustry-docker">
                <div class="industry-list" v-for="name in lowIndustries">
                  {{name}}
                </div>
              </div>
            </div>
          </div>
        </div>
        <div class="mid-container bi-area">
          <div class="mid-mid">
              <doughnut>

              </doughnut>
          </div>
          <div class="recommend-grid">
            <div class="recommend-header">
              <div class="recommend-title">本地{{chainName}}企业名单</div>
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
              <div class="recommend-title">重点招商推荐企业</div>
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
            <div class="recommend-title">产业链划分推荐企业</div>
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

    </div>
      <div class="analysis-right">
        <div class="right-container">

          <PartSelector>

          </PartSelector>
            <regpolar>

            </regpolar>
        </div>
        <div class="right-container">
            <performancebar>

            </performancebar>
        </div>
        <div class="right-container">
          <patentbar>

          </patentbar>
        </div>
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
  display: grid;
  grid-template-columns: 25% 50% 25%;
  padding: 0 10px;
}

.chain-docker{
  display: flex;
  flex-direction: column;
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
.analysis-left,.analysis-mid,.analysis-right{
  height: inherit;
  display: grid;
  grid-template-rows: 33.33% 33.33% 33.33%;

}
.industry-container{
  overflow: auto;
}
/* 自定义滚动条的样式 */
.industry-container::-webkit-scrollbar ,.evaindustry-docker::-webkit-scrollbar{
  width: 0.8vh;
}

.industry-container::-webkit-scrollbar-thumb,.evaindustry-docker::-webkit-scrollbar-thumb{
  background: #888;
  border-radius: 5px;
}

.industry-container::-webkit-scrollbar-thumb:hover,.evaindustry-docker::-webkit-scrollbar-thumb:hover {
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
.mid-container ,.right-container{
  width: 100%;
  height: 100%;
}
.mid-top{
  width: 100%;
  height: 100%;
  display: flex;
}
.side{
  margin-left: 20px;
  color: white;
  font-size: 4vh;
  width: fit-content;
  height: 100%;
  display: grid;
  grid-template-rows: 33.33% 33.33% 33.33%;
}

.evaluate{
  margin-top: 5px;
  margin-bottom: 5px;
  aspect-ratio:1/1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  background-position: center;
  background-repeat: no-repeat;
  background-size: 100% 100%;
}

.evaluate:nth-child(1){
  background-image: url("../../assets/industryanalysis/high.svg");
}
.evaluate:nth-child(2){
  background-image: url("../../assets/industryanalysis/mid.svg");
}
.evaluate:nth-child(3){
  background-image: url("../../assets/industryanalysis/low.svg");
}
.industry-set{
  flex-grow: 1;
  display: flex;
  flex-direction: column;

}
.evaindustry-docker{
  background: rgba(12, 35, 70, 0.4);
  margin-left: 3vh;
  margin-top: 0.5vh;
  margin-bottom: 0.5vh;
  width: 90%;
  height: 100%;
  display: flex;
  flex-flow: wrap;
  overflow: auto;

}
.industry-list{
  height: fit-content;
  color: white;
  font-size: 2vh;
  font-weight: normal;
  margin: 5px 5px;
}
.right-container{
  position: relative;
}

.bi-area{
  display: grid;
  grid-template-columns: 50% 50%;
}
.recommend-grid{
  position: relative;
  width: 100%;
  height: 100%;

  display: flex;
  flex-direction: column;
}
.recommend-title{
  margin: 5px 5px;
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