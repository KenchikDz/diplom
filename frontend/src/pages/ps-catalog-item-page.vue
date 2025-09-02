<template>
    <psNofitication
    :messages="messages"
    />
  <div class="PsCatalogItemPage">
    <psItemPage
    :item="product"
    :messages="messages"
    @update-messages="updateMessages"
    />
  </div>
</template>

<script>
import psNofitication from '@/components/notifications/ps-nofitication.vue';
import axios from 'axios';
import psItemPage from '../components/ps-item-page';

export default {
  name: 'PsCatalogItemPage',
  components: {
    psItemPage,
    psNofitication
  },
  props: {},
  data() {
    return {
      product: {},
      productImage: '',
      messages: [],
      offers: []
    }
  },
  mounted() {
    axios.get('http://localhost:4000/product/'+ this.$route.params.id)
    .then((response) => {
      this.product = response.data;
    });
    this.updateOffer();

  },
  methods: {
    updateMessages(newMessage) {
        this.messages.unshift(newMessage); 
      },
      updateOffer() {
  axios.get('http://localhost:4000/offers/')
    .then((response) => {
      this.offers = response.data;
      this.offers.forEach((offer) => {
        if (this.product.id === offer.idProduct) {
          // Применение скидки к цене товара
          this.product.newPrice = Math.round(this.product.Price - ((this.product.Price / 100) * offer.procentOffer));
          this.product.procentOffer = offer.procentOffer;
          this.product.isOffer = true; // Установка флага акции для товара
        }
      });
    })
    .catch((error) => {
      console.error('Ошибка при загрузке данных об акциях:', error);
    });
},
  }
}
</script>

<style lang="css" scoped>
.PsCatalogItemPage {
  padding: 10px;
  height: 100%;
  width: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
}

</style>
