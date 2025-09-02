import mysql from 'mysql2';
//подключение к базе данных
const db = mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: '',
    database: 'ForSushi'
});

export default db;