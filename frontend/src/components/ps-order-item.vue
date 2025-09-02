<template>
  <div class="ps-order-item" :key="item.id">
    <div class="code">
      <h3>Код заказа: {{ item.code }}</h3>
    </div>
    <div class="ingredients-contain">
      <h3 
      v-for="product in ingredients"
      :key="product.id"
      >{{ product.Name }} x {{ product.count }}</h3>

    </div>
    <div class="status">
      <h3 v-if="item.status == 1" class="waiting">
        В ожидании
      </h3>
      <h3 v-if="item.status == 2" class="completed">
        Закрыт
      </h3>
    </div>
    <div class="totalPrice">
      <h3>Сумма: {{ item.total }} руб.</h3>
    </div>
  </div>
</template>

<script>
import axios from 'axios';
import { mapGetters } from 'vuex';

export default {
  name: 'ps-order-item',
  components: {},
  props: {
    item: {
      type: Object
    },
  },
  data() {
    return {
      ingredients: []
    }
  },
  mounted() {
    axios.get('http://localhost:4000/getIngredients/' + this.item.code)
    .then((response) => {
      this.ingredients = response.data;
    })
  },
  methods: {},
  computed: {
    
    ...mapGetters(['user'])
  }
}
</script>

<style lang="css" scoped>
.ps-order-item {
  width:350px;
  height: 350px;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: space-evenly;
  background-color: var(--bg-color);
  margin: 10px;
  padding: 10px;
  border-radius: 10px;
  border: 1px var(--main-font-color);
  box-shadow: 4px 8px 10px rgb(58, 57, 57);
}

.ingredients-contain {
  height: 100px;
  width: 100%;
  overflow: auto;
  display: flex;
  flex-direction: column;
  align-items: center;

}

.status h3.waiting{
  color: red;
  background-color: white;
  padding: 10px;
  border-radius: 10px;
}

.status h3.completed{
  color: green;
  background-color: white;
  padding: 10px;
  border-radius: 10px;
}
</style>