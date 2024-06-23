<script setup>
import {ref} from "vue";
import {Menu as IconMenu, Setting,} from '@element-plus/icons-vue';

// const handleOpen = (key, keyPath) => {
//   console.log(key, keyPath);
// };
//
// const handleClose = (key, keyPath) => {
//   console.log(key, keyPath);
// };

const activeContent = ref('用户管理'); // 默认显示的内容

const showContent = (content) => {
  activeContent.value = content;
};

const queryInput = ref('');

import {computed} from 'vue';

const search = ref('');

const tableData = [
  {
    date: '2016-05-03',
    name: 'Tom',
    address: 'No. 189, Grove St, Los Angeles',
  },
  {
    date: '2016-05-02',
    name: 'John',
    address: 'No. 189, Grove St, Los Angeles',
  },
  {
    date: '2016-05-04',
    name: 'Morgan',
    address: 'No. 189, Grove St, Los Angeles',
  },
  {
    date: '2016-05-01',
    name: 'Jessy',
    address: 'No. 189, Grove St, Los Angeles',
  },
  {
    date: '2016-05-01',
    name: 'Jessy',
    address: 'No. 189, Grove St, Los Angeles',
  },
  {
    date: '2016-05-01',
    name: 'Jessy',
    address: 'No. 189, Grove St, Los Angeles',
  },
  {
    date: 'xxxxxxxxxxxxx',
    name: 'Jessy',
    address: 'No. 189, Grove St, Los Angeles',
  },
  {
    date: '2016-05-01',
    name: 'Jessy',
    address: 'No. 189, Grove St, Los Angeles',
  },
  {
    date: '2016-05-01',
    name: 'Jessy',
    address: 'No. 189, Grove St, Los Angeles',
  },
  {
    date: '2016-05-01',
    name: 'Jessy',
    address: 'No. 189, Grove St, Los Angeles',
  },
  {
    date: '2016-05-01',
    name: 'Jessy',
    address: 'No. 189, Grove St, Los Angeles',
  },
  {
    date: '2016-05-01',
    name: 'Jessy',
    address: 'No. 189, Grove St, Los Angeles',
  },
  {
    date: '2016-05-01',
    name: 'Jessy',
    address: 'No. 189, Grove St, Los Angeles',
  },
  {
    date: '2016-05-01',
    name: 'Jessy',
    address: 'No. 189, Grove St, Los Angeles',
  },
  {
    date: '2016-05-01',
    name: 'Jessy',
    address: 'No. 189, Grove St, Los Angeles',
  },
];

const filterTableData = computed(() =>
    tableData.filter((data) =>
        !search.value || data.name.toLowerCase().includes(search.value.toLowerCase())
    )
);

const handleEdit = (index, row) => {
  console.log(index, row);
};

const handleDelete = (index, row) => {
  console.log(index, row);
};

</script>

<template>
  <div class="full-screen-background">
    <Header :visible=false>
      后台管理
    </Header>
    <el-row style="margin-top: 5vh" class="tac">
      <el-col :span="5" class="content">
        <el-menu class="el-menu-vertical-demo">
          <div class="menu-config">
            <el-menu-item style="height: 10vh;justify-content: center;" index="1" @click="showContent('用户管理')">
              <el-icon color="menu-icon">
                <icon-menu/>
              </el-icon>
              <span>用户管理</span>
            </el-menu-item>

            <el-menu-item style="height: 10vh;justify-content: center" index="2" @click="showContent('企业管理')">
              <el-icon>
                <setting/>
              </el-icon>
              <span>企业管理</span>
            </el-menu-item>
          </div>
        </el-menu>
      </el-col>
      <el-col :span="19">
        <div v-if="activeContent === '用户管理'">
          <div class="right-content">
            <div class="table-background">
              <el-table :data="filterTableData" size="large" style="margin-left: 2vh; width:98%;height:72vh">
                <el-table-column width="200%" label="用户ID" prop="date"/>
                <el-table-column width="auto" label="用户名" prop="name"/>
                <el-table-column label="手机号" prop="name"/>
                <el-table-column label="邮箱" prop="name"/>
                <el-table-column label="角色" prop="name"/>
                <el-table-column label="权限到期时间" prop="name"/>
                <el-table-column align="right">
                  <template #header>
                    <el-button style="width: 15vh" color="#169bd4" size="large">添加</el-button>
                  </template>
                  <template #default="scope">
                    <el-button
                        size="large"
                        @click="handleEdit(scope.$index, scope.row)"
                    >
                      编辑
                    </el-button>
                    <el-button
                        size="large"
                        type="danger"
                        @click="handleDelete(scope.$index, scope.row)"
                    >
                      删除
                    </el-button>
                  </template>
                </el-table-column>
              </el-table>
            </div>
            <div class="pagination">
              <el-pagination layout="prev, pager, next"  :total="1000"/>

            </div>
          </div>
        </div>
        <div v-else-if="activeContent === '企业管理'">
          <!-- 用户管理的内容 -->
          <p>这里是企业管理页面</p>
        </div>
      </el-col>
    </el-row>

  </div>
</template>

<style scoped>
.full-screen-background {
  background-image: url('../../assets/management/background.jpg');
  background-size: cover;
  background-repeat: no-repeat;
  background-position: center;
  width: 100%;
  height: 100vh;
  align-items: center;
  justify-content: center;
}

.content {
  background-color: #888888;
  height: 80vh;
}

.el-menu-vertical-demo {
  width: 30vh;
  margin-left: 5.5vh;
  height: 80%;
  border-radius: 12px;
}

.right-content {
  margin-right: 1vh;
  height: 75vh;
  //background-color: red;
  //background-color: rgba(255, 255, 255, 0.2);

}

.el-table {
  //--el-table-border-color: transparent;
  //--el-table-border: none;
  --el-table-text-color: rgba(255, 255, 255, 1);
  --el-table-header-text-color: rgba(255, 255, 255, 1);
  --el-table-row-hover-bg-color: rgba(255, 255, 255, 0.1);
  --el-table-current-row-bg-color: transparent;
  --el-table-header-bg-color: transparent;
  --el-table-bg-color: transparent;
  --el-table-tr-bg-color: rgba(0, 0, 0, 0);
  //--el-table-expanded-cell-bg-color: transparent;
}

.table-background {
  background-color: rgba(0, 0, 0, 0.2);
}

.pagination {
  height: 5vh;
  background-color: red;
}
</style>