<template>
  <div class="ps-cart-item" v-if="this.cartItem.count > 0">
    <button class="deleteButton" @click.prevent="addToCart" type="submit">
      +
    </button>
    {{ this.cartItem.count }}x
      <div class="product-name">
          {{ cartItem.Name }}
      </div>
      <div class="product-price">
        <p v-if="!cartItem.isOffer">{{ cartItem.Price }} руб.</p>
        <p v-if="cartItem.isOffer" class="new-price"><span>АКЦИЯ!</span><br><i class="old-price">{{ cartItem.Price }} руб.</i><br>{{ cartItem.newPrice }} руб.</p>
      </div>
      <div class="product-image">
          <img :src="require('../assets/images/' + cartItem.Image)" alt="">
      </div>
      <button class="deleteButton" @click.prevent="deleteItem" type="submit">
        x
      </button>
  </div>
</template>

<script>
import { mapGetters } from 'vuex';
import axios from 'axios';

export default {
  name: 'ps-cart-item',
  components: {},
  props: {
    cartItem: {
      type: Object
    }
  },
  data() {
    return {
      count: 1
    }
  },
  mounted() {},
  methods: {
  deleteItem() {
      //отправка запроса на удаление предмета из корзины
      axios.post('http://localhost:4000/deleteItem', {
        id_User: this.user.id, 
        id_Product: this.cartItem.id_Product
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
          this.$emit('itemChanged');
        }
      })
      .catch(error => {
        console.error(error);
        // Обработка ошибок
      });
  },
  addToCart() {
      axios.post('http://localhost:4000/addCart', {
        id_User: this.user.id, 
        id_Product: this.cartItem.id_Product
      }, {
       headers: {
      'Content-Type': 'application/json',
       },
    })
      .then(response => {
        if (response.status == '200') 
        {
          this.$emit('itemChanged');
        }

    // Дополнительная логика при успешной отправке
  })
  .catch(error => {
    console.error(error);
    // Обработка ошибок
  });
    },
},
  computed: {
    ...mapGetters(['user'])
  }
}
</script>

<style lang="css" scoped>

.ps-cart-item {
  width: 95%;
  height: 120px;
  margin: 0px auto;
  background-color: var(--main-font-color);
  color: black;
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-top: 10px;
  font-family: AlegreyaSans;
}
.ps-cart-item div {
  padding: 10px;
}
.product-name {
  width: 20%;
  height: 100%;
  text-align: center;
  display: flex;
  align-items: center;
  word-wrap:break-word;
  overflow-wrap: break-word;
  position: relative;
  font-size: 0.9vw;
  margin-left: 10px;
}
.product-price {
  width: 30%;
  height: 100%;
  text-align: center;
  display: flex;
  align-items: center;
  word-wrap:break-word;
  overflow-wrap: break-word;
  position: relative;
  font-size: 0.9vw;
  text-align: center;
  justify-content: center;
}
.product-price p.new-price {
  color: red;
}
.product-image {
  display: flex;
  justify-content: center;
  padding: 5px;
  width: 200px;
}
.product-image img {
  position: relative;
  height: 100%;
  max-width: 100%;
}
.deleteButton {
  height: 100%;
  border: none;
  width: 30px;
  background-color: var(--all-buttons-color);
  transition: all 0.4s ease;
}
.deleteButton:hover {
  background-color: var(--bg-color);
  cursor: pointer;
}
i.old-price {
  text-decoration: line-through;
  color: rgba(131, 131, 131, 0.823);
}
</style>