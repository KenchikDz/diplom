<template>
  <div class="ps-offers">
    <div class="slider-offers">
        <transition name="slide-in">
          <div class="slider-content">
            <PsOffersItem
            v-for="offer in offers"
            :offer="offer"
            v-show="activeSlide === offer.slide"
            :key="offer.slide"
          />
          </div>
        </transition>
    </div>
  </div>
</template>

<script>
import PsOffersItem from '@/components/ps-offers-item.vue';

export default {
  name: 'ps-offers',
  components: {
    PsOffersItem,
  },
  props: ['offers'],
  data() {
    return {
      activeSlide: 1,
      toSlideInterval: 0
    }
  },
  computed: {
    currentSlide() {
      return this.offers[this.activeSlide];
    },
  },
  methods: {
    setActiveSlide (index) {
      this.activeSlide = index;
    },
  },
  mounted() {
  //интервал, с которым происходит смена слайдов
  this.toSlideInterval = setInterval(() => {
    let index = this.activeSlide < this.offers.length ? this.activeSlide + 1 : 1;
    this.setActiveSlide(index);
  }, 4000)
  },
  beforeUnmount() {
    clearInterval(this.toSlideInterval);
  },
}
</script>

<style lang="css" scoped>
.slider-content {
  position: relative;
  width: 80vw;
  overflow: hidden;
  margin: 20px auto;
  height: 500px;
  border-radius: 10px;
}

.slider-offers {
  display: flex;
  align-items: center;
  justify-content: space-between;
  width: 90%;
  margin: 20px auto;
  overflow: hidden;
}

/* button {
  width: 30px;
  background-color: transparent;
  border: none;
  margin: 10px;
  cursor: pointer;
} */
</style>
