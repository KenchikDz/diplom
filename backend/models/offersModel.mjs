import db from '../config/database.mjs';

//get offers from db

export const getOffers = (callback) => {
    db.query("SELECT * FROM Offers", (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    });
}

//get offers for slider

export const getSlides = (callback) => {
    db.query("SELECT slidesOffer.id as idSlide, Image,  procentOffer, slidesOffer.description, Product.id as id_Product, slide, Product.Name FROM `slidesOffer` inner join Offers on slidesOffer.idOffer = Offers.id inner join Product on Offers.idProduct = Product.id", (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    })
}