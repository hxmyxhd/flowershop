<template>

  <div>
    <div style="display: flex; margin: 10px 0">
      <div style="width: 40%; ">
        <img :src="goods.img" style="width: 100%;"></img>
      </div>
      <div style="margin-left: 10px; flex: 1">
        <el-card>
          <el-form label-width="100px">
            <el-form-item label="商品名称">{{ goods.name }}</el-form-item>
            <el-form-item label="商品编码"><span>{{ goods.code }}</span></el-form-item>
            <el-form-item label="商品描述">{{ goods.descpription }}</el-form-item>
            <el-form-item label="商品价格"><span style="color: red">￥{{ goods.price }}/{{ goods.unit }}</span></el-form-item>
            <el-form-item label="商品库存"><span>{{ goods.nums }}</span></el-form-item>
            <el-form-item label="商品日期"><span>{{ goods.date }}</span></el-form-item>

            <div>
              <el-input-number :value="1" size="medium" style="width: 150px; margin-left: 30px" v-model="buyNum"></el-input-number>
              <el-button style="background: red; font-size: 16px; color: white; padding: 10px; margin-left: 5px" @click="addCart">加入购物车</el-button>
            </div>

            <div style="margin-top: 20px; font-size: 12px; color: #888; margin-left: 30px">
              温馨提示
              <div>·支持7天无理由退货·谨防产品安全隐患，产品做好保护措施，日常置于儿童无法触及处。</div>
            </div>

            <div style="margin: 10px 30px">
              <span style=" cursor: pointer">
                <img src="@/assets/点赞.png" alt="" style="width: 30px" v-if="!goods.hasPraise" @click="praise">
                <img src="@/assets/点赞-active.png" alt="" style="width: 30px" v-else @click="praise">
                <span style="position: relative; top: -8px; color: #666"  v-if="!goods.hasPraise">{{ goods.praiseCount }}</span>
                <span style="position: relative; top: -8px; color: red" v-else>{{ goods.praiseCount }}</span>
              </span>
              <span style="margin-left: 10px; cursor: pointer">
                <img src="@/assets/收藏.png" alt="" style="width: 30px" v-if="!goods.hasCollect" @click="collect">
                <img src="@/assets/收藏 -active.png" alt="" style="width: 30px" v-else @click="collect">
                <span style="position: relative; top: -8px; color: #666" v-if="!goods.hasCollect">{{ goods.collectCount }}</span>
                 <span style="position: relative; top: -8px; color: red" v-else>{{ goods.collectCount }}</span>
              </span>
            </div>
          </el-form>
        </el-card>
      </div>
    </div>

    <div style="margin: 10px 0">
      <el-card>
        <div style="margin: 10px 0; font-size: 18px; border-bottom: 1px solid #ccc; padding-bottom: 10px">商品评价</div>
        <div v-for="item in comments" :key="item.id" style="padding: 10px 0; border-bottom: 1px solid #eee">
          <div style="display: flex; align-items: center">
            <img style="width: 30px; height: 30px; border-radius: 50%" :src="item.avatar" />
            <div style="flex: 1; ">
              <span style="margin-left: 5px">{{ item.user }}</span>
              <span style="margin-left: 20px; color: #666; font-size: 14px">{{ item.comment }}</span>
            </div>
          </div>
        </div>
      </el-card>
    </div>
  </div>
</template>

<script>

  export default {
    name: "Detail",
    data() {
      let goodsId = this.$route.query.id
      return {
        user: localStorage.getItem("user") ? JSON.parse(localStorage.getItem("user")) : {},
        goods: {},
        goodsId: goodsId,
        buyNum: 1,
        comments: []
      }
    },
    created() {
      this.load()
    },
    methods: {
      load() {
        this.request.get('/goods/' + this.goodsId).then(res => this.goods = res.data)

        this.request.get('/orderItem/comment/' + this.goodsId).then(res => this.comments = res.data)
      },
      praise() {
        this.request.post('/praise', {goodsid: this.goodsId }).then(res => {
          this.$message.success('操作成功')
          this.load()
        })
      },
      collect() {
        this.request.post('/collect', {goodsid: this.goodsId, name: this.goods.name, img: this.goods.img }).then(res => {
          this.$message.success('操作成功')
          this.load()
        })
      },
      addCart() {
        this.request.post('/cart', { goodsId: this.goodsId, num: this.buyNum, userid:this.user.id }).then(res => {
          if (res.code === '200') {
            this.$message.success('加入购物车成功')
          } else {
            this.$message.error(res.msg)
          }
        })
      }
    }
  }
</script>

<style scoped>

</style>