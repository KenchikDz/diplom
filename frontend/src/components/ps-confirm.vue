<template>
  <div class="ps-confirm">
    <div class="confirm-content">
      <div class="cart-items-contain" v-if="cartItems.length">
        <PsCartItem v-for="cartItem in cartItems"
    :cartItem="cartItem"
    :key="cartItem.IdProduct"
    @itemChanged="updateOffer"
    />
      </div>
      <div v-if="!cartItems.length && user">
        В ВАШЕЙ КОРЗИНЕ НЕТ ТОВАРОВ
      </div>
      <router-link to="/catalog" v-if="!cartItems.length && user">
        <button class="backBtn">
          Вернуться в каталог
        </button>
      </router-link>
      <div v-if="!cartItems.length && !user">
        ВЫ НЕ АВТОРИЗОВАНЫ, ПОЖАЛУЙСТА ВОЙДИТЕ В СУЩЕСТВУЮЩИЙ АККАУНТ
      </div>
      <router-link to="/Auth" v-if="!cartItems.length && !user">
        <button class="backBtn">
          Вернуться в каталог
        </button>
      </router-link>
      <div class="buy-contain" v-if="cartItems.length">
        <button @click="confirm" class="confirm">Оформить заказ</button>
        <span>Итого: {{ this.totalPrice }} руб.</span>
      </div>
    </div>
  </div>
</template>

<script>
import PsCartItem from './ps-cart-item.vue';
import axios from 'axios';
import { mapGetters } from 'vuex';

export default {
  name: 'Ps-confirm',
  components: {PsCartItem},
  props: {},
  data() {
    return {
      cartItems: [],
      totalPrice: 0,
      offers: [],
      code: this.generateCode()
    }
  },
  mounted() {
    //получение корзины авторизованного пользователя
   this.updateOffer();
  },
  methods: {
    confirm() {
      axios.post('http://localhost:4000/orders', {
      code: this.code,
      total: this.totalPrice,
      idUser: this.user.id,
    }, {
      headers: {
        'Content-Type': 'application/json',
      },
    })
    .then(response => {
      if (response.status === 200) {
        // Получаем id только что созданного заказа
        const codeOrder = this.code;
        // Перебираем продукты в корзине и отправляем запросы на добавление записей в таблицу Ingredients
        this.cartItems.forEach(item => {
          axios.post('http://localhost:4000/ingredients', {
            idProduct: item.IdProduct,
            codeOrder: codeOrder,
            count: item.count
          }, {
            headers: {
              'Content-Type': 'application/json',
            },
          })
         
          .catch(error => {
            console.error(error);
            // Обработка ошибок
          });
        });

        //очистка корзины после оформления заказа
        this.deleteCart();
        this.$router.push('/Profile');

        this.updateOffer();
      }
    })
    .catch(error => {
      console.error(error);
      // Обработка ошибок
    });
    },
    updateOffer() {
      axios.get('http://localhost:4000/cartItems/' + this.user.id)
  .then((response) => {
    this.cartItems = response.data;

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

        // Пересчитываем общую сумму с учетом новых цен товаров
        this.totalPrice = this.cartItems.reduce((sum, item) => {
          return sum + (item.newPrice || item.Price) * item.count;
        }, 0);

        // Отправляем действие, указывающее, пуста ли корзина
        if (this.cartItems.length) {
          this.$store.dispatch('cartIsEmpty', false);
        } else {
          this.$store.dispatch('cartIsEmpty', true);
        }
      });
  });


    },
    deleteCart() {
     axios.post('http://localhost:4000/deleteCart', {
        id_User: this.user.id, 
      },
      {
        headers:
         {
          'Content-Type': 'application/json',
         },
      })
      .then(response => {
        if (response.status == '200') 
        {
          this.updateOffer();
        }
  })
  .catch(error => {
    console.error(error);
    // Обработка ошибок
  });
    },
    generateCode() {
      const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
      let code = '';
      for (let i = 0; i < 6; i++) {
        const randomIndex = Math.floor(Math.random() * characters.length);
        code += characters[randomIndex];
      }
      return code;
    }
  },
  computed: {
    ...mapGetters(['user', 'cartIsEmpty']),
  }
}
</script>

<style lang="css" scoped>
.ps-confirm {
  height: auto;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  align-content: center;
  font-family: MidpointPro;
}

.confirm-content {
  margin: 40px;
  height: 600px;
  width: 60%;
  background-color: var(--head-color);
  box-shadow: 10px 10px 10px var(--head-color);
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: space-between;
  color: var(--main-font-color);
  padding: 20px;
}

.cart-items-contain {
  overflow: auto;
  margin: 10px;
  height: 500px;
  width: 100%;
}

.buy-contain {
  width: 80%;
  margin: 0 auto;
  display: flex;
  flex-direction: row-reverse;
  justify-content: space-between;
  align-items: center;
}

.confirm {
  width: 40%;
  height: 40px;
  background-color: var(--all-buttons-color);
  font-family: AlegreyaSans;
  transition: all 0.4s ease;
  border: none;
}

.backBtn {
  width: 100%;
  height: 40px;
  background-color: var(--all-buttons-color);
  font-family: AlegreyaSans;
  transition: all 0.4s ease;
  border: none;
}

.confirm:hover, .backBtn:hover {
  background-color: var(--bg-color);
  cursor: pointer;
}

</style>
