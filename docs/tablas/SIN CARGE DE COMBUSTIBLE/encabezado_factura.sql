-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 08-09-2025 a las 11:56:37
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
-- Estructura de tabla para la tabla `encabezado_factura`
--

CREATE TABLE `encabezado_factura` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `codigo_factura` varchar(255) NOT NULL,
  `proveedor_name` varchar(255) NOT NULL,
  `fecha` date NOT NULL,
  `proveedor_tel` varchar(255) NOT NULL,
  `recibio_cliente` varchar(255) NOT NULL,
  `total_pagar` decimal(10,3) NOT NULL,
  `pdf_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `encabezado_factura`
--

INSERT INTO `encabezado_factura` (`id`, `codigo_factura`, `proveedor_name`, `fecha`, `proveedor_tel`, `recibio_cliente`, `total_pagar`, `pdf_url`, `created_at`, `updated_at`) VALUES
(6, 'FMCR6635', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 5022800.000, 'facturas/factura_FMCR6635_1748640638.pdf', '2025-05-19 18:03:09', '2025-05-30 21:30:38'),
(8, 'FMCR6637', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 5573900.000, 'facturas/factura_FMCR6637_1748623887.pdf', '2025-05-19 16:08:47', '2025-05-30 16:51:27'),
(10, 'FMCR6632', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 1134676.250, 'facturas/factura_FMCR6632_1747673816.pdf', '2025-05-19 21:56:56', '2025-05-19 23:47:46'),
(11, 'FMCR6631', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 77000.000, 'facturas/factura_FMCR6631_1747679826.pdf', '2025-05-19 23:37:06', '2025-05-19 23:47:58'),
(12, 'FMCR6633', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 274700.000, 'facturas/factura_FMCR6633_1752851307.pdf', '2025-05-19 23:47:08', '2025-07-18 14:08:27'),
(13, 'FMCR6630', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 28000.000, 'facturas/factura_FMCR6630_1747681280.pdf', '2025-05-20 00:01:20', '2025-05-20 00:01:20'),
(14, 'FMCR6629', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 237800.000, 'facturas/factura_FMCR6629_1747686772.pdf', '2025-05-20 01:32:52', '2025-05-20 01:33:20'),
(15, 'FMCR6628', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 28000.000, 'facturas/factura_FMCR6628_1747686986.pdf', '2025-05-20 01:36:26', '2025-05-20 01:36:26'),
(16, 'FMCR6626', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 2064500.000, 'facturas/factura_FMCR6626_1747692271.pdf', '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(17, 'FMCR6625', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 621900.000, 'facturas/factura_FMCR6625_1747692928.pdf', '2025-05-20 03:15:28', '2025-05-20 03:15:28'),
(18, 'FMCR6154', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 2942100.000, 'facturas/factura_FMCR6154_1747745239.pdf', '2025-05-20 17:47:19', '2025-05-20 20:28:11'),
(19, 'FMCR6155', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 1422000.000, 'facturas/factura_FMCR6155_1747756671.pdf', '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(20, 'FMCR6156', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 2637300.000, 'facturas/factura_FMCR6156_1747833255.pdf', '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(21, 'FMCR6627', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 38500.000, 'facturas/factura_FMCR6627_1747938411.pdf', '2025-05-22 18:26:51', '2025-05-22 18:26:51'),
(22, 'FMCR6639', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 3233500.000, 'facturas/factura_FMCR6639_1747939454.pdf', '2025-05-22 18:44:14', '2025-05-22 18:44:14'),
(23, 'FMCR6638', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 1496500.000, 'facturas/factura_FMCR6638_1752851169.pdf', '2025-05-22 19:47:51', '2025-07-18 14:06:09'),
(24, 'FMCR6634', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 237800.000, 'facturas/factura_FMCR6634_1747948272.pdf', '2025-05-22 21:11:12', '2025-05-23 17:20:40'),
(25, 'FMCR6636', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 1770500.000, 'facturas/factura_FMCR6636_1748003519.pdf', '2025-05-23 12:31:59', '2025-05-23 17:20:23'),
(27, 'FMCR6847', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 119800.000, 'facturas/factura_FMCR6847_1750436755.pdf', '2025-06-20 16:25:55', '2025-06-20 16:25:55'),
(28, 'FMCR6844', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 1697800.000, 'facturas/factura_FMCR6844_1750438401.pdf', '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(29, 'FMCR6837', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 366500.000, 'facturas/factura_FMCR6837_1750439449.pdf', '2025-06-20 17:10:49', '2025-06-20 17:10:49'),
(30, 'FMCR6848', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 773000.000, 'facturas/factura_FMCR6848_1750441261.pdf', '2025-06-20 17:41:01', '2025-06-20 17:41:01'),
(31, 'FMCR6845', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 54900.000, 'facturas/factura_FMCR6845_1750441517.pdf', '2025-06-20 17:45:17', '2025-06-20 17:45:17'),
(32, 'FMCR6846', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 20000.000, 'facturas/factura_FMCR6846_1750443679.pdf', '2025-06-20 18:21:19', '2025-06-20 19:39:18'),
(33, 'FMCR6841', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 1685200.000, 'facturas/factura_FMCR6841_1750446199.pdf', '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(34, 'FMCR6840', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 4476000.000, 'facturas/factura_FMCR6840_1750447863.pdf', '2025-06-20 19:31:03', '2025-06-20 19:31:03'),
(35, 'FMCR6842', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 327100.000, 'facturas/factura_FMCR6842_1750448684.pdf', '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(36, 'FMCR6849', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 3417400.000, 'facturas/factura_FMCR6849_1750452808.pdf', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(37, 'FMCR6992', 'ESTACION DE SERVICIO LA 25', '2025-06-29', '3147965989', 'Carlos Jairton Valderrama Orobios', 31736.250, 'facturas/factura_FMCR6992_1752596164.pdf', '2025-07-15 15:16:04', '2025-07-22 12:32:13'),
(38, 'FMCR7005', 'ESTACION DE SERVICIO LA 25', '2025-06-29', '3147965989', 'Carlos Jairton Valderrama Orobios', 424900.000, 'facturas/factura_FMCR7005_1752849753.pdf', '2025-07-18 13:42:33', '2025-07-18 13:42:33'),
(39, 'FMCR7004', 'ESTACION DE SERVICIO LA 25', '2025-06-29', '3147965989', 'Carlos Jairton Valderrama Orobios', 206500.000, 'facturas/factura_FMCR7004_1752850209.pdf', '2025-07-18 13:50:09', '2025-07-18 13:58:26'),
(40, 'FMCR7003', 'ESTACION DE SERVICIO LA 25', '2025-06-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 380000.000, 'facturas/factura_FMCR7003_1752850545.pdf', '2025-07-18 13:55:45', '2025-08-25 19:58:07'),
(41, 'FMCR7002', 'ESTACION DE SERVICIO LA 25', '2025-06-29', '3147965989', 'Carlos Jairton Valderrama Orobios', 490800.000, 'facturas/factura_FMCR7002_1752859622.pdf', '2025-07-18 16:27:02', '2025-07-18 16:27:02'),
(42, 'FMCR7001', 'ESTACION DE SERVICIO LA 25', '2025-06-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 36900.000, 'facturas/factura_FMCR7001_1752859924.pdf', '2025-07-18 16:32:04', '2025-08-25 19:58:54'),
(43, 'FMCR7000', 'ESTACION DE SERVICIO LA 25', '2025-06-29', '3147965989', 'Carlos Jairton Valderrama Orobios', 2433800.000, 'facturas/factura_FMCR7000_1752866817.pdf', '2025-07-18 18:25:44', '2025-07-18 18:26:57'),
(44, 'FMCR6997', 'ESTACION DE SERVICIO LA 25', '2025-06-29', '3147965989', 'Carlos Jairton Valderrama Orobios', 287600.000, 'facturas/factura_FMCR6997_1752867413.pdf', '2025-07-18 18:36:53', '2025-07-18 18:36:53'),
(45, 'FMCR6995', 'ESTACION DE SERVICIO LA 25', '2025-06-29', '3147965989', 'Carlos Jairton Valderrama Orobios', 1283100.000, 'facturas/factura_FMCR6995_1753187472.pdf', '2025-07-22 11:31:12', '2025-07-22 11:31:12'),
(46, 'FMCR7272', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 375800.000, 'facturas/factura_FMCR7272_1756157918.pdf', '2025-08-25 20:38:38', '2025-08-25 20:38:38'),
(47, 'FMCR7271', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 238000.000, 'facturas/factura_FMCR7271_1756158648.pdf', '2025-08-25 20:46:39', '2025-08-25 20:50:48'),
(48, 'FMCR7270', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 250900.000, 'facturas/factura_FMCR7270_1756158616.pdf', '2025-08-25 20:50:16', '2025-08-25 20:50:16'),
(49, 'FMCR7269', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 638200.000, 'facturas/factura_FMCR7269_1756214356.pdf', '2025-08-26 12:19:16', '2025-08-26 12:19:16'),
(50, 'FMCR7273', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 499800.000, 'facturas/factura_FMCR7273_1756216123.pdf', '2025-08-26 12:27:34', '2025-08-26 12:48:43'),
(51, 'FMCR7265', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 555900.000, 'facturas/factura_FMCR7265_1756215443.pdf', '2025-08-26 12:37:23', '2025-08-26 12:37:23'),
(52, 'FMCR7266', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 28000.000, 'facturas/factura_FMCR7266_1756215715.pdf', '2025-08-26 12:41:55', '2025-08-26 12:41:55'),
(53, 'FMCR7267', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 90000.000, 'facturas/factura_FMCR7267_1756216000.pdf', '2025-08-26 12:46:40', '2025-08-26 12:46:40'),
(54, 'FMCR7274', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 522300.000, 'facturas/factura_FMCR7274_1756216416.pdf', '2025-08-26 12:53:36', '2025-08-26 12:53:36'),
(55, 'FMCR7275', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 84500.000, 'facturas/factura_FMCR7275_1756221067.pdf', '2025-08-26 14:11:07', '2025-08-26 14:11:07'),
(56, 'FMCR7276', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 250700.000, 'facturas/factura_FMCR7276_1756221351.pdf', '2025-08-26 14:14:46', '2025-08-26 14:15:51'),
(57, 'FMCR7277', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 28000.000, 'facturas/factura_FMCR7277_1756221730.pdf', '2025-08-26 14:21:39', '2025-08-26 14:22:10'),
(58, 'FMCR7278', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 382200.000, 'facturas/factura_FMCR7278_1756222278.pdf', '2025-08-26 14:31:18', '2025-08-26 14:31:18'),
(59, 'FMCR7280', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 66500.000, 'facturas/factura_FMCR7280_1756222623.pdf', '2025-08-26 14:36:16', '2025-08-26 14:37:03'),
(60, 'FMCR7281', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 2311200.000, 'facturas/factura_FMCR7281_1756228536.pdf', '2025-08-26 16:15:36', '2025-08-26 16:15:36'),
(61, 'FMCR7282', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 221400.000, 'facturas/factura_FMCR7282_1756228686.pdf', '2025-08-26 16:18:06', '2025-08-26 17:19:42'),
(63, 'FMCR7268', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 38500.000, 'facturas/factura_FMCR7268_1756238561.pdf', '2025-08-26 19:02:41', '2025-08-26 19:02:41'),
(64, 'FMCR7464', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 413000.000, 'facturas/factura_FMCR7464_1757082274.pdf', '2025-09-05 13:24:34', '2025-09-05 13:25:25'),
(65, 'FMCR7465', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 38500.000, 'facturas/factura_FMCR7465_1757083234.pdf', '2025-09-05 13:40:34', '2025-09-05 13:41:21'),
(66, 'FMCR7466', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 26366.250, 'facturas/factura_FMCR7466_1757083564.pdf', '2025-09-05 13:46:04', '2025-09-05 13:56:18'),
(67, 'FMCR7468', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 38500.000, 'facturas/factura_FMCR7468_1757096495.pdf', '2025-09-05 17:21:35', '2025-09-05 17:21:35'),
(68, 'FMCR7470', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 250700.000, 'facturas/factura_FMCR7470_1757096887.pdf', '2025-09-05 17:28:07', '2025-09-05 17:28:07'),
(69, 'FMCR7472', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 33800.000, 'facturas/factura_FMCR7472_1757097040.pdf', '2025-09-05 17:30:40', '2025-09-05 17:30:40'),
(70, 'FMCR7473', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 657600.000, 'facturas/factura_FMCR7473_1757097243.pdf', '2025-09-05 17:34:03', '2025-09-05 17:34:03'),
(72, 'FMCR7475', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 1581000.000, 'facturas/factura_FMCR7475_1757098880.pdf', '2025-09-05 18:01:20', '2025-09-05 18:02:12'),
(73, 'FMCR7476', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 349600.000, 'facturas/factura_FMCR7476_1757099334.pdf', '2025-09-05 18:08:54', '2025-09-05 18:08:54'),
(74, 'FMCR7477', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 686700.000, 'facturas/factura_FMCR7477_1757100857.pdf', '2025-09-05 18:34:17', '2025-09-05 18:34:17'),
(75, 'FMCR7478', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 119000.000, 'facturas/factura_FMCR7478_1757101029.pdf', '2025-09-05 18:37:09', '2025-09-05 18:37:09');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `encabezado_factura`
--
ALTER TABLE `encabezado_factura`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `encabezado_factura_codigo_factura_unique` (`codigo_factura`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `encabezado_factura`
--
ALTER TABLE `encabezado_factura`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
