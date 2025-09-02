<template> 
  <ps-header>
    </ps-header>
    <div id="app">
    <router-view />
     </div>
    <psFooter>
    </psFooter>
 
  
  
</template>

<script>
import psHeader from './components/ps-header.vue';
import psFooter from './components/ps-footer.vue';
import './assets/styles/style.css';

export default {
  name: 'app',
  components: {
    psHeader,
    psFooter,
  },
  props: {},
  data() {
    return {
    }
  },
  mounted() {},
  methods: {}
}
</script>

<style>
#app {
  font-family: Avenir, Helvetica, Arial, sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
  color: #2c3e50;
  width: auto;
  box-sizing: border-box;
  background-color: var(--bg-color);
  overflow-x: hidden;
}

nav {
  padding: 30px;
}

nav a {
  font-weight: bold;
  color: #2c3e50;
}

nav a.router-link-exact-active {
  color: #42b983;
}
</style>
