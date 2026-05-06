<template>
  <div style="color: #666;">
    <el-card>
      您好！{{ user.nickname }}，祝您今天过得愉快！
    </el-card>
  </div>
</template>

<script>
export default {
  name: "Home",
  data() {
    return {
      user: localStorage.getItem("user") ? JSON.parse(localStorage.getItem("user")) : {}
    }
  }
}
</script>
