import { createApp } from 'vue'
import App from './App.vue'
import router from './router'
import store from './store'
import './assets/styles/style.css'
import VueMask from 'vue-the-mask';
createApp(App).use(store).use(router).use(VueMask).mount('#app')