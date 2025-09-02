import db from '../config/database.mjs';

//get item cart by id
export const getCartItemsById = (id, callback) => {
    db.query("SELECT *, Product.id as IdProduct FROM Cart inner join User on Cart.id_User = User.id inner join Product on Cart.id_Product = Product.id inner JOIN ProductType on Product.id_Type = ProductType.id WHERE id_User = ?", [id], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    });
}

//send item to cart
export const sendItemToCart = (id_User, id_Product, callback) => {
    // проверка наличия продукта в корзине
    db.query("SELECT * FROM Cart WHERE id_User = ? AND id_Product = ?", [id_User, id_Product], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            if (results.length > 0) {
                // если продукт уже имеется - увеличиваем количество на 1
                db.query("UPDATE Cart SET count = count + 1 WHERE id_User = ? AND id_Product = ?", [id_User, id_Product], (updateErr, updateResults) => {
                    if (updateErr) {
                        console.log(updateErr);
                        callback(updateErr, null);
                    } else {
                        callback(null, updateResults);
                    }
                });
            } else {
                // если продукт отсутствует в корзине - добавляем новый
                db.query("INSERT INTO Cart (id_User, id_Product, count) VALUES (?, ?, 1)", [id_User, id_Product], (insertErr, insertResults) => {
                    if (insertErr) {
                        console.log(insertErr);
                        callback(insertErr, null);
                    } else {
                        callback(null, insertResults);
                    }
                });
            }
        }
    });
}

//delete item from card by id
export const deleteItemFromCart = (id_User, id_Product, callback) => {
    // Check if the product is in the cart
    db.query("SELECT * FROM Cart WHERE id_User = ? AND id_Product = ?", [id_User, id_Product], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            if (results.length > 0) {
                // если нашли товар в корзине
                if (results[0].count > 1) {
                    // Если количество товара > 1, то уменьшаем значение на 1
                    db.query("UPDATE Cart SET count = count - 1 WHERE id_User = ? AND id_Product = ?", [id_User, id_Product], (updateErr, updateResults) => {
                        if (updateErr) {
                            console.log(updateErr);
                            callback(updateErr, null);
                        } else {
                            callback(null, updateResults);
                        }
                    });
                } else if (results[0].count === 1) {
                    // Если количество товара = 1 то удаляем данный товар из корзины
                    db.query("DELETE FROM Cart WHERE id_User = ? AND id_Product = ? AND count = 1", [id_User, id_Product], (deleteErr, deleteResults) => {
                        if (deleteErr) {
                            console.log(deleteErr);
                            callback(deleteErr, null);
                        } else {
                            callback(null, deleteResults);
                        }
                    });
                }
            } else {
                // если товара не было обнаружено
                console.log('Такого товара нет в корзине');
                callback(null, null);
            }
        }
    });
}

//очистить корзину

export const deleteAllFromCart = (id_User, callback) => {
    db.query("DELETE from Cart where id_User = ?", [id_User], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    });
}

//send cartItems to order and Ingredients

export const sendItemsToOrder = (code, total, idUser, callback) => {
    db.query('INSERT INTO Orders (code, total, idUser, status) VALUES (?,?,?, 1)', [code, total, idUser], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    })
}

export const sendItemsToIngredients = (idProduct, codeOrder, count, callback) => {
    db.query('INSERT INTO Ingredients (idProduct, codeOrder, count) VALUES (?,?,?)', [idProduct, codeOrder, count], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    })
}