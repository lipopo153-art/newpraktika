-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3307
-- Время создания: Дек 17 2026 г., 17:38
-- Версия сервера: 8.4.6
-- Версия PHP: 8.4.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `up7_clinic`
--

-- --------------------------------------------------------

--
-- Структура таблицы `appointment`
--

CREATE TABLE `appointment` (
  `appointment_id` int UNSIGNED NOT NULL,
  `patient_id` int UNSIGNED NOT NULL,
  `doctor_id` int UNSIGNED NOT NULL,
  `appointment_date` date NOT NULL,
  `status` varchar(25) NOT NULL DEFAULT 'запланирован'
) ;

--
-- Дамп данных таблицы `appointment`
--

INSERT INTO `appointment` (`appointment_id`, `patient_id`, `doctor_id`, `appointment_date`, `status`) VALUES
(1, 1, 1, '2027-01-11', 'запланирован'),
(2, 2, 2, '2027-01-12', 'завершён'),
(3, 1, 3, '2027-01-14', 'отменён'),
(4, 3, 1, '2027-01-17', 'запланирован'),
(5, 4, 2, '2027-01-20', 'завершён'),
(6, 2, 1, '2027-01-23', 'запланирован');

-- --------------------------------------------------------

--
-- Структура таблицы `appointment_service`
--

CREATE TABLE `appointment_service` (
  `appointment_id` int UNSIGNED NOT NULL,
  `service_id` int UNSIGNED NOT NULL,
  `quoted_fee` decimal(10,2) NOT NULL
) ;

--
-- Дамп данных таблицы `appointment_service`
--

INSERT INTO `appointment_service` (`appointment_id`, `service_id`, `quoted_fee`) VALUES
(1, 1, 1200.00),
(1, 2, 300.00),
(2, 2, 850.00),
(2, 3, 1050.00),
(3, 1, 250.00),
(4, 3, 450.00),
(5, 2, 700.00),
(6, 1, 400.00);

-- --------------------------------------------------------

--
-- Структура таблицы `doctor`
--

CREATE TABLE `doctor` (
  `doctor_id` int UNSIGNED NOT NULL,
  `display_name` varchar(100) NOT NULL,
  `specialty` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `doctor`
--

INSERT INTO `doctor` (`doctor_id`, `display_name`, `specialty`) VALUES
(1, 'Врач К-01', 'Терапия'),
(2, 'Врач К-02', 'Офтальмология'),
(3, 'Врач К-03', 'Неврология');

-- --------------------------------------------------------

--
-- Структура таблицы `patient`
--

CREATE TABLE `patient` (
  `patient_id` int UNSIGNED NOT NULL,
  `card_no` varchar(14) NOT NULL,
  `display_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `patient`
--

INSERT INTO `patient` (`patient_id`, `card_no`, `display_name`) VALUES
(1, 'U11-001', 'Пациент А-01'),
(2, 'U11-002', 'Пациент А-02'),
(3, 'U11-003', 'Пациент А-03'),
(4, 'U11-004', 'Пациент А-04'),
(5, 'U11-005', 'Пациент А-05');

-- --------------------------------------------------------

--
-- Структура таблицы `patient_contact`
--

CREATE TABLE `patient_contact` (
  `patient_id` int UNSIGNED NOT NULL,
  `preferred_channel` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `patient_contact`
--

INSERT INTO `patient_contact` (`patient_id`, `preferred_channel`) VALUES
(1, 'телефон'),
(2, 'электронная почта'),
(3, 'лично'),
(4, 'телефон'),
(5, 'лично');

-- --------------------------------------------------------

--
-- Структура таблицы `service`
--

CREATE TABLE `service` (
  `service_id` int UNSIGNED NOT NULL,
  `service_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `service`
--

INSERT INTO `service` (`service_id`, `service_name`) VALUES
(3, 'Оформление справки'),
(1, 'Первичная консультация'),
(2, 'Повторный приём');

-- --------------------------------------------------------

--
-- Дублирующая структура для представления `v_work_queue`
-- (См. Ниже фактическое представление)
--
CREATE TABLE `v_work_queue` (
`appointment_date` date
,`appointment_id` int unsigned
,`staff_name` varchar(100)
,`status` varchar(25)
,`subject_name` varchar(100)
);

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `appointment`
--
ALTER TABLE `appointment`
  ADD PRIMARY KEY (`appointment_id`),
  ADD KEY `fk_11_subject` (`patient_id`),
  ADD KEY `fk_11_staff` (`doctor_id`);

--
-- Индексы таблицы `appointment_service`
--
ALTER TABLE `appointment_service`
  ADD PRIMARY KEY (`appointment_id`,`service_id`),
  ADD KEY `fk_11_catalog` (`service_id`);

--
-- Индексы таблицы `doctor`
--
ALTER TABLE `doctor`
  ADD PRIMARY KEY (`doctor_id`);

--
-- Индексы таблицы `patient`
--
ALTER TABLE `patient`
  ADD PRIMARY KEY (`patient_id`),
  ADD UNIQUE KEY `uq_11_code` (`card_no`);

--
-- Индексы таблицы `patient_contact`
--
ALTER TABLE `patient_contact`
  ADD PRIMARY KEY (`patient_id`);

--
-- Индексы таблицы `service`
--
ALTER TABLE `service`
  ADD PRIMARY KEY (`service_id`),
  ADD UNIQUE KEY `uq_11_item` (`service_name`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `appointment`
--
ALTER TABLE `appointment`
  MODIFY `appointment_id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `doctor`
--
ALTER TABLE `doctor`
  MODIFY `doctor_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `patient`
--
ALTER TABLE `patient`
  MODIFY `patient_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `service`
--
ALTER TABLE `service`
  MODIFY `service_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

-- --------------------------------------------------------

--
-- Структура для представления `v_work_queue`
--
DROP TABLE IF EXISTS `v_work_queue`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `v_work_queue`  AS SELECT `a`.`appointment_id` AS `appointment_id`, `a`.`appointment_date` AS `appointment_date`, `a`.`status` AS `status`, `b`.`display_name` AS `subject_name`, `c`.`display_name` AS `staff_name` FROM ((`appointment` `a` join `patient` `b` on((`b`.`patient_id` = `a`.`patient_id`))) join `doctor` `c` on((`c`.`doctor_id` = `a`.`doctor_id`))) ;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `appointment`
--
ALTER TABLE `appointment`
  ADD CONSTRAINT `fk_11_staff` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`doctor_id`),
  ADD CONSTRAINT `fk_11_subject` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`);

--
-- Ограничения внешнего ключа таблицы `appointment_service`
--
ALTER TABLE `appointment_service`
  ADD CONSTRAINT `fk_11_catalog` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`),
  ADD CONSTRAINT `fk_11_parent` FOREIGN KEY (`appointment_id`) REFERENCES `appointment` (`appointment_id`);

--
-- Ограничения внешнего ключа таблицы `patient_contact`
--
ALTER TABLE `patient_contact`
  ADD CONSTRAINT `fk_11_profile` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
