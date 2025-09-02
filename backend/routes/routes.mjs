//import express
import express from "express";

//import functions from controller

import {
    showProducts,
    showProductsById,
    showTopProducts,
    addProductToFavor,
    removeProductFromFavor,
    getFavorProductById,
    getOrdersUser,
    getIngredientsByCode
} from '../controllers/product.mjs';

import {
    showUsers,
    showUserById,
    goSetUser,
    showUserForAuth,
    setPromoToUsers,
    clearScore,
    getPromocodesByIdUser
} from '../controllers/user.mjs';

import {
    showTypesProduct
} from '../controllers/typeProduct.mjs';

import {
    showCartItemsById,
    goSendItemToCart,
    deleteItemCartById,
    deleteAllCartById,
    sendToOrder,
    sendToIngredients
} from '../controllers/cart.mjs';

import {
    showOffers,
    slidesForSlider
} from '../controllers/offers.mjs';

//init express router 
const router = express.Router();

//get all product

router.get("/products", showProducts);

//get single product 

router.get("/product/:id", showProductsById);

//get all user

router.get("/users", showUsers);

//get single user 

router.get("/user/:id", showUserById);

//get all typeProducts

router.get("/typeProducts", showTypesProduct);

//get first 6 products

router.get("/topProducts", showTopProducts);

//insert user

router.post("/register", goSetUser);

//get auth user

router.post("/login/:Email/:Password", showUserForAuth);

//get cart items by Id

router.get("/cartItems/:id", showCartItemsById);

//send product to cart

router.post("/addCart", goSendItemToCart);

//delete cart item

router.post("/deleteItem", deleteItemCartById);

//delete all cart item by id

router.post("/deleteCart", deleteAllCartById);


//add product to Favor

router.post("/addToFavor", addProductToFavor);

//remove from Favor

router.post("/removeFavor", removeProductFromFavor);


//get favors product by id

router.get("/favourites/:id", getFavorProductById);

//send to orders

router.post("/orders", sendToOrder);

//send to Ingredients

router.post("/ingredients", sendToIngredients);

//get orders by id user

router.get("/getOrders/:id", getOrdersUser);

//get ingredients in order by code order

router.get("/getIngredients/:codeOrder", getIngredientsByCode)

//get all offers from db

router.get("/offers", showOffers);

//get slides for slider

router.get("/slides", slidesForSlider);

//set promocodes for top 3 users

router.post("/promocodes", setPromoToUsers);

//cleare score after set promocodes

router.post("/scoreClear", clearScore);

//get promocodes by user id

router.get("/promocodes/:id", getPromocodesByIdUser);

//get main page

router.get('/', (req, res) => {
    res.send('Welcome to the product API!');
});



//export default

export default router;