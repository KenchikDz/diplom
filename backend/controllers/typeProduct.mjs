//import functions from typesProductModel.js

import {
    typesProduct
} from "../models/TypeProductModel.mjs";

//get all typesProduct
export const showTypesProduct = (req, res) => {
    typesProduct((err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    });
};