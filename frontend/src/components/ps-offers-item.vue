<template>
  <transition name="slide-in">
    <div class="ps-offers-item" v-show="activeSlide == index" :key="offer.slide">
     
      <div class="image-offer">
        <div class="inner-image"></div>
        <router-link :to="'/catalog/' + offer.id_Product">
        
        <img :src="require('../assets/images/' + offer.Image)" alt="">
      </router-link>
      </div>
    
      <div class="info-offer">
        <div class="inner-info-offer">
          <div class="header-offer">
            <h2>Акция! {{ offer.Name }} по скидке - {{ offer.procentOffer }}%</h2>
          </div>
          <div class="descript-offer">
            <h2>{{ offer.description }}</h2>
          </div>
        </div>
      </div>
    </div>
  </transition>
</template>

<script>
export default {
  name: 'ps-offers-item',
  components: {},
  props: ['offer', 'activeSlide', 'index'],
  data() {
    return {}
  },
  mounted() {},
  methods: {}
}
</script>

<style lang="css">

.ps-offers-item {
  display: flex;
  background-color: var(--offers-bg);
  width: 100%;
  min-width: 100%;
  z-index: 1;
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
}

.image-offer {
  position: relative; 
  height: 450px;
  display: flex;
  width: 60%;
  align-items: center;
  justify-content: center;
  background-color: transparent;
}
.inner-image {
  position: absolute;
  width: 550px;
  height: 350px;
  border-radius: 5px;
  background: black;
  z-index: -1;
}

.image-offer img {
  width: 500px;
  height: 300px;
}

.info-offer {
  width: 40%;
  display: flex;
  align-items: center;
  color: black;
}

.inner-info-offer {
  height: 50%;
  
}

.inner-info-offer * {
  margin: 10px;
}

.header-offer {
  font-family: 'MidpointPro';
}

.descript-offer {
  font-family: 'AlegreyaSans';
}


.slide-in-enter-active,
.slide-in-leave-active {
  transition: all 1.5s ease-in-out;
}

.slide-in-enter {
  transform: translateX(-100%);
}

.slide-in-leave-to {
  transform: translateX(-100%);
}

.slide-in-enter-from {
  transform: translateX(100%);
}

</style>
