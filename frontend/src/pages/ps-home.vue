<template>
  <div class="ps-home">
    <PsNotifications
    :messages="messages"
    />
    <PsParallax>
    </PsParallax>
    <PsOffers :offers="offers">
    </PsOffers>
    <PsTopSlider :topItems="topItems">
    </PsTopSlider>
    <PsTableRating>
    </PsTableRating>
    <button @click="this.cleareScore()" class="clearTable" v-if="this.admin">Очистить таблицу</button>
  </div>
</template>

<script>
import PsNotifications from '@/components/notifications/ps-nofitication.vue';
import PsParallax from '@/components/ps-parallax.vue';
import PsOffers from '@/components/ps-offers.vue';
import PsTopSlider from '@/components/ps-top-slider.vue';
import PsTableRating from '@/components/ps-table-rating.vue';
import axios from 'axios';

export default {
  name: 'ps-home',
  components: {
    PsParallax,
    PsOffers,
    PsTopSlider,
    PsTableRating,
    PsNotifications
  },
  data() {
    return {
      offers: [],
      topItems: [],
      messages: [],
      discounts: [],
      admin: false
    };
  },
  methods: {
    updateMessages(newMessage) {
        this.messages.unshift(newMessage); 
      },
      updateDiscounts() {
      axios.get('http://localhost:4000/offers/')
    .then((response) => {
        this.discounts = response.data;
        this.discounts.forEach((discount) => {
          const topItem = this.topItems.find(topItem => topItem.id === discount.idProduct);
          if (topItem) {
            // Применение скидки к цене товара
            topItem.newPrice = Math.round(topItem.Price - ((topItem.Price / 100) * discount.procentOffer));
            topItem.procentOffer = discount.procentOffer;
            topItem.isOffer = true; // Установка флага акции для товара
          }
        });
    });
    },
    cleareScore() {
      axios.post("http://localhost:4000/scoreClear")
    }
  },
  mounted() {
    axios.get('http://localhost:4000/topProducts')
    .then((response) => {
      this.topItems = response.data;
      this.updateDiscounts()
    });
    axios.get('http://localhost:4000/slides')
    .then((response) => {
      this.offers = response.data;
    });
    
  }
};
</script>

<style lang="css">
.ps-home {
  width: auto;
  height: 100%;
  display: flex;
  flex-direction: column;
}

.clearTable {
 margin: 40px auto;
  padding: 10px;
  background-color: rgb(216, 53, 53);
  box-shadow: 4px 8px 10px rgb(58, 57, 57);
  cursor: pointer;
  transition: all 0.4s ease;
  font-family: AlegreyaSans;
  border: none;
}

.clearTable:hover {
  box-shadow: none
}

.toLogout {
  height: 100%;
  width: 100%;
  padding: 0;
  margin: 0;
  background-color: transparent;
  border-radius: 10px;
  border: none;
  cursor: pointer;
  font-family: AlegreyaSans;
  color: var(--main-font-color);

}

.carousel {
  width: 80vw;
  margin: 0 auto;
  background-color: var(--offers-bg);
  border-radius: 10px;
}


</style>