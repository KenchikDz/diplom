<template>
  <div class="ps-catalog">
   
    <PsNotifications
    :messages="messages"
    />
    <div class="search-sort-contain">
      <div class="all-contain">
        <div class="filters-contain">
          <select name="" id="" v-model="typeName" class=""  @change="getMinAndMaxPrice">
            <option value="">Все категории</option>
            <option :value="item.name" v-for="(item, id) in typeProducts" :key="id" :item="item" >
              {{ item.name }}
            </option>
          </select>
          <span>Минимальная цена</span>
          <input type="number" v-model.number="minPrice" :min="staticMin" :max="maxPrice" @change="this.pageNumber = 0"  >
          <span>Максимальная цена</span>
          <input type="number" v-model.number="maxPrice" :min="minPrice" :max="staticMax" @change="this.pageNumber = 0"  >
          <p v-if="typeName">Текущая категория: {{ this.typeName }}</p>
        </div>
      </div>
    </div>
    <div class="catalog-contain">
      <div class="catalog-items-contain" :class="{ null: !paginatedData.length  }">
        <div class="null-catalog" v-if="!paginatedData.length">
          <h1>Ничего не найдено.</h1>
        </div>
        <catalog-item v-for="item in paginatedData" :key="item.id" :item="item" :messages="messages" @update-messages="updateMessages" @favorChanged="updateFavor">
        </catalog-item>
      </div>
      <div class="pagination" v-if="paginatedData.length">
        <button @click="prevPage" :disabled="pageNumber==0">
          Previous
        </button>
        <span v-for="page in pageNumbers" :key="page" >
          <button 
          @click="goToPage(page)"
          :class="{ active: page === pageNumber }"
          >
          {{ page + 1 }}
        </button>
        </span>
        <button @click="nextPage" :disabled="pageNumber >= pageCount -1">
          Next
        </button>
      </div>
    </div>
  </div>
</template>

<script>
import catalogItem from '../components/ps-catalog-item.vue';
import axios from 'axios';
import PsNotifications from '../components/notifications/ps-nofitication.vue';
import { mapGetters } from 'vuex';

export default {
  name: 'ps-catalog',
  components: {
    catalogItem,
    PsNotifications
  },
  data() {
    return {
      products: [],
      typeProducts: [],
      favorItems: [],
      typeName: '',
      minPrice: 0,
      maxPrice: 0,
      staticMin: 0,
      staticMax: 0,
      pageNumber: 0,
      product: [],
      messages: [],
      sortPrice: 'asc',
      sortName: ''
      }
  },
  props: {
    size: {
      type: Number,
      required: false,
      default: 10
    }
  },
  mounted() {
    axios.get('http://localhost:4000/products')
    .then((response) => {
      this.products = response.data;  
      this.getMinAndMaxPrice();
    }),
    axios.get('http://localhost:4000/typeProducts')
    .then((response) => {
      this.typeProducts = response.data;
    }),
   
   this.checkUser();
   this.updateOffer();
  },
  methods: {
    nextPage(){
         this.pageNumber++;
      },
      prevPage(){
        this.pageNumber--;
      }, 
    getMinAndMaxPrice() {
      let rowName = 'Price';
      let columnValues = this.filteredProducts.map(price => price[rowName]);
      this.staticMin = Math.min(...columnValues);
      this.staticMax = Math.max(...columnValues);
      this.minPrice = Math.min(...columnValues);
      this.maxPrice = Math.max(...columnValues);
      this.pageNumber = 0;
    },
    goToPage(page) {
      this.pageNumber = page;
    },
    updateMessages(newMessage) {
        this.messages.unshift(newMessage); 
      },
    updateFavor() {
      axios.get('http://localhost:4000/favourites/' + this.user.id)
    .then((response) => {
        this.favorItems = response.data;
        this.products.forEach((product) => {
            product.isFavorited = this.favorItems.some(item => item.idProduct === product.id && item.idUser === this.user.id);
        });
    });
    },
    updateOffer() {
      axios.get('http://localhost:4000/offers/')
    .then((response) => {
        this.offers = response.data;
        this.offers.forEach((offer) => {
          const product = this.products.find(product => product.id === offer.idProduct);
          if (product) {
            // Применение скидки к цене товара
            product.newPrice = Math.round(product.Price - ((product.Price / 100) * offer.procentOffer));
            product.procentOffer = offer.procentOffer;
            product.isOffer = true; // Установка флага акции для товара
          }
        });
    });
    },
    checkUser() {
      if(this.user) {
      this.updateFavor();
    }
    }
    },
  computed: { 
  //вычисляемый массив фильтруемых продуктов по категории продукта
  filteredProducts()
  { 
   return this.products.filter(item => {
    return item.typeProduct.includes(this.typeName);
   })
  },
  //подсчет количества страниц в каталоге
  pageCount() {
    let length = this.filteredForPrice.length,
        size = this.size;
    return Math.ceil(length / size);
  },
  //сортировка каталога по цене
  filteredForPrice() {
    return this.filteredProducts.filter(item => {
      return Number(item.Price) >= this.minPrice && Number(item.Price) <= this.maxPrice;
    })
  },
  //разделение массива на страницы
  paginatedData() {
    const start = this.pageNumber * this.size;
      const end = start + this.size;
      return this.filteredForPrice.slice(start, end);
  },
  //отрисовка номеров страниц для кнопок в пагинации
  pageNumbers() {
      const pages = [];
      for (let i = 0; i < this.pageCount; i++) {
        pages.push(i);
      }
      return pages;
    },
    ...mapGetters(['user'])
  },
  
} 

</script>

<style lang="css" scoped>

.ps-catalog {
  display: flex;
  height: 100%;
  position: relative;
}

.search-sort-contain {
  position: relative;
  width: 300px;
  background-color: var(--head-color);
}

.all-contain {
  position: sticky;
  top: 0;
  display: flex;
}

.filters-contain {
  display: flex;
  flex-direction: column;
  margin: 10px;
  padding: 10px;
  width: 100%;
  font-family: AlegreyaSans;
}

.filters-contain * {
  margin: 10px;
  font-family: AlegreyaSans;
}

.filters-contain select, .filters-contain input, .filters-contain .sortBtn {
  width: 80%;
  margin: 10px auto;
  padding: 10px;
  background-color: var(--all-buttons-color);
  outline: none;
  border: none;
}

select option {
  border: none;
  outline: 0;
  box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25);
}

.filters-contain select:focus, .filters-contain input:focus {
  background-color: var(--bg-color);
  outline: 0;
  box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25);
}

.catalog-contain {
  display: flex;
  flex-wrap: wrap;
  width: 80%;
  margin: 0 auto;
  flex-direction: column;
}

.catalog-items-contain {
  display: flex;
  flex-wrap: wrap;
  margin-left: 10vw;
}

.pagination {
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 10px;
  padding: 10px;
  transition: all 0.4s ease-in-out;
}

.pagination * {
  font-family: AlegreyaSans;
  margin: 10px;
  padding: 10px;
  border: none;
  transition: all 0.4s ease-in-out;
}

.pagination button:hover {
  cursor: pointer;
  background-color: var(--head-color);
}

.active {
  background-color: var(--all-buttons-color);
}

span, p {
  color: var(--main-font-color);
}

.null-catalog {
  height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  text-align: center;
  color: var(--main-font-color)
}

.null {
  margin-left: 0; 
  align-items: center;
  justify-content: center;
}

</style>

