-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Май 22 2024 г., 08:23
-- Версия сервера: 8.0.30
-- Версия PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `ForSushi`
--

-- --------------------------------------------------------

--
-- Структура таблицы `Admin`
--

CREATE TABLE `Admin` (
  `id` int NOT NULL,
  `Name` varchar(255) NOT NULL,
  `PhoneNumber` varchar(255) NOT NULL,
  `Password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `Admin`
--

INSERT INTO `Admin` (`id`, `Name`, `PhoneNumber`, `Password`) VALUES
(1, 'Админчик', '+7 (992) 929 19-92', '1234');

-- --------------------------------------------------------

--
-- Структура таблицы `Cars`
--

CREATE TABLE `Cars` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `model_path` longtext NOT NULL,
  `price` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `Cars`
--

INSERT INTO `Cars` (`id`, `name`, `model_path`, `price`) VALUES
(1, 'Nissan skyline R32', 'Nissan Skyline R32', 13000),
(2, 'Toyota Trueno AE86', 'Toyota AE86', 0),
(3, 'Honda NSX', 'Honda NSX', 20000),
(4, 'Mazda RX-7 FC', 'Mazda RX7 FC', 22000),
(5, 'Honda Civic', 'Honda Civic', 35000),
(6, 'Nissan Silvia S15', 'Nissan Silvia S15', 40000),
(7, 'Nissan 240 SX', 'Nissan 240 SX', 10000),
(8, 'Subaru Impreza WRX STI', 'Subaru', 15000);

-- --------------------------------------------------------

--
-- Структура таблицы `Cart`
--

CREATE TABLE `Cart` (
  `id` int NOT NULL,
  `id_User` int NOT NULL,
  `id_Product` int NOT NULL,
  `count` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `Catalog`
--

CREATE TABLE `Catalog` (
  `id` int NOT NULL,
  `id_Office` int NOT NULL,
  `id_Product` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `Catalog`
--

INSERT INTO `Catalog` (`id`, `id_Office`, `id_Product`) VALUES
(1, 1, 1);

-- --------------------------------------------------------

--
-- Структура таблицы `Employees`
--

CREATE TABLE `Employees` (
  `id` int NOT NULL,
  `Name` varchar(255) NOT NULL,
  `NumberPhone` varchar(255) NOT NULL,
  `Age` int NOT NULL,
  `Post` varchar(255) NOT NULL,
  `id_Office` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `Employees`
--

INSERT INTO `Employees` (`id`, `Name`, `NumberPhone`, `Age`, `Post`, `id_Office`) VALUES
(3, 'Юрий Иванов Иванович', '+7 (892) 342 34-12', 34, 'Уборщик', 8);

-- --------------------------------------------------------

--
-- Структура таблицы `Favourites`
--

CREATE TABLE `Favourites` (
  `id` int NOT NULL,
  `idUser` int NOT NULL,
  `idProduct` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `Ingredients`
--

CREATE TABLE `Ingredients` (
  `id` int NOT NULL,
  `idProduct` int NOT NULL,
  `codeOrder` varchar(255) NOT NULL,
  `count` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `Ingredients`
--

INSERT INTO `Ingredients` (`id`, `idProduct`, `codeOrder`, `count`) VALUES
(46, 2, 'KypOUd', 1),
(47, 2, 'nsls99', 1),
(48, 2, 'YydzNu', 1),
(49, 1, 'AdNESK', 2),
(50, 14, 'fDGH7f', 3),
(51, 10, 'N9NBrQ', 2),
(52, 1, 'LQyKcU', 1),
(53, 2, 'Lvwq7h', 7),
(54, 5, 'Lvwq7h', 4),
(55, 7, 'Lvwq7h', 3),
(56, 38, 'dMFVeb', 11),
(57, 6, 'ZVNLh1', 1),
(58, 29, 'MhcoEG', 1),
(59, 12, 'MhcoEG', 1),
(60, 7, '3VUUQm', 1),
(61, 6, '3VUUQm', 1),
(62, 5, '3VUUQm', 1),
(63, 1, '3VUUQm', 1),
(64, 9, '3VUUQm', 19),
(65, 3, '3VUUQm', 44),
(66, 15, '3VUUQm', 1),
(67, 2, '7JzwFM', 6),
(68, 1, 'IocbqV', 10),
(69, 2, 'vnah2F', 4),
(70, 1, 'vnah2F', 5),
(71, 3, 'qV0S5h', 2),
(72, 2, 'qV0S5h', 2),
(73, 1, 'HlN39y', 1),
(74, 2, 'w04H2Q', 4),
(75, 3, 'nNDZ3O', 1);

-- --------------------------------------------------------

--
-- Структура таблицы `Offers`
--

CREATE TABLE `Offers` (
  `id` int NOT NULL,
  `idProduct` int NOT NULL,
  `procentOffer` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `Offers`
--

INSERT INTO `Offers` (`id`, `idProduct`, `procentOffer`) VALUES
(1, 18, 15),
(2, 1, 13),
(3, 29, 25),
(4, 6, 17),
(5, 12, 32);

-- --------------------------------------------------------

--
-- Структура таблицы `Office`
--

CREATE TABLE `Office` (
  `id` int NOT NULL,
  `id_Admin` int NOT NULL,
  `Address` varchar(255) NOT NULL,
  `nameBar` varchar(255) NOT NULL,
  `numberBar` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `Office`
--

INSERT INTO `Office` (`id`, `id_Admin`, `Address`, `nameBar`, `numberBar`) VALUES
(1, 1, '124', 'test', '+7 (838) 283 12-83'),
(3, 1, '124', 'test', '+7 (838) 283 12-83'),
(4, 1, '124', 'test', '+7 (838) 283 12-83'),
(7, 1, 'ок', 'Суши вкуши', '+7 (929) 288 83-93'),
(8, 1, 'Ул. Ижевка 4', 'Sakura', '+7 (993) 942 34-32');

-- --------------------------------------------------------

--
-- Структура таблицы `Orders`
--

CREATE TABLE `Orders` (
  `id` int NOT NULL,
  `code` varchar(255) NOT NULL,
  `total` int NOT NULL,
  `idUser` int NOT NULL,
  `status` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `Orders`
--

INSERT INTO `Orders` (`id`, `code`, `total`, `idUser`, `status`) VALUES
(36, 'HlN39y', 347, 39, 1),
(37, 'w04H2Q', 1476, 39, 1),
(38, 'nNDZ3O', 459, 43, 2);

-- --------------------------------------------------------

--
-- Структура таблицы `Product`
--

CREATE TABLE `Product` (
  `id` int NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Price` int NOT NULL,
  `Image` varchar(255) NOT NULL,
  `id_Type` int NOT NULL,
  `Descript` varchar(255) NOT NULL,
  `Weight` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `Product`
--

INSERT INTO `Product` (`id`, `Name`, `Price`, `Image`, `id_Type`, `Descript`, `Weight`) VALUES
(1, 'Ролл Калифорния', 399, 'rolls.jpg', 1, 'Творожный сыр, икра мацуго, рис, лист нори, огурец', 400),
(2, 'Ролл Москва', 369, 'rolls-2.jpg', 1, 'Творожный сыр, рис, нори, соус тысяча островов, огурец', 400),
(3, 'Сырный бургер', 459, 'burger.jpg', 3, 'Картофельная булочка, котлета из говядины, морковь по корейски, соус тар-тар, плавленный сыр', 500),
(4, 'Тайский бургер', 599, 'burger-2.jpg', 3, 'Обычная булочка, ананас, котлета рыбная, соус тысяча островов', 550),
(5, 'Фунчоза с говядиной', 450, 'wok-2.jpg', 4, 'Рисовая лапша, говядина, терияки соус, овощи', 450),
(6, 'Сербский бургер', 500, 'burger.jpg', 3, 'Обычная булочка, котлета из говядины, бекон, соус белый', 500),
(7, 'Пицца маргарита', 999, 'pizza.jpg', 2, 'Тесто, красный соус, помидоры, моцарелла', 1000),
(8, 'Ролл Мацумото', 349, 'rolls-2.jpg', 1, 'Творожный сыр, шапка из сыра, нори, рис, курица', 400),
(9, 'Ролл Хицугая', 359, 'rolls.jpg', 1, 'Творожный сыр, мятная шапка с сыром, рис, нори, огурец', 300),
(10, 'Пицца Папа Карло', 899, 'pizza.jpg', 2, 'Тесто, белый соус, помидоры, моцарелла', 1200),
(11, 'Пицца Домашняя', 699, 'pizza.jpg', 2, 'Тесто, краснобелый соус, помидоры, моцарелла', 800),
(12, 'Гречневая лапша', 490, 'wok-2.jpg', 4, 'Лапша гречневая, соус терияки, овощи', 400),
(13, 'Фунчоза с курицей', 350, 'wok.jpg', 4, 'Рисовая лапша, курица, терияки соус, овощи', 550),
(14, 'Гречневая с курицей', 549, 'wok.jpg', 4, 'Лапша гречневая, курица, соус терияки, овощи', 300),
(15, 'Пицца Итальяно', 899, 'pizza.jpg', 2, 'Тесто, красный соус, помидоры, моцарелла', 1400),
(16, 'Бургер Королевский', 499, 'burger-2.jpg', 3, 'Обычная булочка, двойная котлета, соус тысяча островов', 799),
(17, 'Гречневая с говядиной', 299, 'wok-2.jpg', 4, 'Лапша гречневая, говядина, соус терияки, овощи', 499),
(18, 'Фунчоза с кальмаром', 399, 'wok.jpg', 4, 'Рисовая лапша, кальмар, терияки соус, овощи', 450),
(19, 'Ролл Сырный', 509, 'rolls-2.jpg', 1, 'Творожный сыр, сырная шапка, курица, рис, нори', 315),
(20, 'Ролл Крабовый', 659, 'rolls.jpg', 1, 'Творожный сыр, сырная шапка с крабом, краб, рис, нори', 415),
(21, 'Ролл с огурцом', 549, 'rolls-2.jpg', 1, 'Творожный сыр, рис, нори, огурец', 350),
(22, 'Пицца королевская', 450, 'pizza.jpg', 2, 'Тесто, красный соус, помидоры, моцарелла, пепперони', 1200),
(23, 'Ролл Хасибаси', 399, 'rolls.jpg', 1, 'Творожный сыр, огурец, авокадо, курица, помидор, рис, нори', 439),
(24, 'Пицца Мелиссино', 599, 'pizza.jpg', 2, 'Тесто, краснобелый соус, помидоры, моцарелла, петрушка', 700),
(25, 'Пицца Краснорино', 500, 'pizza.jpg', 2, 'Тесто, белый соус, помидоры, моцарелла', 600),
(26, 'Ролл Сингапур', 540, 'rolls-2.jpg', 1, 'Творожный сыр, огурец, угорь, помидоры, рис, нори', 499),
(27, 'Ролл с угрем', 439, 'rolls.jpg', 1, 'Творожный сыр, угорь, рис, нори', 450),
(28, 'Пицца гавайская', 400, 'pizza.jpg', 2, 'Тесто, белый соус, ананасы, колбаса', 1000),
(29, 'Бургер Канадский', 400, 'burger-2.jpg', 3, 'Картофельная булочка, кальмар во фритюре, белый соус, помидоры', 550),
(30, 'Гречневая лапша с овощами', 500, 'wok-2.jpg', 4, 'Лапша гречневая, соус терияки, овощи', 435),
(31, 'Бургер рыбный', 540, 'burger.jpg', 3, 'Обычная булочка, котлета с рыбой, белый соус', 440),
(32, 'Бургер Московский', 540, 'burger-2.jpg', 3, 'Рисовая булочка, котлета с говядиной, красный соус', 123),
(33, 'Пицца Сеньорита', 899, 'pizza.jpg', 2, 'Тесто, белый соус, пепперони, сыр моцарелла', 1500),
(34, 'Пицца Тайд', 800, 'pizza.jpg', 2, 'Тесто, белый соус, ананасы, морепродукты, кальмары', 1000),
(35, 'Фунчоза острая', 559, 'wok.jpg', 4, 'Рисовая лапша, острый соус, курица, овощи, кунжут', 545),
(36, 'Лапша острая', 325, 'wok.jpg', 4, 'Пшеничная лапша, острый соус, курица, овощи, кунжут', 500),
(37, 'Бургер Краснодарский', 450, 'burger.jpg', 3, 'Картофельная булочка, куриная котлета, лук во фритюре, белый соус, помидоры', 123),
(38, 'Бургер с кальмаром', 359, 'burger-2.jpg', 3, 'Картофельная булочка, кальмар во фритюре, белый соус, помидоры', 500),
(39, 'Лапша с морепродуктами', 435, 'wok-2.jpg', 4, 'Пшеничная лапша, кальмар, овощи, кунжут', 400),
(40, 'Бургер мясной', 500, 'burger.jpg', 3, 'Обычная булочка, обычная котлета, обычный соус', 600);

-- --------------------------------------------------------

--
-- Структура таблицы `ProductType`
--

CREATE TABLE `ProductType` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `ProductType`
--

INSERT INTO `ProductType` (`id`, `name`) VALUES
(1, 'Роллы'),
(2, 'Пицца'),
(3, 'Бургер'),
(4, 'WOK');

-- --------------------------------------------------------

--
-- Структура таблицы `Promocodes`
--

CREATE TABLE `Promocodes` (
  `id` int NOT NULL,
  `idUser` int NOT NULL,
  `code` varchar(255) NOT NULL,
  `Procent` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `Promocodes`
--

INSERT INTO `Promocodes` (`id`, `idUser`, `code`, `Procent`) VALUES
(328, 43, 'vCwRsA', 15),
(329, 39, '0rsxf1', 10),
(330, 38, 'i9PxcF', 5),
(331, 43, 'UV6Jj7', 15),
(332, 38, 'TnIy4F', 10),
(333, 41, 'niH56X', 5);

-- --------------------------------------------------------

--
-- Структура таблицы `slidesOffer`
--

CREATE TABLE `slidesOffer` (
  `id` int NOT NULL,
  `idOffer` int NOT NULL,
  `slide` int NOT NULL,
  `description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `slidesOffer`
--

INSERT INTO `slidesOffer` (`id`, `idOffer`, `slide`, `description`) VALUES
(1, 1, 1, 'Крутяк'),
(2, 2, 3, 'Норм продукт'),
(3, 3, 2, 'Лайк, покупайте'),
(4, 4, 4, 'Берите'),
(5, 5, 5, 'норм');

-- --------------------------------------------------------

--
-- Структура таблицы `User`
--

CREATE TABLE `User` (
  `id` int NOT NULL,
  `Name` varchar(255) NOT NULL,
  `SecondName` varchar(255) NOT NULL,
  `NumberPhone` varchar(255) NOT NULL,
  `Score` int DEFAULT '0',
  `Email` varchar(255) NOT NULL,
  `Password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `User`
--

INSERT INTO `User` (`id`, `Name`, `SecondName`, `NumberPhone`, `Score`, `Email`, `Password`) VALUES
(36, 'Иван', 'Иванов', '+7 (214) 234 23-42', 4235, 'ivanov_ivan@mail.ru', '123123123'),
(37, 'Петр', 'Петров', '+7 (214) 234 23-42', 2342, 'petr1@ya.ru', '123456'),
(38, 'Мария', 'Орлова', '+7 (214) 234 23-42', 6345, 'masha2000@gmail.com', '12341234'),
(39, 'Олег', 'Олегов', '+7 (214) 234 23-42', 3612, 'monoleg@ya.ru', '123412345'),
(40, 'Анна', 'Кирьева', '+7 (214) 234 23-42', 3452, 'kirAnn@mail.ru', '3155513'),
(41, 'Кира', 'Касьянова', '+7 (214) 234 23-42', 4255, 'kirakira@gmail.com', '5435433'),
(42, 'Евгений', 'Чумаков', '+7 (214) 234 23-42', 3214, 'chuma@mail.ru', '12341234'),
(43, 'Алексей', 'Симаков', '+7 (214) 234 23-42', 7543, 'lexa@ya.ru', '123123123'),
(44, 'Александр', 'Мякин', '+7 (214) 234 23-42', 4236, 'myakin@bk.ru', '1412351'),
(45, 'Владимир', 'Гурьянов', '+7 (214) 234 23-42', 3212, 'home@mail.ru', '12345678'),
(46, 'terte', 'tert', '+7 (435) 453 43-53', 0, 'ete@ter', '123123');

-- --------------------------------------------------------

--
-- Структура таблицы `UserCars`
--

CREATE TABLE `UserCars` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `car_id` int NOT NULL,
  `car_color` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `UserCars`
--

INSERT INTO `UserCars` (`id`, `user_id`, `car_id`, `car_color`) VALUES
(25, 39, 2, '#473666FF');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `Admin`
--
ALTER TABLE `Admin`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `Cars`
--
ALTER TABLE `Cars`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `Cart`
--
ALTER TABLE `Cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_Product` (`id_Product`),
  ADD KEY `id_User` (`id_User`);

--
-- Индексы таблицы `Catalog`
--
ALTER TABLE `Catalog`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_Office` (`id_Office`),
  ADD KEY `id_Product` (`id_Product`);

--
-- Индексы таблицы `Employees`
--
ALTER TABLE `Employees`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_Office` (`id_Office`);

--
-- Индексы таблицы `Favourites`
--
ALTER TABLE `Favourites`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idProduct` (`idProduct`),
  ADD KEY `idUser` (`idUser`);

--
-- Индексы таблицы `Ingredients`
--
ALTER TABLE `Ingredients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idOrder` (`codeOrder`),
  ADD KEY `idProduct` (`idProduct`);

--
-- Индексы таблицы `Offers`
--
ALTER TABLE `Offers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idProduct` (`idProduct`);

--
-- Индексы таблицы `Office`
--
ALTER TABLE `Office`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_Admin` (`id_Admin`);

--
-- Индексы таблицы `Orders`
--
ALTER TABLE `Orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idUser` (`idUser`);

--
-- Индексы таблицы `Product`
--
ALTER TABLE `Product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_Type` (`id_Type`);

--
-- Индексы таблицы `ProductType`
--
ALTER TABLE `ProductType`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `Promocodes`
--
ALTER TABLE `Promocodes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idUser` (`idUser`);

--
-- Индексы таблицы `slidesOffer`
--
ALTER TABLE `slidesOffer`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idOffer` (`idOffer`);

--
-- Индексы таблицы `User`
--
ALTER TABLE `User`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `UserCars`
--
ALTER TABLE `UserCars`
  ADD PRIMARY KEY (`id`),
  ADD KEY `car_id` (`car_id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `Admin`
--
ALTER TABLE `Admin`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT для таблицы `Cars`
--
ALTER TABLE `Cars`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT для таблицы `Cart`
--
ALTER TABLE `Cart`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=249;

--
-- AUTO_INCREMENT для таблицы `Catalog`
--
ALTER TABLE `Catalog`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT для таблицы `Employees`
--
ALTER TABLE `Employees`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `Favourites`
--
ALTER TABLE `Favourites`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT для таблицы `Ingredients`
--
ALTER TABLE `Ingredients`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT для таблицы `Offers`
--
ALTER TABLE `Offers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `Office`
--
ALTER TABLE `Office`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT для таблицы `Orders`
--
ALTER TABLE `Orders`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT для таблицы `Product`
--
ALTER TABLE `Product`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT для таблицы `ProductType`
--
ALTER TABLE `ProductType`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `Promocodes`
--
ALTER TABLE `Promocodes`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=334;

--
-- AUTO_INCREMENT для таблицы `slidesOffer`
--
ALTER TABLE `slidesOffer`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `User`
--
ALTER TABLE `User`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT для таблицы `UserCars`
--
ALTER TABLE `UserCars`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `Cart`
--
ALTER TABLE `Cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`id_Product`) REFERENCES `Product` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`id_User`) REFERENCES `User` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `Catalog`
--
ALTER TABLE `Catalog`
  ADD CONSTRAINT `catalog_ibfk_1` FOREIGN KEY (`id_Product`) REFERENCES `Product` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `catalog_ibfk_2` FOREIGN KEY (`id_Office`) REFERENCES `Office` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `Employees`
--
ALTER TABLE `Employees`
  ADD CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`id_Office`) REFERENCES `Office` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `Favourites`
--
ALTER TABLE `Favourites`
  ADD CONSTRAINT `favourites_ibfk_1` FOREIGN KEY (`idProduct`) REFERENCES `Product` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `favourites_ibfk_2` FOREIGN KEY (`idUser`) REFERENCES `User` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `Ingredients`
--
ALTER TABLE `Ingredients`
  ADD CONSTRAINT `ingredients_ibfk_2` FOREIGN KEY (`idProduct`) REFERENCES `Product` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `Offers`
--
ALTER TABLE `Offers`
  ADD CONSTRAINT `offers_ibfk_1` FOREIGN KEY (`idProduct`) REFERENCES `Product` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `Office`
--
ALTER TABLE `Office`
  ADD CONSTRAINT `office_ibfk_1` FOREIGN KEY (`id_Admin`) REFERENCES `Admin` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `Orders`
--
ALTER TABLE `Orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`idUser`) REFERENCES `User` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `Product`
--
ALTER TABLE `Product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`id_Type`) REFERENCES `ProductType` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `Promocodes`
--
ALTER TABLE `Promocodes`
  ADD CONSTRAINT `promocodes_ibfk_1` FOREIGN KEY (`idUser`) REFERENCES `User` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `slidesOffer`
--
ALTER TABLE `slidesOffer`
  ADD CONSTRAINT `slidesoffer_ibfk_1` FOREIGN KEY (`idOffer`) REFERENCES `Offers` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `UserCars`
--
ALTER TABLE `UserCars`
  ADD CONSTRAINT `usercars_ibfk_1` FOREIGN KEY (`car_id`) REFERENCES `Cars` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `usercars_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `User` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
