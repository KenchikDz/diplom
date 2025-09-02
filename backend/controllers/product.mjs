//import functions from productModel.js

import {
    getProducts,
    getProductById,
    getTopProducts,
    addToFavor,
    removeFromFavor,
    getFavorById,
    getOrderById,
    getIngredientsInOrder
} from "../models/ProductModel.mjs";

//get all products
export const showProducts = (req, res) => {
    getProducts((err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    });
};

//get single product
export const showProductsById = (req, res) => {
    getProductById(req.params.id, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    });
};

//get first 6 product
export const showTopProducts = (req, res) => {
    getTopProducts((err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    });
};

//get user for auth
export const showUserAuth = (req, res) => {
    getUserForAuth((err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}

//add product to Favor
export const addProductToFavor = (req, res) => {
    const { idUser, idProduct } = req.body;
    addToFavor(idUser, idProduct, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}

//remove product from Favor by id
export const removeProductFromFavor = (req, res) => {
    const { idUser, idProduct } = req.body;
    removeFromFavor(idUser, idProduct, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}


//got favor products by id user

export const getFavorProductById = (req, res) => {
    getFavorById(req.params.id, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    });
}

//get order by id user 

export const getOrdersUser = (req, res) => {
    getOrderById(req.params.id, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}

//get ingredients in order

export const getIngredientsByCode = (req, res) => {
    getIngredientsInOrder(req.params.codeOrder, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}