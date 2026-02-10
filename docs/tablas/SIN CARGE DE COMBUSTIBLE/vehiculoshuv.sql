-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 08-09-2025 a las 11:57:25
-- Versión del servidor: 11.4.7-MariaDB-cll-lve
-- Versión de PHP: 8.3.25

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
-- Estructura de tabla para la tabla `vehiculoshuv`
--

CREATE TABLE `vehiculoshuv` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `placa` varchar(255) NOT NULL,
  `marca` varchar(255) NOT NULL,
  `modelo` varchar(255) NOT NULL,
  `estado` varchar(255) NOT NULL,
  `tipo_vehiculo` varchar(50) DEFAULT NULL,
  `RTM_Vence` date DEFAULT NULL,
  `SOAT_Vence` date DEFAULT NULL,
  `serv_centro_costo` varchar(50) DEFAULT NULL,
  `combustible` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `vehiculoshuv`
--

INSERT INTO `vehiculoshuv` (`id`, `placa`, `marca`, `modelo`, `estado`, `tipo_vehiculo`, `RTM_Vence`, `SOAT_Vence`, `serv_centro_costo`, `combustible`, `created_at`, `updated_at`) VALUES
(7, 'OKZ 122', 'SUSUKI', '2024', 'Activo', 'Automovil', '2028-01-01', '2026-07-15', '01prueba', 'GASOLINA', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(8, 'OKZ 123', 'SUSUKI', '2024', 'Activo', 'Automovil', '2028-01-01', '2026-07-15', '01prueba', 'GASOLINA', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(9, 'OKZ 126', 'SUSUKI', '2024', 'Activo', 'Automovil', '2028-01-01', '2026-07-15', '01prueba', 'GASOLINA', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(10, 'ONK 436', 'HYUNDAI', '2012', 'Activo', 'Automovil', '2025-07-10', '2026-03-28', '01prueba', 'GASOLINA', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(11, 'ONL 288', 'TOYOTA', '2019', 'Activo', 'Campero', '2025-05-01', '2025-07-01', '01prueba', 'DIESEL', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(12, 'OYL 604', 'CHEVROLET', '1995', 'Activo', 'Kodiak', '1998-01-01', '1998-01-01', '01prueba', 'GASOLINA', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(13, 'ONK 063', 'IVECO', '2008', 'Activo', 'Microbus', '2025-07-16', '2026-02-20', '01prueba', 'DIESEL', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(14, 'IHQ 991', 'CHEVROLET', '2016', 'Activo', 'Bus', '2025-07-25', '2025-04-22', '1063', 'Diesel', '2025-05-12 05:00:00', '2025-05-23 17:23:43'),
(15, 'OKZ 025', 'CHEVROLET', '2022', 'Activo', 'Furgon', '2025-10-31', '2025-07-15', '01prueba', 'DIESEL', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(16, 'OKZ 124', 'SUSUKI', '2024', 'Activo', 'Automovil', '2028-01-01', '2026-07-15', '01prueba', 'GASOLINA', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(17, 'ONL 031', 'CHEVROLET', '2017', 'Activo', 'Furgon', '2025-10-10', '2025-09-10', '01prueba', 'GASOLINA', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(18, 'OJZ 692', 'NISSAN', '2024', 'Activo', 'Furgon', '2028-01-01', '2025-11-11', '01prueba', 'GASOLINA', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(19, 'ONI 917', 'IVECO', '2007', 'Activo', 'Microbus', '2025-11-20', '2026-03-24', '01prueba', 'DIESEL', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(20, 'ONL 115', 'RENAULT', '2017', 'Activo', 'Microbus', '2025-05-01', '2025-08-07', '01prueba', 'DIESEL', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(21, 'ONL 340', 'NISSAN', '2020', 'Activo', 'Microbus', '2025-12-09', '2025-12-08', '01prueba', 'DIESEL', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(23, 'OJZ 729', 'TOYOTA', '2024', 'Activo', 'Microbus', '2028-01-01', '2025-12-20', '01prueba', 'GASOLINA', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(24, 'OJZ 733', 'TOYOTA', '2024', 'Activo', 'Ambulancia', '2028-01-01', '2025-12-20', '01prueba', 'GASOLINA', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(25, 'ONI 876', 'IVECO', '2008', 'Activo', 'Microbus', '2025-06-20', '2026-03-23', '01prueba', 'DIESEL', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(26, 'ONI 996', 'HYUNDAI', '2008', 'Activo', 'Microbus', '2025-11-12', '2026-02-13', '01prueba', 'DIESEL', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(27, 'OTM 020', 'TOYOTA', '2000', 'Activo', 'Furgon', '2025-09-27', '2025-06-19', '1550', 'Gasolina', '2025-05-12 05:00:00', '2025-05-22 20:30:10'),
(28, 'OJZ 750', 'MERCEDES', '2025', 'Activo', 'Buseta', '2029-01-01', '2026-03-21', '01prueba', 'DIESEL', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(29, 'OKZ 125', 'SUSUKI', '2024', 'Activo', 'Automovil', '2028-01-01', '2026-07-15', '01prueba', 'GASOLINA', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(30, 'ONK 140', 'FORD ESCAPE', '2010', 'Activo', 'CAMPERO', '2025-05-19', '2025-05-19', '1707', 'Gasolina', '2025-05-19 23:59:08', '2025-05-19 23:59:08'),
(31, 'PLANTA', 'PLANTA', '2018', 'Activo', 'FIJO', '2030-12-31', '2025-12-31', '1202', 'Diesel', '2025-05-22 18:42:20', '2025-05-22 18:42:20'),
(32, 'EXTINTOR', 'ESTACION DE SERVICIO LA 25', '2025', 'Activo', 'VARIOS', '2026-08-05', '2026-08-05', '1550', 'UREA - Diesel', '2025-09-05 13:20:08', '2025-09-05 13:20:08');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `vehiculoshuv`
--
ALTER TABLE `vehiculoshuv`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vehiculoshuv_placa_unique` (`placa`),
  ADD UNIQUE KEY `idx_placa_unique` (`placa`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `vehiculoshuv`
--
ALTER TABLE `vehiculoshuv`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
