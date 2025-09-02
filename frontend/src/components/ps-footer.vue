<template>
  <div class="ps-footer">
    <div class="footer-logo-contain">
      <router-link to="/">
        <img src="../assets/images/logo.svg" alt="logo" srcset="">
      </router-link>
    </div>
    <div class="footer-contacts-contain">
      <p>Контактная информация: +7 999 999 99 99</p>
      <p>Адрес: ул. Богдана-Хмельницкого, д. 14</p>
      <p>Электронная почта: forSushi@exmple.ru</p>
    </div>
  </div>
</template>

<script>
export default {
  name: 'ps-footer',
  components: {},
  props: {},
  data() {
    return {}
  },
  mounted() {},
  methods: {}
}
</script>

<style lang="css">
.ps-footer {
  font-family: 'MidpointPro';
  background-color: var(--head-color);
  color: var(--main-font-color);
  padding: 10px;
  text-align: center;
  position: static;
  bottom: 0;
  width: 100%;
  right: 0;
}

.footer-logo-contain {
  width: 20%;
  margin: 0 auto;
  display: flex;
  align-items: center;
  justify-content: center;
}

.footer-logo-contain img {
  width: 6vw;
}

.footer-contacts-contain {
  width: 80%;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  margin: 20px auto;
}

.footer-contacts-contain p {
  margin: 5px 0;
}

</style>
