<template>
    <router-link :to="'/catalog/' + product.id">
    <div class="ps-search-item">
        <div class="product-name">
            {{ product.Name }}
        </div>
        <div class="product-price">
            {{ product.Price }} руб.
        </div>
        <div class="product-image">
            <img :src="require('../assets/images/' + product.Image)" alt="">
        </div>
    </div>  
</router-link>
</template>

<script>
export default {
    name: "ps-search-item",
    components: {},
    data() {
        return{}
    },
    props: {
        product: {
            type: Object,
        }
    },
    methods() {},
    computed: {}
}
</script>

<style scoped>

.ps-search-item {
    width: 95%;
    height: 100px;
    margin: 0px auto;
    background-color: var(--main-font-color);
    color: black;
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-top: 10px;
}
.ps-search-item div {
    padding: 10px;
}
.product-name {
    width: 30%;
    height: 100%;
    text-align: center;
    display: flex;
    align-items: center;
    word-wrap:break-word;
    overflow-wrap: break-word;
    position: relative;
    font-size: 0.9vw;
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
.product-image {
    display: flex;
    justify-content: center;
    padding: 5px;
    width: 33%;
}
.product-image img {
    position: relative;
    height: 90%;
    width: calc(80% / 1);

}

</style>