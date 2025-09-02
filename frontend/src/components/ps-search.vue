<template>
  <div class="ps-search">
      <input type="search" placeholder="Введите сюда название продукта" v-model="searchValue">
      <div class="search-items" v-show="searchValue">
        <psSearchItem 
        v-for="(product, id) in getSearch" :key="id" :product="product"
        />
      </div>
      <div class="search-items" v-show="!getSearch.length">
        <p>Ничего не найдено</p>
      </div>
  </div>
</template>

<script>
import axios from 'axios';
import psSearchItem from './ps-search-item.vue';

export default {
  name: 'ps-search',
  components: {
    psSearchItem
  },
  props: {},
  data() {
    return {
      searchValue: '',
      products: [],
      isShowed: true,
      isShowedNone: false
    }
  },
  async mounted() {
    await axios.get('http://localhost:4000/products', {})
    .then((response) => {
      this.products = response.data;
    })
  },
  methods: {},
  computed: {
    //возвращает массив с элементом, нвзвание которого содержит строку, введеную в поле для поиска
    getSearch() {
      return this.products.filter(product => {
        return product.Name.toLowerCase().includes(this.searchValue.toLowerCase());
      })
    },
  }
}
</script>

<style lang="css" scoped>

* {
  margin: 0;
  padding: 0;
}

.ps-search {
  height: 40px;
}

.ps-search p {
  text-align: center;
}

input[type="search"] {
  width: 500px;
  height: 40px;
  margin: 0;
  background: var(--all-buttons-color);
  color: var(--main-font-color);
  border: none;
  border-radius: 10px;
  text-align: center;
  transition: all 0.5s ease;
  font-family: 'AlegreyaSans';
}

input[type="search"]::placeholder {
  color: #cfcfcf;
  font-family: 'AlegreyaSans';
}

input[type="search"]:focus {
  outline: none;
  background-color: var(--bg-color) ;
}

.search-items {
  min-height: 50px;
  max-height: 300px;
  width: 500px;
  position: relative;
  background-color: black;
  z-index: 100;
  margin-top: -10px;
  background: var(--bg-color);
  overflow-y: auto;
  padding-bottom: 10px;
  border-radius: 0px 0px 10px 10px;
}

.none {
  display: none;
}
</style>
