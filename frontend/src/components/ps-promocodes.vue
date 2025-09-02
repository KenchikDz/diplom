<template>
  <div class="ps-promocodes" v-if="user" :class="{ null: !promo.length }">
    <PsPromoItem 
    v-for="item in promo"
    :key="item.id"
    :item="item"
    />
   
    <div v-if="!promo.length">
      <h3>У вас еще нет промокодов</h3>
    </div>
  </div>
</template>

<script>
import axios from 'axios';
import { mapGetters } from 'vuex';
import PsPromoItem from './ps-promocode-item.vue';

export default {
  name: 'ps-promocodes',
  components: { PsPromoItem },
  props: {},
  data() {
    return {
      promo: []
    }
  },
  mounted() {
    //запрос на получение предметов корзины
    axios.get('http://localhost:4000/promocodes/' + this.user.id)
    .then((response) => {
      this.promo = response.data;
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

.ps-promocodes {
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
