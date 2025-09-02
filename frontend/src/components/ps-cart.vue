<template>
  <div class="ps-cart" v-if="user" :class="{ null: !cartItems.length }">
    <div class="fake-cart-item" v-if="!isLoaded">
      
    </div>
    <div class="cart-contai" v-if="isLoaded">
      <PsCartItem 
   
      v-for="cartItem in cartItems"
      :cartItem="cartItem"
      :key="cartItem.IdProduct"
      @itemChanged="updateCart"
      
      />
    </div>
   
   
    <div v-if="!cartItems.length">
      <h3>В ВАШЕЙ КОРЗИНЕ НЕТ ТОВАРОВ</h3>
    </div>
  </div>
</template>

<script>
import PsCartItem from './ps-cart-item.vue';
import axios from 'axios';
import { mapGetters } from 'vuex';

export default {
  name: 'ps-cart',
  components: { PsCartItem },
  props: {},
  data() {
    return {
      cartItems: [],
      offers: [],
    }
  },
  mounted() {
    //запрос на получение предметов корзины
    
    this.updateCart();
  },
  methods: {
    updateCart() {
      axios.get('http://localhost:4000/cartItems/' + this.user.id)
    .then((response) => {
      this.$store.dispatch('isLoaded', true);
      this.updateOffer();
      this.cartItems = response.data;
      if(response.data.length) {
        this.$store.dispatch('cartIsEmpty', false);
      } else {
        this.$store.dispatch('cartIsEmpty', true);
      }
    })
    },
    updateOffer() {
      axios.get('http://localhost:4000/offers/')
    .then((response) => {
        this.offers = response.data;
        this.offers.forEach((offer) => {
          const cartItem = this.cartItems.find(cartItem => cartItem.id_Product === offer.idProduct);
          if (cartItem) {
            // Применение скидки к цене товара
            cartItem.newPrice = Math.round(cartItem.Price - ((cartItem.Price / 100) * offer.procentOffer));
            cartItem.procentOffer = offer.procentOffer;
            cartItem.isOffer = true; // Установка флага акции для товара
          }
        });
    });
    },
    
  },
  computed: {
    ...mapGetters(['user', 'cartIsEmpty', 'isLoaded']),
  }
}
</script>

<style lang="css" scoped>

.ps-cart {
  overflow: auto;
  height: 400px;
  padding-bottom: 10px;
  background-color: var(--cart-color);
  font-family: AlegreyaSans;
  border-left: 1px white solid;
  border-right: 1px white solid;
}

.null {
  display: flex;
    flex-direction: row;
    flex-wrap: nowrap;
    justify-content: center;
    align-items: center;
}
</style>
