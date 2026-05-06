<template>
  <div>
    <div>
      <el-carousel height="400px" :interval="10000">
        <el-carousel-item v-for="item in lun" :key="item.id">
          <a :href="item.link" target="_blank"><img :src="item.img" alt="" style="width: 100%"></a>
        </el-carousel-item>
      </el-carousel>
    </div>

    <div style="margin: 10px 0">
      <div style="margin: 20px 0; color: red; font-size: 20px; font-weight: bold; text-align: center">-- 推荐鲜花 --</div>
      <el-row :gutter="10" style="min-height: 280px">
        <el-col :span="6" v-for="item in recommend" :key="item.id" style="margin-bottom: 10px">
          <div style="background-color: white; padding: 10px; cursor: pointer" @click="$router.push('/front/detail?id=' + item.id)">
            <img :src="item.img" alt="" style="width: 100%; height: 200px; overflow: hidden; border-radius: 10px">
            <div style="color: #666; margin: 10px 0" class="line1">{{ item.name }}</div>
            <div style="margin: 10px 0; display: flex">
              <div style="color: red; font-size: 14px; flex: 2; font-weight: bold">
                <span>￥{{ item.price }}/{{ item.unit }}</span>
                <el-tag type="danger" style="margin-left: 5px" v-if="item.recommend">推荐</el-tag>
              </div>
              <div style="flex: 1; font-size: 14px; color: #666">
                <img src="@/assets/点赞.png" style="width: 16px" alt=""><span style="position: relative; top: -2px">{{ item.praiseCount }}</span>
                <img src="@/assets/收藏.png" style="width: 16px; margin-left: 5px" alt=""><span style="position: relative; top: -2px">{{ item.collectCount }}</span>
              </div>
            </div>
          </div>
        </el-col>
      </el-row>
      <div style="padding: 10px 0; background-color: white">
        <el-pagination
            background
            @size-change="handleSizeChange"
            @current-change="handleCurrentChange"
            :current-page="pageNum"
            :page-sizes="[4, 8, 12]"
            :page-size="pageSize"
            layout="total, prev, pager, next"
            :total="total">
        </el-pagination>
      </div>
    </div>

    <div style="margin: 10px 0">
      <div style="margin: 20px 0; border-bottom: 1px solid #ddd; padding-bottom: 10px">
        <el-button v-for="item in categories" :key="item.id" :class="{'active': item.name === active}" @click="load(item.name)">{{ item.name }}</el-button>
      </div>
      <el-row :gutter="10" style="min-height: 280px">
        <el-col :span="6" v-for="item in goods" :key="item.id" style="margin-bottom: 10px">
          <div style="background-color: white; padding: 10px; cursor: pointer" @click="$router.push('/front/detail?id=' + item.id)">
            <img :src="item.img" alt="" style="width: 100%; height: 200px; overflow: hidden; border-radius: 10px">
            <div style="color: #666; margin: 10px 0" class="line1">{{ item.name }}</div>
            <div style="margin: 10px 0; display: flex">
              <div style="color: red; font-size: 14px; flex: 2; font-weight: bold">
                <span>￥{{ item.price }}/{{ item.unit }}</span>
                <el-tag type="danger" style="margin-left: 5px" v-if="item.recommend">推荐</el-tag>
              </div>
              <div style="flex: 1; font-size: 14px; color: #666">
                <img src="@/assets/点赞.png" style="width: 16px" alt=""><span style="position: relative; top: -2px">{{ item.praiseCount }}</span>
                <img src="@/assets/收藏.png" style="width: 16px; margin-left: 5px" alt=""><span style="position: relative; top: -2px">{{ item.collectCount }}</span>
              </div>
            </div>
          </div>
        </el-col>
      </el-row>
      <div style="padding: 10px 0; background-color: white">
        <el-pagination
            background
            @size-change="handleSizeChange"
            @current-change="handleCurrentChange"
            :current-page="pageNum"
            :page-sizes="[4, 8, 12]"
            :page-size="pageSize"
            layout="total, prev, pager, next"
            :total="total">
        </el-pagination>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: "FrontHome",
  data() {
    return {
      lun: [],
      files: [],
      goods: [],
      recommend: [],
      categories: [],
      pageNum: 1,
      pageSize: 8,
      total: 0,
      name: '',
      active: ''
    }
  },
  created() {
    this.load()
    this.request.get("/lun").then(res => {
      this.lun = res.data
    })
    this.request.get("/category").then(res => {
      this.categories = res.data
      this.load(this.categories[0].name)
    })
    this.request.get("/goods").then(res => {
      this.recommend = res.data.filter(v => v.recommend)
    })
  },
  methods: {
    load(category) {
      this.active = category
      this.request.get("/goods/page", {
        params: {
          pageNum: this.pageNum,
          pageSize: this.pageSize,
          name: this.name,
          category: category
        }
      }).then(res => {
        this.goods = res.data.records
        this.total = res.data.total
      })
    },
    handleSizeChange(pageSize) {
      this.pageSize = pageSize
      this.load(this.active)
    },
    handleCurrentChange(pageNum) {
      this.pageNum = pageNum
      this.load(this.active)
    },
  }
}
</script>

<style>
.line1 {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}
.active {
  color: white;
  background-color: #1E90FF;
}
</style>
