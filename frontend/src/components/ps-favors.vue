<template>
  <div class="ps-favors" :class="{ null: !paginatedData.length }">
   
    <PsNotifications
    :messages="messages"
    />
    <div class="favors-contain" v-if="paginatedData.length">
      <div class="favor-items-contain">
        <favor-item 
        v-for="(item, id) in paginatedData" 
        :key="id" :item="item" 
        :messages="messages" 
        @update-messages="updateMessages" 
        @favorChanged="updateFavor"
        />
       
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

    <div v-if="!paginatedData.length">
      <h3>У вас нет избранных товаров.</h3>
    </div>
  </div>
</template>

<script>
import favorItem from './ps-favor-item.vue';
import axios from 'axios';
import PsNotifications from './notifications/ps-nofitication.vue';
import { mapGetters } from 'vuex';

export default {
  name: 'ps-favors',
  components: {
    favorItem,
    PsNotifications
  },
  data() {
    return {
      products: [],
      typeProducts: [],
      favorItems: [],
      offers: [],
      typeName: '',
      pageNumber: 0,
      product: [],
      messages: [],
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
    }),
    axios.get('http://localhost:4000/typeProducts')
    .then((response) => {
      this.typeProducts = response.data;
    }),
   this.updateFavor();
   this.updateOffer();
  },
  methods: {
    nextPage(){
         this.pageNumber++;
      },
      prevPage(){
        this.pageNumber--;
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
        if (this.pageCount === 1) {
          this.pageNumber = 0;
        }
        this.favorItems.forEach((product) => {
            product.isFavorited = this.favorItems.some(item => item.idProduct === product.id && item.idUser === this.user.id);
        });
    });
    },
    updateOffer() {
      axios.get('http://localhost:4000/offers/')
    .then((response) => {
        this.offers = response.data;
        this.offers.forEach((offer) => {
          const product = this.favorItems.find(product => product.id === offer.idProduct);
          if (product) {
            // Применение скидки к цене товара
            product.newPrice = Math.round(product.Price - ((product.Price / 100) * offer.procentOffer));
            product.procentOffer = offer.procentOffer;
            product.isOffer = true; // Установка флага акции для товара
          }
        });
    });
    }
    },
  computed: { 
  //подсчет количества страниц в каталоге
  pageCount() {
    let length = this.favorItems.length,
        size = this.size;
    return Math.ceil(length / size);
  },
  //разделение массива на страницы
  paginatedData() {
    const start = this.pageNumber * this.size;
   
      const end = start + this.size;
      return this.favorItems.slice(start, end);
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

.ps-favors {
  display: flex;
  flex-direction: column;
  height: 650px;
  overflow-y: auto;
  position: sticky;
  margin: 0 auto;
  border-radius: 0px 0px 10px 10px;
  border-left: 1px white solid;
  border-bottom: 1px white solid;
  border-right: 1px white solid;
  background-color: var(--cart-color);
  overflow-x: hidden;
}

.favors-contain {
  display: flex;
  flex-wrap: wrap;
  margin: 0 auto;
  flex-direction: column;
  overflow-x: hidden;
}

.favor-items-contain {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  height: 500px;
  overflow: auto;
  overflow-x: hidden;
}

.pagination {
  display: flex;
  align-items: center;
  justify-content: space-evenly;
  margin: 10px auto;
  padding: 10px;
  transition: all 0.4s ease-in-out;
  width: 300px;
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

.null {
  display: flex;
    flex-direction: row;
    flex-wrap: nowrap;
    justify-content: center;
    align-items: center;
}
</style>

