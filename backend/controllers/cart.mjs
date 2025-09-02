//import functions from cartItemsModel.mjs

import {
    getCartItemsById,
    sendItemToCart,
    deleteItemFromCart,
    deleteAllFromCart,
    sendItemsToOrder,
    sendItemsToIngredients
} from '../models/cartItemModel.mjs';

export const showCartItemsById = (req, res) => {
    getCartItemsById(req.params.id, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    });
}

//delete item from cart by id with condition
export const deleteItemCartById = (req, res) => {
    const { id_User, id_Product } = req.body;
    deleteItemFromCart(id_User, id_Product, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}

//send item to cart

export const goSendItemToCart = (req, res) => {
    const { id_User, id_Product } = req.body;
    sendItemToCart(id_User, id_Product, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}

//delete all from cart

export const deleteAllCartById = (req, res) => {
    const { id_User } = req.body;
    deleteAllFromCart(id_User, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}

//send items to order

export const sendToOrder = (req, res) => {
    const { code, total, idUser } = req.body;
    sendItemsToOrder(code, total, idUser, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}

//send items to ingredients

export const sendToIngredients = (req, res) => {
    const { idProduct, codeOrder, count } = req.body;
    sendItemsToIngredients(idProduct, codeOrder, count, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}