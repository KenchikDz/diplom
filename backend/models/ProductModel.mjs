import db from '../config/database.mjs';


//get all products
export const getProducts = (callback) => {
    db.query("SELECT Product.id,Product.Name, Product.Price, Product.Image, ProductType.name AS typeProduct, Product.Descript, Product.Weight FROM Product INNER JOIN ProductType ON Product.id_Type = ProductType.id ORDER BY id", (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    });
}

//get single product
export const getProductById = (id, callback) => {
    db.query("SELECT * FROM Product WHERE Product.id = ?", [id], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results[0]);
        }
    });
};

//get first 6 products

export const getTopProducts = (callback) => {
    db.query("SELECT Product.id,Product.Name, Product.Price, Product.Image, ProductType.name AS typeProduct, Product.Descript, Product.Weight FROM Product INNER JOIN ProductType ON Product.id_Type = ProductType.id ORDER BY id LIMIT 6", (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    });
}

// add to Favor in db

export const addToFavor = (idUser, idProduct, callback) => {
    db.query("INSERT INTO Favourites (idUser,idProduct) VALUES (?,?)", [idUser, idProduct], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    });
}

//remove from Favor by idUser and idProduct

export const removeFromFavor = (idUser, idProduct, callback) => {
    db.query("DELETE FROM `Favourites` WHERE idUser = ? AND idProduct = ?", [idUser, idProduct], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    })
}

//get favor products by id

export const getFavorById = (id, callback) => {
    db.query("SELECT * FROM `Favourites` inner join Product on Favourites.idProduct = Product.id WHERE idUser = ?", [id], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    })
}

//get orders and ingredients by id

export const getOrderById = (id, callback) => {
    db.query("SELECT * FROM Orders WHERE idUser = ?", [id], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    })
}

//get ingredients in order by code in order

export const getIngredientsInOrder = (codeOrder, callback) => {
    db.query('SELECT * FROM Ingredients inner join Product on Ingredients.idProduct = Product.id WHERE codeOrder = ?', [codeOrder], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    })
}