import db from '../config/database.mjs';


//get all users
export const getUsers = (callback) => {
    db.query("SELECT * FROM User ORDER BY Score DESC LIMIT 10", (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    });
}

//get single user
export const getUserById = (id, callback) => {
    db.query("SELECT * FROM User WHERE User.id = ?", [id], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results[0]);
        }
    });
};


//get single user by email
export const getUserForAuth = (Email, Password, callback) => {
    db.query("SELECT * FROM User WHERE User.Email = ? and Password = ?", [Email, Password], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    })
};


//set user
export const setUser = (Name, SecondName, NumberPhone, Email, Password, callback) => {
    db.query("INSERT INTO User (Name, SecondName, NumberPhone, Email, Password) VALUES (?,?,?,?,?)", [Name, SecondName, NumberPhone, Email, Password], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    })
}

//set promocodes for user
export const setPromocodes = (idUser, code, Procent, callback) => {
    db.query("INSERT INTO Promocodes (idUser, code, Procent) VALUES (?,?,?)", [idUser, code, Procent], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    })
}

//set user score 0 after promocode
export const setScoreZero = (callback) => {
    db.query("UPDATE User SET Score = 0", (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    })
}

//get promocodes by user id
export const getPromoById = (id, callback) => {
    db.query("SELECT * FROM Promocodes WHERE idUser = ?", [id], (err, results) => {
        if (err) {
            console.log(err);
            callback(err, null);
        } else {
            callback(null, results);
        }
    })
}