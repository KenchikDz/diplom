<template>
    <div class="ps-parallax">
      <div class="parallax-content">
        <h1>Портал в Японию</h1>
      </div>
    </div>
</template>

<script>
export default {
  name: 'ps-parallax',
  components: {},
  props: {},
  data() {
    return {}
  },
  mounted() {},
  methods: {
  }
}
</script>

<style lang="css" scoped>
.ps-parallax {
  background: url('../assets/images/bg-image.jpg');
  background-attachment: fixed;
  height: 100vh;
  background-repeat: no-repeat;
  background-size: cover;
}

.parallax-content {
  display: flex;
  height: 100%;
  width: 100%;
  align-items: center;
  justify-content: center;
  color: var(--main-font-color);
}

</style>
