//import methods from model

import {
    getOffers,
    getSlides
} from '../models/offersModel.mjs';

//get all products
export const showOffers = (req, res) => {
    getOffers((err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    });
};

//get slides for slider with Offers
export const slidesForSlider = (req, res) => {
    getSlides((err, results) => {
        if (err) {
            res.send(err);
        } else {
            res.json(results);
        }
    });
}