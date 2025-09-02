<template>
  <div class="ps-profile">
    <div class="all-contain" v-if="user">
      <div class="user-info">
        <span>Имя, Фамилия:</span>
        <h2>Привет, {{ user.Name }} {{ user.SecondName }}</h2>
        <span>Номер телефона:</span>
        <h2>Ваш номер телефона: {{ user.NumberPhone }}</h2>
        <span>Почтовый адрес:</span>
        <h2>Ваш почтовый адрес: {{user.Email }}</h2>
      </div>
      <div class="game-info">
        <span>Очки, набранные в игре:</span>
          <h2 v-if="user.Score">Ваши очки в игре: {{ user.Score }}</h2>
          <h2 v-if="!user.Score">У вас отсутствуют набранные очки в игре, для того чтобы набрать их - войдите в игру под своим логином.</h2>
      </div>
      <div class="cart-info">

        <button @click="openModal('cart')" class="toCart"><h2>Корзина</h2></button>
        <Modal v-model:visible="isVisible" :title="titleModal" :okButton="okButton" :type="clean" :offsetTop="offsetTop" :width="width">
          <h2 class="headCart" v-if="!isLoaded">Загрузка...</h2>
          <h2 class="headCart" v-if="isCart & isLoaded">Корзина</h2>
          <h2 class="headCart" v-if="isFavors & isLoaded">Избранное</h2>
          <h2 class="headCart" v-if="isOrders & isLoaded">Заказы</h2>
          <h2 class="headCart" v-if="isPromo & isLoaded">Промокоды</h2>
          <ps-cart v-if="isCart & isLoaded"/>
          <ps-orders v-if="isOrders & isLoaded"/>
          <ps-favors v-if="isFavors & isLoaded"/>
          <PsPromo v-if="isPromo & isLoaded"/>
          <button @click="confirmBuy" :disabled="cartIsEmpty" class="toOffer" v-if="isCart">Оформить заказ</button>
        </Modal>
      </div>
      <div class="orders-info">
        <button @click="openModal('orders')" class="toOrders"><h2>Мои заказы</h2></button>
      </div>
      <div class="favors-info">
        <button @click="openModal('favors')" class="toFavors"><h2>Избранное</h2></button>
      </div>
      <div class="promo-info">
        <button @click="openModal('promocode')" class="toPromo"><h2>Промокоды</h2></button>
      </div>
    </div>
    <div class="logout">
      <button @click="logOut()" class="toLogout"><h2>Выйти</h2></button>
    </div>
    <div class="unAuth" v-if="!user">
      <h1>ВЫ НЕ АВТОРИЗОВАНЫ, ПОЖАЛУЙСТА ПЕРЕЙДИТЕ НА СТРАНИЦУ ВХОДА!</h1>
    </div>
  </div>
</template>

<script>
import { mapGetters } from 'vuex';
import { Modal } from 'usemodal-vue3';
import PsCart from '../components/ps-cart.vue';
import PsFavors from '../components/ps-favors.vue';
import PsOrders from '../components/ps-orders.vue';
import PsPromo from '../components/ps-promocodes.vue';

export default {
  name: 'ps-profile',
  components: {
    PsCart,
    PsFavors,
    PsOrders,
    PsPromo,
    Modal
  },
  props: {},
  data() {
    return {
      isVisible: false,
      isCart: false,
      isOrders: false,
      isFavors: false,
      isPromo: false,
      titleModal: "Корзина",
      okButton: {text: 'Оформить заказ', onclick: () => {}, loading: true},
      modalClass: "modal",
      clean: "clean",
      offsetTop: "50px",
      width: '1400px',
      typeModal: '',
    }
  },
  mounted() {},
  methods: {
    logOut() {
      this.$router.push("/Auth"); 
      this.$store.dispatch('user', null);
    },
    confirmBuy() {
      this.$router.push("/confirm");
    },
    openModal(typeModal) {
      
      this.isVisible = true;
      this.$store.dispatch('isLoaded', this.isVisible);
        
        if(typeModal === 'cart' && this.isVisible == true) {
        this.width = "500px";
        this.isCart = true;
        this.isOrders = false;
        this.isFavors = false;
        this.isPromo = false;
      } else if(typeModal === 'orders' && this.isVisible == true) {
        this.width = "700px";
        this.isOrders = true;
        this.isCart = false;
        this.isFavors = false;
        this.isPromo = false;
      } else if(typeModal === 'favors' && this.isVisible == true) {
        this.width = "1500px";
        this.isFavors = true;
        this.isOrders = false;
        this.isCart = false;
        this.isPromo = false;
      } else if(typeModal === 'promocode' && this.isVisible == true) {
        this.isCart = false;
        this.isOrders = false;
        this.isFavors = false;
        this.isPromo = true;
      }
      

      if(this.isVisible == false) {
        this.isFavors = false;
        this.isOrders = false;
        this.isCart = false;
      }
      
    },
  },
  
  computed: {
    ...mapGetters(['user', 'cartIsEmpty', 'isLoaded'])
  }
}
</script>

<style lang="css" scoped>

.ps-profile {
  height: auto;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
}

.all-contain, .unAuth{
  margin: 60px;
  padding: 10px;
  height: 600px;
  width: 85%;
  color: var(--main-font-color);
  display: flex;
  justify-content: space-evenly;
  flex-wrap: wrap;
  font-family: AlegreyaSans;
  align-content: space-around;
}

.user-info, .game-info, .cart-info, .orders-info, .favors-info, .promo-info {
  border-radius: 10px;
  border: 4px var(--offers-bg) solid;
  background-color: var(--offers-bg);
  min-height: 200px;
  width: 400px;
  padding: 10px;
  box-shadow: 4px 8px 10px rgb(58, 57, 57);
  transition: all 0.3s ease;
}

.user-info:hover, .game-info:hover, .cart-info:hover, .orders-info:hover, .favors-info:hover, .promo-info:hover {
  box-shadow: none;
}
.cart-info:hover, .orders-info:hover, .favors-info:hover, .promo-info:hover {
  background-color: var(--all-buttons-color);
}
.colorCar {
  border-radius: 20px 0 20px 0;
  height: 35px;
  width: 100px;
}

.profile-contain {
  width: 50%;
  background-color: var(--offers-bg);
  margin: 10px;
  padding: 10px;
  display: flex;
  flex-direction: column;
  font-family: AlegreyaSans;
}

.profile-contain * {
  margin: 10px;
 
}

span {
  text-decoration: underline;
}

.cart-contain {
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  text-align: center;
  width: 50%;
  background-color: var(--offers-bg);
  margin: 10px;
}

button:not(.toOffer, .toCart, .toOrders, .toFavors, .toPromo, .toLogout) {
  width: 100%;
  height: 50px;
  bottom: 0;
  left: 0;
  background-color: var(--bg-color);
  border: none;
  transition: all 0.4s ease;
  font-family: AlegreyaSans;
}

button:not(.toOffer, .toCart, .toOrders, .toFavors, .toPromo, .toLogout):hover {
  background-color: var(--all-buttons-color);
  cursor: pointer;
  color: var(--main-font-color);
}

.cart-items {
  height: 60%;
}

.logOut {
  width: 150px;
  height: 40px;
  margin: 0 auto;
  font-family: AlegreyaSans;
}

.carColor h3 {
  display: flex;
  flex-direction: row;
  align-items: center;
  margin: 0;
}

.headCart {
  text-align: center;
  background-color: var(--cart-color);
  padding: 10px;
  border-radius: 10px 10px 0px 0px;
  border-left: 1px white solid;
  border-right: 1px white solid;
  border-top: 1px white solid;
}

.cart, .orders, .favors{
  border-radius: 10px;
  border: 4px var(--offers-bg) solid;
  background-color: var(--offers-bg);
  height: 200px;
  width: 400px;
  box-shadow: 4px 8px 10px rgb(58, 57, 57);
  transition: all 0.3s ease;
  padding: 0;
}


.toCart, .toOrders, .toFavors, .toPromo {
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

.toOffer:enabled {
  width: 100%;
  height: 50px;
  bottom: 0;
  left: 0;
  background-color: var(--bg-color);
  transition: all 0.4s ease;
  font-family: AlegreyaSans;
  border-radius: 0px 0px 10px 10px;
  color: var(--main-font-color);
  border-top: none;
  border-left: 1px white solid;
  border-right: 1px white solid;
  border-bottom: 1px white solid;
}

.toOffer:disabled {
  width: 100%;
  height: 50px;
  bottom: 0;
  left: 0;
  background-color: var(--disabled-bg);
  transition: all 0.4s ease;
  font-family: AlegreyaSans;
  border-radius: 0px 0px 10px 10px;
  color: var(--main-font-color);
  border-top: none;
  border-left: 1px white solid;
  border-right: 1px white solid;
  border-bottom: 1px white solid;
}

.toOffer:enabled:hover{
  background-color: var(--all-buttons-color);
  cursor: pointer;
  color: var(--main-font-color);
}

.logout {
  margin-top: -80px;
  margin-bottom: 40px;
  padding: 10px;
  background-color: rgb(216, 53, 53);
  box-shadow: 4px 8px 10px rgb(58, 57, 57);
  cursor: pointer;
  transition: all 0.4s ease;
}

.logout:hover {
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



</style>
