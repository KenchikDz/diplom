<template>
  <h1>Самые продаваемые товары</h1>
  <carousel :items-to-show="3" ref="myCarousel" v-if="topItems">
    <slide v-for="(item, id) in topItems" :key="id">
      <psTopSliderItem :item="item"/>
    </slide>
    <template #addons>
      <navigation />
      <pagination />
    </template>
  </carousel>
</template>

<script>

import psTopSliderItem from './ps-top-slider-item.vue';
import 'vue3-carousel/dist/carousel.css'
import { Carousel, Slide, Pagination, Navigation } from 'vue3-carousel'

export default {
  name: 'ps-top-slider',
  components: {
    psTopSliderItem,
    Carousel,
    Slide,
    Pagination,
    Navigation
  },
  props: ['topItems'],
  data() {
    return {
      visibleItems: [],
      startIndex: 0
    }
  },
  mounted() {
    this.visibleItems = this.topItems.slice(this.startIndex, this.startIndex + 3);
  },
  methods: {}
}
</script>

<style lang="css" scoped>

h1 {
  text-align: center;
  color: var(--main-font-color);
  font-family: MidpointPro;
}

h1 {
  padding: 10px;
}
</style>
