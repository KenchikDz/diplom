//import functions from usermodel.js

import {
    getUsers,
    getUserById,
    setUser,
    getUserForAuth,
    setPromocodes,
    setScoreZero,
    getPromoById
} from "../models/UserModel.mjs";

//get all products
export const showUsers = (req, res) => {
    getUsers((err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    });
};

//get single product
export const showUserById = (req, res) => {
    getUserById((req.params.id), (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    });
};

//insert user
export const goSetUser = (req, res) => {
    const { Name, SecondName, NumberPhone, Email, Password } = req.body;
    setUser(Name, SecondName, NumberPhone, Email, Password, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}

//get user for auth
export const showUserForAuth = (req, res) => {
    getUserForAuth(req.params.Email, req.params.Password, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}

//set promocodes to user
export const setPromoToUsers = (req, res) => {
    const { idUser, code, Procent } = req.body;
    setPromocodes(idUser, code, Procent, (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}

//set score to 0
export const clearScore = (req, res) => {
    setScoreZero((err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}

//get promocodes by user id
export const getPromocodesByIdUser = (req, res) => {
    getPromoById((req.params.id), (err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    })
}