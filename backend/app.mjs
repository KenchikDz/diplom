import express from "express";

import cors from "cors";

import Router from './routes/routes.mjs';

const app = express();

app.use(express.json());

app.use(cors());

app.use(Router);

//PORT

const PORT = 4000;

app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
});