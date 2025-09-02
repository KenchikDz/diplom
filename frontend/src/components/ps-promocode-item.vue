<template>
  <div class="ps-order-item" :key="item.id">
    <div class="code">
      <h3>Ваш промокод: {{ item.code }}</h3>
    </div>
    <div class="totalPrice">
      <h3>Ваша скидка к заказу: {{ item.Procent }} %</h3>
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
  width:250px;
  height: 250px;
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
</style>