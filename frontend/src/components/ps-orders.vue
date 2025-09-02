<template>
  <div class="ps-orders" v-if="user" :class="{ null: !orders.length }">
    <PsOrderItem 
    v-for="item in orders"
    :key="item.id"
    :item="item"
    />
   
    <div v-if="!orders.length">
      <h3>У вас еще нет заказов</h3>
    </div>
  </div>
</template>

<script>
import axios from 'axios';
import { mapGetters } from 'vuex';
import PsOrderItem from './ps-order-item.vue';

export default {
  name: 'ps-orders',
  components: { PsOrderItem },
  props: {},
  data() {
    return {
      orders: []
    }
  },
  mounted() {
    //запрос на получение предметов корзины
    axios.get('http://localhost:4000/getOrders/' + this.user.id)
    .then((response) => {
      this.orders = response.data;
    })
  },
  methods: {
  },
  computed: {
    ...mapGetters(['user', 'cartIsEmpty']),
  }
}
</script>

<style lang="css" scoped>

.ps-orders {
  overflow: auto;
  height: 400px;
  padding-bottom: 10px;
  background-color: var(--cart-color);
  font-family: AlegreyaSans;
  border-left: 1px white solid;
  border-right: 1px white solid;
  display: flex;
  flex-direction: row;
  flex-wrap: wrap;
  border-radius: 0px 0px 10px 10px ;
  border-bottom: 1px white solid
}

.null {
  display: flex;
    flex-direction: row;
    flex-wrap: nowrap;
    justify-content: center;
    align-items: center;
}
</style>
