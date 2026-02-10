-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 26-08-2025 a las 16:27:55
-- Versión del servidor: 11.4.7-MariaDB-cll-lve
-- Versión de PHP: 8.3.23

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `uoxclxvl_huv`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `procedimientos_v`
--

CREATE TABLE `procedimientos_v` (
  `id` int(11) NOT NULL,
  `placa_vehiculo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fechahora_procedimiento` datetime NOT NULL,
  `observacion` varchar(256) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `procedimientos_v`
--

INSERT INTO `procedimientos_v` (`id`, `placa_vehiculo`, `fechahora_procedimiento`, `observacion`, `created_at`, `updated_at`) VALUES
(8, 'IHQ 991', '2026-04-22 00:00:00', 'Vencimiento Soat, Por Favor Renovar Soat Vehiculo IHQ991', '2025-07-03 23:33:04', '2025-07-03 23:33:04'),
(18, 'ONK 063', '2026-02-20 00:00:00', 'Vencimiento Soat, Por Favor Renovar Soat Vehiculo - ONK 063 - IVECO', '2025-07-04 23:07:41', '2025-07-04 23:11:34'),
(19, 'OKZ 025', '2025-11-25 00:00:00', 'Vencimiento Soat, Por Favor Renovar Soat Vehiculo - OKZ 025', '2025-07-05 00:17:41', '2025-07-05 00:17:41'),
(20, 'OKZ 124', '2025-07-16 00:00:00', 'Vencimiento Soat, Por Favor Renovar Soat Vehiculo - OKZ 124', '2025-07-05 00:23:09', '2025-07-05 00:23:09'),
(21, 'IHQ 991', '2025-07-26 00:00:00', 'Vencimiento RTM, Por Favor Renovar Tecnomecanica Vehiculo - IHQ 991 BUS', '2025-07-05 00:32:53', '2025-07-05 00:32:53'),
(22, 'ONK 063', '2025-07-17 00:00:00', 'Vencimiento RTM, Por Favor Renovar Tecnomecanica Vehiculo - ONK 063 - IVECO', '2025-07-05 00:33:58', '2025-07-05 00:33:58'),
(23, 'OKZ 025', '2029-11-22 00:00:00', 'Vencimiento RTM, Por Favor Renovar Tecnomecanica Vehiculo - OKZ 025', '2025-07-05 00:40:18', '2025-07-05 00:40:18'),
(24, 'OKZ 124', '2029-07-13 00:00:00', 'Vencimiento RTM, Por Favor Renovar Tecnomecanica Vehiculo - OKZ 124', '2025-07-05 00:41:26', '2025-07-05 00:41:26');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `procedimientos_v`
--
ALTER TABLE `procedimientos_v`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_placa` (`placa_vehiculo`),
  ADD KEY `idx_fecha` (`fechahora_procedimiento`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `procedimientos_v`
--
ALTER TABLE `procedimientos_v`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
