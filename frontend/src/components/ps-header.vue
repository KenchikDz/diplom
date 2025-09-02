<template>
  <div class="ps-header">
    <div class="logo-contain">
      <router-link to="/">
      <img src="../assets/images/logo.svg" alt="logo" srcset="">
    </router-link>
    </div>
    <div class="menu-contain">
      <div class="finder-contain">
        <psSearch></psSearch>
      </div>
      <div class="links-contain">
        <router-link to="/">Главная</router-link>
        <router-link to="/Catalog">Каталог</router-link>
        <router-link to="/Auth" v-if="!user">Вход</router-link>
        <router-link to="/Register" v-if="!user">Регистрация</router-link>
        <router-link to="/Profile" v-if="user">Профиль: {{ user.Name }}</router-link>
        <router-link to="/Auth" v-if="user" @click="handleClick">Выйти</router-link>
      </div>
    </div>
  </div>
</template>

<script>
import psSearch from './ps-search.vue';
import '../assets/styles/style.css';
import { mapGetters } from 'vuex';

export default {
  name: 'ps-header',
  components: {
    psSearch,
  },
  props: {
  },
  data() {
    return {}
  },
  mounted() {},
  methods: {
    handleClick() {
      this.$store.dispatch('user', null);
    }
  },
  computed: {
    ...mapGetters(['user'])
  }
}
</script>

<style lang="css">

.ps-header {
  font-family: 'MidpointPro';
  height: 15vh;
  display: flex;
  justify-content: space-between;
  background-color: var(--head-color);
  padding: 10px;
  align-items: center;
  color: var(--main-font-color);
  position: relative;
  z-index: 1000;
  width: 100%;
}

.logo-contain {
  width: 20%;
  display: flex;
  align-items: center;
  justify-content: center;
}

.logo-contain img {
  width: 6vw;
  height: 10vh;
}

.menu-contain {
  display: flex;
  justify-content: space-between;
  width: 62.1%;
  margin-right: 20px; 
}

.links-contain {
  display: flex;
  align-items: center;
  
}

.links-contain * {
  margin: 10px;
}

.links-contain a {
  position: relative;
}

.links-contain a::before {
  content: '';
  position: absolute;
  bottom: 0;
  right: 0;
  width: 0;
  height: 2px;
  background-color: var(--all-buttons-color);
  transition: all 0.5s ease;
}

@media (hover: hover) {
  .links-contain a:hover::before{
    left: 0;
    right: auto;
    width: 100%;
  }
}


</style>
