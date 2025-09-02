import db from '../config/database.mjs';


//get all typesProduct
export const typesProduct = (callback) => {
    db.query("SELECT * FROM ProductType", (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    });
}