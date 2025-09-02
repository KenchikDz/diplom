<template>
    <div class="ps-catalog-item" :key="item.id">
      <div class="offer-info" v-if="item.isOffer">
        
      </div>
      <p class="offer-p" v-if="item.isOffer">Акция!<br/>{{ item.procentOffer }} %</p>
      <router-link :to="'/catalog/' + item.id">
        <div class="box-up">
          <img class="img" :src="require('../assets/images/' + item.Image)" alt=""> 
          <div class="img-info">
              <div class="info-inner">  
                  <span class="p-name">{{ item.Name }}</span>
              </div>
              <div class="a-size">
                <span> {{ item.Descript}}</span>
              </div>
          </div>
        </div>
      </router-link>
   
  </div>
</template>

<script>

import '../assets/styles/style.css';
import { mapGetters } from 'vuex';

export default {
  name: 'ps-catalog-item',
  components: {},
  props: {
    item: {
      type: Object
    },
    index: {
      type: String
    },
    messages: {
      type: Array
    }
  },
  data() {
    return {
      count: 0
    }
  },
  mounted() {
    // axios.get('http://localhost:4000/favourites/' + this.user.id)
    // .then((response) => {
    //   this.favorItems = response.data;
    //   this.favorItems.forEach((item) => {
    //         const checkbox = document.getElementById('checkbox-'+item.id);
    //         if (checkbox) {
    //             checkbox.checked = true;
    //         }
    //     });
    // })
    // this.checkFavoriteProducts();
  },
  methods: {
   
    toAuth() {
      this.$router.push('/Auth');
    },
},
  computed: {
    ...mapGetters(['user'])
  },
}
</script>

<style lang="css" scoped>

* {
  margin: 0;
  padding: 0;
}

html {
  height: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

body {
  display: flex;
  justify-content: center;
  align-items: center;
  background-color: var(--black);
}

.ps-catalog-item img {
  width: calc(100%);
}

.ps-catalog-item {
  width: 300px;
  padding: 15px;
  margin: 15px;
  background-color: var(--head-color);
  border-radius: 10px;
  height: 300px;
}

@media (max-width: 991px) {
  .ps-catalog-item {
      width: 345px;
  }
}

@media (max-width: 767px) {
  .ps-catalog-item {
      width: 290px;
      margin: 30px auto;
  }
}

.ps-catalog-item:hover .h-bg {
  left: 0px;
}

.ps-catalog-item:hover .price {
  left: 20px;
  transform: translateY(-50%);
  color: white;
}

.ps-catalog-item:hover .add-to-cart {
  left: 50%;
}

.ps-catalog-item:hover .img {
  filter: blur(7px);
  filter: progid: DXImageTransform.Microsoft.Blur(pixelradius='7', shadowopacity='0.0');
  opacity: 0.4;
}

.ps-catalog-item:hover .info-inner {
  bottom: 155px;
}

.ps-catalog-item:hover .a-size {
  transition-delay: 300ms;
  bottom: 50px;
  opacity: 1;
}

.ps-catalog-item .box-down {
  width: 100%;
  height: 60px;
  position: relative;
  overflow: hidden;
}

.ps-catalog-item .box-up {
  font-family: AlegreyaSans;
  width: 100%;
  height: 300px;
  position: relative;
  overflow: hidden;
  text-align: center;
  display: flex;
  flex-direction: column;
}

.ps-catalog-item .img {
  padding: 20px 0;
  transition: all 800ms cubic-bezier(0, 0, 0.18, 1);
  transition-timing-function: cubic-bezier(0, 0, 0.18, 1);
}

.h-bg {
  transition: all 800ms cubic-bezier(0, 0, 0.18, 1);
  transition-timing-function: cubic-bezier(0, 0, 0.18, 1);
  width: 660px;
  height: 100%;
  background-color: #464646;
  position: absolute;
  left: -655px;
}

.h-bg .h-bg-inner {
  width: 50%;
  height: 100%;
  background-color: var(--all-buttons-color);
}

.info-inner {
  transition: all 400ms cubic-bezier(0, 0, 0.18, 1);
  transition-timing-function: cubic-bezier(0, 0, 0.18, 1);
  position: absolute;
  width: 100%;
  bottom: 25px;
}

.info-inner .p-name,
.info-inner .p-company {
  display: block;
}

.info-inner .p-name {
  font-family: 'AlegreyaSans';
  font-size: 18px;
  color: white;
}

.info-inner .p-company {
  font-family: 'AlegreyaSans';
  font-size: 12px;
  text-transform: uppercase;
  color: #8c8c8c;
}

.a-size {
  transition: all 300ms cubic-bezier(0, 0, 0.18, 1);
  transition-timing-function: cubic-bezier(0, 0, 0.18, 1);
  position: absolute;
  width: 100%;
  bottom: -20px;
  font-family: 'AlegreyaSans';
  color: #828282;
  opacity: 0;
}

.a-size .size {
  color: #252525;
}

.cart {
  display: block;
  background-color: transparent;
  border: none;
  cursor: pointer;
  position: absolute;
  width: 100%;
  height: 100%;
  top: 0;
  left: 0;
  font-family: 'AlegreyaSans';
  font-weight: 700;
}

.cart .price {
  transition: all 600ms cubic-bezier(0, 0, 0.18, 1);
  transition-timing-function: cubic-bezier(0, 0, 0.18, 1);
  transition-delay: 100ms;
  display: block;
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  font-size: 16px;
  color: white;
}

.cart .add-to-cart {
  transition: all 600ms cubic-bezier(0, 0, 0.18, 1);
  transition-timing-function: cubic-bezier(0, 0, 0.18, 1);
  transition-delay: 100ms;
  display: block;
  position: absolute;
  top: 50%;
  left: 130%;
  transform: translate(-50%, -50%);
}

.cart .add-to-cart .txt {
  font-size: 12px;
  color: #fff;
  letter-spacing: 0.045em;
  text-transform: uppercase;
  white-space: nowrap;
  margin-left: 20px;
}

.img-info {
  display: flex;
  flex-direction: column;
}

input[type="checkbox"] {
  height: 20px;
  width: 20px;
  background-color: var(--main-font-color);
  position: relative;
  outline: none;
  transform: rotate(45deg);
  border: none;
  appearance: none;
  margin-left: 10px;
  margin-top: 10px;
  cursor: pointer;
}


input[type="checkbox"]::before {
  position: absolute;
  content: "";
  background-color: var(--main-font-color);
  height: 60%;
  width: 100%;
  top: -59%;
  border-radius: 10px 10px 0 0;
}

input[type="checkbox"]::after {
  position: absolute;
  content: "";
  background-color: var(--main-font-color);
  height: 60%;
  width: 100%;
  transform: rotate(-90deg);
  border-radius: 10px 10px 0 0;
  top: 20%;
  right: 79%;
}

input[type="checkbox"]:checked, 
input:checked[type="checkbox"]::after,
input:checked[type="checkbox"]::before {
  background-color: var(--all-buttons-color );
}

.offer-info {
  position: absolute;
  z-index: 100;
  width: 200px;
  margin-top: 26px;
  margin-left: 161px;
  border-bottom: 60px solid red;
  border-left: 35px solid transparent;
  border-right: 104px solid transparent;
  display: flex;
  align-items: center;
  justify-content: center;
  transform: rotate(60deg);
}

.offer-p {
  position: absolute;
  z-index: 110;
  transform: rotate(60deg);
  margin-left: 220px;
  margin-top: 26px;
  color: var(--main-font-color);
  font-family: 'AlegreyaSans';
  text-align: center
}
</style>
