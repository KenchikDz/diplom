<template>
    <div class="ps-item-page" :item="item" v-if="Object.keys(item).length">
      <div class="image-contain">
        <img class='img' :src="require('../assets/images/' + item.Image)" alt="изображение" >
      </div>
      <div class="data-contain">
        <div class="info-contain">
          <div class="name-contain">
            <h1>{{ item.Name }}</h1>
          </div>
          <div class="descript-contain">
            <h3>{{ item.Descript }}</h3>
          </div>
          <div class="price-contain">
           <h1 v-if="!item.isOffer">{{ item.Price }} руб.</h1>
           <h1 v-if="item.isOffer" class="new-price">Акция!<br><i>{{ item.Price }} руб.</i><br>{{ item.newPrice }} руб.</h1>
          </div>
        </div>
        <div class="buttons-item">
          <button class="cart-btn"  @click="addToCart" v-if="user">
            <span class="add-to-cart">
                <span class="txt" >Добавить в корзину</span>
            </span>
        </button>
        <button class="cart-btn"  @click="toAuth" v-if="!user">
          <span class="add-to-cart">
              <span class="txt" >Добавить в корзину</span>
          </span>
      </button>
        </div>
      </div>
    </div>
</template>

<script>
import axios from 'axios';
import '../assets/styles/style.css';
import { mapGetters } from 'vuex';

export default {
  name: 'ps-item-page',
  components: {},
  props: {
    item: {
      type: Object
    },
    productImage: {
      type: String
    },
    messages: {
      type: Array
    }
  },
  data() {
    return {}
  },
  mounted() {},
  methods: {
    addToCart() {
      // отправление запроса на добавление в корзину
      axios.post('http://localhost:4000/addCart', {
        id_User: this.user.id, 
        id_Product: this.item.id
      }, 
      {
       headers: 
        {
          'Content-Type': 'application/json',
        },
    })
      .then(() => {
        this.count++;
        const newMessage = { name:  'Товар успешно добавлен' , id: Date.now().toLocaleString() };
            this.$emit('update-messages', newMessage); 
  })
  .catch(error => {
    console.error(error);
    // Обработка ошибок
  });
  },
  toAuth() {
      this.$router.push('/Auth');
    }
},
computed: {
    ...mapGetters(['user'])
  }
}
</script>

<style lang="css">

.ps-item-page {
  margin: 40px;
  width: 90%;
  background-color: var(--offers-bg);
  height: 690px;
  display: flex;
  box-sizing: border-box;
  font-family: MidpointPro,AlegreyaSans;
}

.ps-item-page .image-contain {
  width: 60%;
  margin: 10px;
  padding: 10px;
  align-items: center;
  justify-content: center;
  display: flex;
}

.ps-item-page .data-contain {
  width: 40%;
  background-color: var(--navigation-bg);
  padding: 10px;
  margin: 10px;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  box-shadow: 4px 4px 10px black;
}

.data-contain .name-contain {
  background-color: var(--offers-bg);
  margin: 10px;
  padding: 10px;
  height: 140px;
  justify-content: center;
  display: flex;
  align-items: center;
  font-family: AlegreyaSans;
  box-shadow: 4px 4px 4px rgb(119, 119, 119);
  transition: all 0.6s ease;
}
.data-contain .name-contain:hover, .data-contain .descript-contain:hover, .data-contain .price-contain:hover{
  box-shadow: none;
}

.data-contain .descript-contain {
  background-color: var(--offers-bg);
  margin: 10px;
  padding: 10px;
  height: 140px;
  justify-content: center;
  display: flex;
  align-items: center;
  font-family: AlegreyaSans;
  box-shadow: 4px 4px 4px rgb(119, 119, 119);
  transition: all 0.6s ease;
  text-align: center;
}

.data-contain .price-contain {
  background-color: var(--offers-bg);
  margin: 10px;
  padding: 10px;
  height: 140px;
  justify-content: center;
  display: flex;
  align-items: center;
  font-family: AlegreyaSans;
  box-shadow: 4px 4px 4px rgb(119, 119, 119);
  transition: all 0.6s ease;
}

.buttons-item {
  background-color: white;
  margin: 10px;
  height: 50px;
  justify-content: space-between;
  display: flex;
  align-items: center;
  font-family: MidpointPro;
}

.to-cart {
  width: 50px;
  height: 50px;
  background-color: transparent;
  border: none;
  cursor: pointer;
}


.txt {
  font-family: AlegreyaSans;
}

.img {
  width: calc(100%/1);
}

.cart-btn {
  height: 100%;
  width: 100%;
  background-color: var(--all-buttons-color);
  border: none;
  transition: all 0.4s ease-in-out
}

.cart-btn:hover {
  cursor: pointer;
  background-color: var(--bg-color);
}

.new-price i {
  color: red;
  text-decoration: line-through;
}
</style>
