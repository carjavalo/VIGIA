-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 02-07-2025 a las 19:44:06
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `veihuv`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `action_type` varchar(255) NOT NULL,
  `entity_type` varchar(255) NOT NULL,
  `entity_id` bigint(20) UNSIGNED DEFAULT NULL,
  `details` text DEFAULT NULL,
  `ip_address` varchar(255) NOT NULL,
  `user_agent` text NOT NULL,
  `session_id` varchar(255) DEFAULT NULL,
  `device_type` varchar(255) DEFAULT NULL,
  `browser` varchar(255) DEFAULT NULL,
  `platform` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `request_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`request_data`)),
  `status` varchar(255) NOT NULL DEFAULT 'success',
  `duration_ms` int(11) DEFAULT NULL,
  `module` varchar(255) DEFAULT NULL,
  `sub_action` varchar(255) DEFAULT NULL,
  `is_suspicious` tinyint(1) NOT NULL DEFAULT 0,
  `risk_factors` text DEFAULT NULL,
  `action_time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `role_name`, `action_type`, `entity_type`, `entity_id`, `details`, `ip_address`, `user_agent`, `session_id`, `device_type`, `browser`, `platform`, `location`, `request_data`, `status`, `duration_ms`, `module`, `sub_action`, `is_suspicious`, `risk_factors`, `action_time`, `created_at`, `updated_at`) VALUES
(1, 5, NULL, 'create', 'users', 6, 'Usuario creado: Daniver Torres Campaz', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-16 23:28:05', '2025-04-16 23:28:05', '2025-04-16 23:28:05'),
(2, 5, NULL, 'create', 'vehiculos', 5, 'Vehículo creado: PBO869 KIA RENEGADE', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-17 01:08:30', '2025-04-17 01:08:30', '2025-04-17 01:08:30'),
(3, 5, NULL, 'create', 'vehiculos', 6, 'Vehículo creado: MLR789 DAEWOOD TICO', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-21 18:16:19', '2025-04-21 18:16:19', '2025-04-21 18:16:19'),
(4, 5, NULL, 'update', 'vehiculoshuv', 4, 'Actualización de vehículo: MAZDA 323NX (Placa: PRR622)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-21 19:00:21', '2025-04-21 19:00:21', '2025-04-21 19:00:21'),
(5, 5, NULL, 'create', 'insumos', 3, 'Creación de insumo: LLANTA RADIAL (Código: 2KH3)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-21 19:08:08', '2025-04-21 19:08:08', '2025-04-21 19:08:08'),
(6, 5, NULL, 'update', 'insumos', 3, 'Actualización de insumo: LLANTA RADIAL (Código: 2KH3)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-21 19:08:55', '2025-04-21 19:08:55', '2025-04-21 19:08:55'),
(7, 5, NULL, 'delete', 'insumos', 3, 'Eliminación de insumo: LLANTA RADIAL (Código: 2KH3)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-21 19:23:18', '2025-04-21 19:23:18', '2025-04-21 19:23:18'),
(8, 5, NULL, 'update', 'vehiculoshuv', 6, 'Actualización de vehículo: DAEWOOD TICO (Placa: MLL789)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-21 19:25:54', '2025-04-21 19:25:54', '2025-04-21 19:25:54'),
(9, 5, NULL, 'update', 'vehiculoshuv', 6, 'Actualización de vehículo: DAEWOOD TICO (Placa: MLO789)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-21 19:26:31', '2025-04-21 19:26:31', '2025-04-21 19:26:31'),
(10, 5, NULL, 'update', 'vehiculoshuv', 6, 'Actualización de vehículo: DAEWOOD TICO (Placa: MLR789)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-21 19:26:43', '2025-04-21 19:26:43', '2025-04-21 19:26:43'),
(11, 5, NULL, 'update', 'vehiculoshuv', 6, 'Actualización de vehículo: DAEWOOD TICO (Placa: AAA389)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-21 19:28:44', '2025-04-21 19:28:44', '2025-04-21 19:28:44'),
(15, 5, NULL, 'update', 'users', 6, 'Actualización de usuario: Daniver Torres (ID: 6). Cambios: role_id: 3 → 2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-21 20:58:17', '2025-04-21 20:58:17', '2025-04-21 20:58:17'),
(16, 5, NULL, 'update', 'users', 6, 'Actualización de usuario: Daniver Torres (ID: 6)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-21 20:59:26', '2025-04-21 20:59:26', '2025-04-21 20:59:26'),
(17, 5, NULL, 'update', 'users', 6, 'Actualización de usuario: Daniver Torres (ID: 6). Cambios: role_id: 2 → 3', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-21 20:59:41', '2025-04-21 20:59:41', '2025-04-21 20:59:41'),
(18, 5, NULL, 'update', 'insumos', 2, 'Actualización de insumo: LAVADO (Código: DK503)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-21 21:43:19', '2025-04-21 21:43:19', '2025-04-21 21:43:19'),
(19, 5, NULL, 'create', 'users', 7, 'Usuario creado: Pepito Perez (Email: pepito@gmail.com)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-22 01:36:11', '2025-04-22 01:36:11', '2025-04-22 01:36:11'),
(20, 5, NULL, 'create', 'insumos', 5, 'Creación de insumo: LAVADO MOTOR (Código: CO034)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-22 01:39:01', '2025-04-22 01:39:01', '2025-04-22 01:39:01'),
(21, 5, NULL, 'update', 'insumos', 2, 'Actualización de insumo: LAVADO (Código: DK503)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-22 01:39:38', '2025-04-22 01:39:38', '2025-04-22 01:39:38'),
(22, 5, NULL, 'update', 'users', 7, 'Actualización de usuario: Pepito Perez (ID: 7)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-22 02:16:30', '2025-04-22 02:16:30', '2025-04-22 02:16:30'),
(23, 5, NULL, 'create', 'insumos', 6, 'Creación de insumo: LLANTA (Código: C0023)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-22 02:25:37', '2025-04-22 02:25:37', '2025-04-22 02:25:37'),
(24, 5, NULL, 'update', 'vehiculoshuv', 4, 'Actualización de vehículo: MAZDA 323NX 2009 (Placa: PRR622)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-23 01:38:48', '2025-04-23 01:38:48', '2025-04-23 01:38:48'),
(25, 5, NULL, 'update', 'vehiculoshuv', 5, 'Actualización de vehículo: KIA RENEGADE 2019 (Placa: PBL869)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-23 01:39:16', '2025-04-23 01:39:16', '2025-04-23 01:39:16'),
(26, 5, NULL, 'update', 'vehiculoshuv', 1, 'Actualización de vehículo: RENAULT DUSTER 2015 (Placa: ICU307)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-23 01:39:39', '2025-04-23 01:39:39', '2025-04-23 01:39:39'),
(27, 5, NULL, 'update', 'vehiculoshuv', 2, 'Actualización de vehículo: RENAULT AVEO 2006 (Placa: COI037)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-23 01:40:07', '2025-04-23 01:40:07', '2025-04-23 01:40:07'),
(28, 5, NULL, 'update', 'vehiculoshuv', 6, 'Actualización de vehículo: FOTON SALVAGE JEP 2022 (Placa: AAA389)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-23 01:40:43', '2025-04-23 01:40:43', '2025-04-23 01:40:43'),
(29, 5, NULL, 'create', 'facturas', 5, 'Factura creada: FACT0005 - Proveedor: Pepito Perez Boco - Total: $77,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-23 01:55:07', '2025-04-23 01:55:07', '2025-04-23 01:55:07'),
(30, 5, NULL, 'create', 'detalles_factura', 6, 'Detalle añadido a factura FACT0005 - Insumo: LAVADO - Vehículo: ICU307', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-23 01:55:07', '2025-04-23 01:55:07', '2025-04-23 01:55:07'),
(31, 5, NULL, 'create', 'detalles_factura', 7, 'Detalle añadido a factura FACT0005 - Insumo: LAVADO MOTOR - Vehículo: ICU307', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-23 01:55:07', '2025-04-23 01:55:07', '2025-04-23 01:55:07'),
(32, 5, NULL, 'details', 'facturas', 5, 'Detalles de factura FACT0005: Insumo: LAVADO - Vehículo: ICU307 - Cantidad: 1 - Total: $42,000.00 | Insumo: LAVADO MOTOR - Vehículo: ICU307 - Cantidad: 1 - Total: $35,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-23 01:55:07', '2025-04-23 01:55:07', '2025-04-23 01:55:07'),
(33, 5, NULL, 'update', 'facturas', 4, 'Factura FACT004 modificada - Recibido por: Carlos Jairton Valderrama Orobios → Kevin David Chavarros', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-23 02:40:00', '2025-04-23 02:40:00', '2025-04-23 02:40:00'),
(34, 5, NULL, 'update', 'detalles_factura', 4, 'Detalle de factura FACT003 actualizado - Insumo: LLANTA → LLANTA, Vehículo: AAA389 → ICU307, Valor unitario: $185,000.00 → $900,000.00, Total parcial: $185,000.00 → $900,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-23 02:41:26', '2025-04-23 02:41:26', '2025-04-23 02:41:26'),
(35, 5, NULL, 'update', 'facturas', 3, 'Total de factura FACT003 actualizado - Total: $185,000.00 → $900,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-04-23 02:41:26', '2025-04-23 02:41:26', '2025-04-23 02:41:26'),
(36, 5, NULL, 'create', 'insumos', 123, 'Creación de insumo: MECANICA CAMBIO EMBRAGUE DISCOS DE CLUTCH (Código: 13054)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 16:44:09', '2025-05-19 16:44:09', '2025-05-19 16:44:09'),
(37, 5, NULL, 'create', 'insumos', 124, 'Creación de insumo: KIT EMBRAGUE ORIGINAL O DISCOS DE CLUTCH Y EMPAQUES (Código: 70319)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:07:02', '2025-05-19 17:07:02', '2025-05-19 17:07:02'),
(38, 5, NULL, 'update', 'insumos', 123, 'Actualización de insumo: MECANICA CAMBIO EMBRAGUE DISCOS DE CLUTCH (Código: 13054)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:07:38', '2025-05-19 17:07:38', '2025-05-19 17:07:38'),
(39, 5, NULL, 'create', 'insumos', 125, 'Creación de insumo: CORRECCION FALLA ELECTRICA CAMBIO DE BOMBILLOS FAROLAS STOP DIRECCIONALES (Código: 7415)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:10:41', '2025-05-19 17:10:41', '2025-05-19 17:10:41'),
(40, 5, NULL, 'create', 'insumos', 126, 'Creación de insumo: TROMPO REVERSA NHR (Código: 70239)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:12:46', '2025-05-19 17:12:46', '2025-05-19 17:12:46'),
(41, 5, NULL, 'create', 'insumos', 127, 'Creación de insumo: FUSIBLE AUTO 15AMP SYSCOM (Código: 7181)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:16:08', '2025-05-19 17:16:08', '2025-05-19 17:16:08'),
(42, 5, NULL, 'create', 'insumos', 128, 'Creación de insumo: ACEITE HAVOLINE GEAR OIL 60W90 1/4 (Código: 1015)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:16:57', '2025-05-19 17:16:57', '2025-05-19 17:16:57'),
(43, 5, NULL, 'create', 'insumos', 129, 'Creación de insumo: GRASA MARFAK HEAVY DUTY 2 LIBRA (Código: 1092)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:17:53', '2025-05-19 17:17:53', '2025-05-19 17:17:53'),
(44, 5, NULL, 'create', 'insumos', 130, 'Creación de insumo: MECANICA CAMBIO CRUCETA DE TRANSMISION O EJES (Código: 70110)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:20:26', '2025-05-19 17:20:26', '2025-05-19 17:20:26'),
(45, 5, NULL, 'create', 'insumos', 131, 'Creación de insumo: CRUCETA CARDAN (Código: 70212)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:26:00', '2025-05-19 17:26:00', '2025-05-19 17:26:00'),
(46, 5, NULL, 'create', 'insumos', 132, 'Creación de insumo: ACEITE HAVOLINE MERCON DEXRON III 1/4 (Código: 1022)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:27:25', '2025-05-19 17:27:25', '2025-05-19 17:27:25'),
(47, 5, NULL, 'create', 'insumos', 133, 'Creación de insumo: LAVADO RASQUETEADO CAMIONETA (Código: 14019)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:35:08', '2025-05-19 17:35:08', '2025-05-19 17:35:08'),
(48, 5, NULL, 'create', 'insumos', 134, 'Creación de insumo: LAVADO MOTOR (Código: 14010)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:37:06', '2025-05-19 17:37:06', '2025-05-19 17:37:06'),
(49, 5, NULL, 'create', 'insumos', 135, 'Creación de insumo: LAVADA MICRO BUS O CAMPERO CON SHAMPOO (Código: 14049)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:38:45', '2025-05-19 17:38:45', '2025-05-19 17:38:45'),
(50, 5, NULL, 'create', 'users', 8, 'Usuario creado: ESTACION DE SERVICIO (Email: estaciondeserviciola25@gmail.com)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:51:02', '2025-05-19 17:51:02', '2025-05-19 17:51:02'),
(51, 5, NULL, 'update', 'users', 8, 'Actualización de usuario: ESTACION DE SERVICIO (ID: 8). Cambios: identification_number:  → 16715284-2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 17:53:21', '2025-05-19 17:53:21', '2025-05-19 17:53:21'),
(52, 5, NULL, 'create', 'facturas', 6, 'Factura creada: FMCR6635 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $5,022,800.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 18:03:09', '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(53, 5, NULL, 'create', 'detalles_factura', 8, 'Detalle añadido a factura FMCR6635 - Insumo: MECANICA CAMBIO EMBRAGUE DISCOS DE CLUTCH - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 18:03:09', '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(54, 5, NULL, 'create', 'detalles_factura', 9, 'Detalle añadido a factura FMCR6635 - Insumo: KIT EMBRAGUE ORIGINAL O DISCOS DE CLUTCH Y EMPAQUES - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 18:03:09', '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(55, 5, NULL, 'create', 'detalles_factura', 10, 'Detalle añadido a factura FMCR6635 - Insumo: CORRECCION FALLA ELECTRICA CAMBIO DE BOMBILLOS FAROLAS STOP DIRECCIONALES - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 18:03:09', '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(56, 5, NULL, 'create', 'detalles_factura', 11, 'Detalle añadido a factura FMCR6635 - Insumo: TROMPO REVERSA NHR - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 18:03:09', '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(57, 5, NULL, 'create', 'detalles_factura', 12, 'Detalle añadido a factura FMCR6635 - Insumo: FUSIBLE AUTO 15AMP SYSCOM - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 18:03:09', '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(58, 5, NULL, 'create', 'detalles_factura', 13, 'Detalle añadido a factura FMCR6635 - Insumo: ACEITE HAVOLINE GEAR OIL 60W90 1/4 - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 18:03:09', '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(59, 5, NULL, 'create', 'detalles_factura', 14, 'Detalle añadido a factura FMCR6635 - Insumo: GRASA MARFAK HEAVY DUTY 2 LIBRA - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 18:03:09', '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(60, 5, NULL, 'create', 'detalles_factura', 15, 'Detalle añadido a factura FMCR6635 - Insumo: MECANICA CAMBIO CRUCETA DE TRANSMISION O EJES - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 18:03:09', '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(61, 5, NULL, 'create', 'detalles_factura', 16, 'Detalle añadido a factura FMCR6635 - Insumo: CRUCETA CARDAN - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 18:03:09', '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(62, 5, NULL, 'create', 'detalles_factura', 17, 'Detalle añadido a factura FMCR6635 - Insumo: ACEITE HAVOLINE MERCON DEXRON III 1/4 - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 18:03:09', '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(63, 5, NULL, 'create', 'detalles_factura', 18, 'Detalle añadido a factura FMCR6635 - Insumo: LAVADO RASQUETEADO CAMIONETA - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 18:03:09', '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(64, 5, NULL, 'create', 'detalles_factura', 19, 'Detalle añadido a factura FMCR6635 - Insumo: LAVADO MOTOR - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 18:03:09', '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(65, 5, NULL, 'create', 'detalles_factura', 20, 'Detalle añadido a factura FMCR6635 - Insumo: LAVADA MICRO BUS O CAMPERO CON SHAMPOO - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 18:03:09', '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(66, 5, NULL, 'create', 'insumos', 136, 'Creación de insumo: ACEITE URSA SUPER PLUS SAE 15W40 GALON (Código: 1020)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:02:40', '2025-05-19 19:02:40', '2025-05-19 19:02:40'),
(67, 5, NULL, 'update', 'insumos', 116, 'Actualización de insumo: FILTRO COMBUSTIBLE A5368 NISSAN URBAN (Código: 76199)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:04:05', '2025-05-19 19:04:05', '2025-05-19 19:04:05'),
(68, 5, NULL, 'create', 'insumos', 137, 'Creación de insumo: ACEITE CHEVRON DELO 15W 40 GALON (Código: 1048)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:05:21', '2025-05-19 19:05:21', '2025-05-19 19:05:21'),
(69, 5, NULL, 'create', 'insumos', 138, 'Creación de insumo: DESPICHADA, CAMBIO Y/O ROTACION LLANTAS (Código: 15018)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:06:56', '2025-05-19 19:06:56', '2025-05-19 19:06:56'),
(70, 5, NULL, 'update', 'insumos', 135, 'Actualización de insumo: LAVADO MICRO BUS O CAMPERO CON SHAMPOO (Código: 14049)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:07:35', '2025-05-19 19:07:35', '2025-05-19 19:07:35'),
(71, 5, NULL, 'create', 'insumos', 139, 'Creación de insumo: LAVADO SENCILLO VEHICULO (Código: 14020)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:08:29', '2025-05-19 19:08:29', '2025-05-19 19:08:29'),
(72, 5, NULL, 'create', 'insumos', 140, 'Creación de insumo: ALINEACION  Y  BALANCEOS LLANTAS (Código: 10006)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:09:52', '2025-05-19 19:09:52', '2025-05-19 19:09:52'),
(73, 5, NULL, 'create', 'insumos', 141, 'Creación de insumo: MECANICA CAMBIO PASTILLAS Y/O MANTENIMIENTO FRENOS (Código: 13023)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:11:53', '2025-05-19 19:11:53', '2025-05-19 19:11:53'),
(74, 5, NULL, 'create', 'insumos', 142, 'Creación de insumo: JUEGO PASTILLAS VEHICULO (Código: 70024)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:15:48', '2025-05-19 19:15:48', '2025-05-19 19:15:48'),
(75, 5, NULL, 'create', 'insumos', 143, 'Creación de insumo: BOMBILLO H7 12V 100W (Código: 7009)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:17:35', '2025-05-19 19:17:35', '2025-05-19 19:17:35'),
(76, 5, NULL, 'create', 'insumos', 144, 'Creación de insumo: ABRAZADERA PLASTICA (Código: 7053)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:18:58', '2025-05-19 19:18:58', '2025-05-19 19:18:58'),
(77, 5, NULL, 'create', 'insumos', 145, 'Creación de insumo: LIMPIEZA Y/O MANTENIMIENTO  PIEZAS (Código: 12001)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:22:00', '2025-05-19 19:22:00', '2025-05-19 19:22:00'),
(78, 5, NULL, 'create', 'insumos', 146, 'Creación de insumo: LLANTA MICHELIN 195/80 R15AGILIS (Código: 4118)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:23:46', '2025-05-19 19:23:46', '2025-05-19 19:23:46'),
(79, 5, NULL, 'create', 'insumos', 147, 'Creación de insumo: VALVULA SEMILUJO (Código: 6138)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:25:26', '2025-05-19 19:25:26', '2025-05-19 19:25:26'),
(80, 5, NULL, 'create', 'insumos', 148, 'Creación de insumo: JUEGO DE PLUMILLAS (Código: 7150)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:26:47', '2025-05-19 19:26:47', '2025-05-19 19:26:47'),
(81, 5, NULL, 'create', 'insumos', 149, 'Creación de insumo: REPARACION Y/O MANTENIMIENTO AIRE ACONDICIONADO (Código: 7215)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:28:30', '2025-05-19 19:28:30', '2025-05-19 19:28:30'),
(82, 5, NULL, 'create', 'facturas', 7, 'Factura creada: FFMCR6637 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $5,573,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:12', '2025-05-19 19:44:12', '2025-05-19 19:44:12'),
(83, 5, NULL, 'create', 'detalles_factura', 21, 'Detalle añadido a factura FFMCR6637 - Insumo: ACEITE URSA SUPER PLUS SAE 15W40 GALON - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:12', '2025-05-19 19:44:12', '2025-05-19 19:44:12'),
(84, 5, NULL, 'create', 'detalles_factura', 22, 'Detalle añadido a factura FFMCR6637 - Insumo: FILTRO DE ACEITE PARMO A20 - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:12', '2025-05-19 19:44:12', '2025-05-19 19:44:12'),
(85, 5, NULL, 'create', 'detalles_factura', 23, 'Detalle añadido a factura FFMCR6637 - Insumo: FILTRO COMBUSTIBLE A5368 NISSAN URBAN - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:12', '2025-05-19 19:44:12', '2025-05-19 19:44:12'),
(86, 5, NULL, 'create', 'detalles_factura', 24, 'Detalle añadido a factura FFMCR6637 - Insumo: FILTRO DE AIRE HYUNDAI - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:12', '2025-05-19 19:44:12', '2025-05-19 19:44:12'),
(87, 5, NULL, 'create', 'detalles_factura', 25, 'Detalle añadido a factura FFMCR6637 - Insumo: ACEITE CHEVRON DELO 15W 40 GALON - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:12', '2025-05-19 19:44:12', '2025-05-19 19:44:12'),
(88, 5, NULL, 'create', 'detalles_factura', 26, 'Detalle añadido a factura FFMCR6637 - Insumo: FILTRO DE ACEITE PARMO A20 - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:12', '2025-05-19 19:44:12', '2025-05-19 19:44:12'),
(89, 5, NULL, 'create', 'detalles_factura', 27, 'Detalle añadido a factura FFMCR6637 - Insumo: FILTRO DE AIRE HYUNDAI - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(90, 5, NULL, 'create', 'detalles_factura', 28, 'Detalle añadido a factura FFMCR6637 - Insumo: FILTRO COMBUSTIBLE A5368 NISSAN URBAN - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(91, 5, NULL, 'create', 'detalles_factura', 29, 'Detalle añadido a factura FFMCR6637 - Insumo: DESPICHADA, CAMBIO Y/O ROTACION LLANTAS - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(92, 5, NULL, 'create', 'detalles_factura', 30, 'Detalle añadido a factura FFMCR6637 - Insumo: LAVADO SENCILLO VEHICULO - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(93, 5, NULL, 'create', 'detalles_factura', 31, 'Detalle añadido a factura FFMCR6637 - Insumo: ALINEACION  Y  BALANCEOS LLANTAS - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(94, 5, NULL, 'create', 'detalles_factura', 32, 'Detalle añadido a factura FFMCR6637 - Insumo: MECANICA CAMBIO PASTILLAS Y/O MANTENIMIENTO FRENOS - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(95, 5, NULL, 'create', 'detalles_factura', 33, 'Detalle añadido a factura FFMCR6637 - Insumo: MECANICA CAMBIO PASTILLAS Y/O MANTENIMIENTO FRENOS - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(96, 5, NULL, 'create', 'detalles_factura', 34, 'Detalle añadido a factura FFMCR6637 - Insumo: BOMBILLO H7 12V 100W - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(97, 5, NULL, 'create', 'detalles_factura', 35, 'Detalle añadido a factura FFMCR6637 - Insumo: ABRAZADERA PLASTICA - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(98, 5, NULL, 'create', 'detalles_factura', 36, 'Detalle añadido a factura FFMCR6637 - Insumo: LIMPIEZA Y/O MANTENIMIENTO  PIEZAS - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(99, 5, NULL, 'create', 'detalles_factura', 37, 'Detalle añadido a factura FFMCR6637 - Insumo: LLANTA MICHELIN 195/80 R15AGILIS - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(100, 5, NULL, 'create', 'detalles_factura', 38, 'Detalle añadido a factura FFMCR6637 - Insumo: VALVULA SEMILUJO - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(101, 5, NULL, 'create', 'detalles_factura', 39, 'Detalle añadido a factura FFMCR6637 - Insumo: JUEGO DE PLUMILLAS - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(102, 5, NULL, 'create', 'detalles_factura', 40, 'Detalle añadido a factura FFMCR6637 - Insumo: REPARACION Y/O MANTENIMIENTO AIRE ACONDICIONADO - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(103, 5, NULL, 'details', 'facturas', 7, 'Detalles de factura FFMCR6637: Insumo: ACEITE URSA SUPER PLUS SAE 15W40 GALON - Vehículo: ONL 340 - Cantidad: 2 - Total: $276,000.00 | Insumo: FILTRO DE ACEITE PARMO A20 - Vehículo: ONL 340 - Cantidad: 1 - Total: $33,900.00 | Insumo: FILTRO COMBUSTIBLE A5368 NISSAN URBAN - Vehículo: ONL 340 - Cantidad: 1 - Total: $73,000.00 | Insumo: FILTRO DE AIRE HYUNDAI - Vehículo: ONL 340 - Cantidad: 1 - Total: $56,800.00 | Insumo: ACEITE CHEVRON DELO 15W 40 GALON - Vehículo: ONL 340 - Cantidad: 2 - Total: $344,000.00 | ... y 15 detalles más.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 19:44:13', '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(104, 5, NULL, 'create', 'insumos', 150, 'Creación de insumo: HIDROBLUE 1 GRANEL X LITRO TEXACO LA 25 (Código: 1107)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 21:52:46', '2025-05-19 21:52:46', '2025-05-19 21:52:46'),
(105, 5, NULL, 'create', 'insumos', 151, 'Creación de insumo: POLARIZADO NANOCERAMICO (Código: 7130)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 21:53:39', '2025-05-19 21:53:39', '2025-05-19 21:53:39'),
(106, 5, NULL, 'create', 'facturas', 10, 'Factura creada: FMCR6632 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $1,133,750.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 21:56:56', '2025-05-19 21:56:56', '2025-05-19 21:56:56'),
(107, 5, NULL, 'create', 'detalles_factura', 41, 'Detalle añadido a factura FMCR6632 - Insumo: POLARIZADO NANOCERAMICO - Vehículo: OJZ 750', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 21:56:56', '2025-05-19 21:56:56', '2025-05-19 21:56:56'),
(108, 5, NULL, 'create', 'detalles_factura', 42, 'Detalle añadido a factura FMCR6632 - Insumo: HIDROBLUE 1 GRANEL X LITRO TEXACO LA 25 - Vehículo: OJZ 750', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 21:56:56', '2025-05-19 21:56:56', '2025-05-19 21:56:56'),
(109, 5, NULL, 'details', 'facturas', 10, 'Detalles de factura FMCR6632: Insumo: POLARIZADO NANOCERAMICO - Vehículo: OJZ 750 - Cantidad: 1 - Total: $1,100,000.00 | Insumo: HIDROBLUE 1 GRANEL X LITRO TEXACO LA 25 - Vehículo: OJZ 750 - Cantidad: 9 - Total: $33,750.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 21:56:56', '2025-05-19 21:56:56', '2025-05-19 21:56:56'),
(110, 5, NULL, 'update', 'insumos', 135, 'Actualización de insumo: LAVADO MICRO BUS CON SHAMPOO (Código: 14049)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:32:52', '2025-05-19 23:32:52', '2025-05-19 23:32:52'),
(111, 5, NULL, 'create', 'insumos', 152, 'Creación de insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO (Código: 14007)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:34:09', '2025-05-19 23:34:09', '2025-05-19 23:34:09'),
(112, 5, NULL, 'create', 'facturas', 11, 'Factura creada: FMCR6631 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $77,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:37:06', '2025-05-19 23:37:06', '2025-05-19 23:37:06'),
(113, 5, NULL, 'create', 'detalles_factura', 43, 'Detalle añadido a factura FMCR6631 - Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:37:06', '2025-05-19 23:37:06', '2025-05-19 23:37:06'),
(114, 5, NULL, 'create', 'detalles_factura', 44, 'Detalle añadido a factura FMCR6631 - Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:37:06', '2025-05-19 23:37:06', '2025-05-19 23:37:06'),
(115, 5, NULL, 'details', 'facturas', 11, 'Detalles de factura FMCR6631: Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $38,500.00 | Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $38,500.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:37:06', '2025-05-19 23:37:06', '2025-05-19 23:37:06'),
(116, 5, NULL, 'create', 'insumos', 153, 'Creación de insumo: ACEITE HAVOLINE SYN 15W30 1/4 (Código: 1034)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:40:11', '2025-05-19 23:40:11', '2025-05-19 23:40:11'),
(117, 5, NULL, 'create', 'insumos', 154, 'Creación de insumo: FILTRO DE ACEITE PARMO OLP-005 (Código: 2109)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:42:30', '2025-05-19 23:42:30', '2025-05-19 23:42:30'),
(118, 5, NULL, 'create', 'insumos', 155, 'Creación de insumo: PARCE EN FRIO AUTOMOVIL (Código: 15003)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:43:36', '2025-05-19 23:43:36', '2025-05-19 23:43:36'),
(119, 5, NULL, 'create', 'insumos', 156, 'Creación de insumo: BOMBILLO ALOGENO H4 12V (Código: 70175)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:44:23', '2025-05-19 23:44:23', '2025-05-19 23:44:23'),
(120, 5, NULL, 'create', 'facturas', 12, 'Factura creada: FMCR6633 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $274,700.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:47:08', '2025-05-19 23:47:08', '2025-05-19 23:47:08'),
(121, 5, NULL, 'create', 'detalles_factura', 45, 'Detalle añadido a factura FMCR6633 - Insumo: ACEITE HAVOLINE SYN 15W30 1/4 - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:47:08', '2025-05-19 23:47:08', '2025-05-19 23:47:08'),
(122, 5, NULL, 'create', 'detalles_factura', 46, 'Detalle añadido a factura FMCR6633 - Insumo: FILTRO DE ACEITE PARMO OLP-005 - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:47:08', '2025-05-19 23:47:08', '2025-05-19 23:47:08'),
(123, 5, NULL, 'create', 'detalles_factura', 47, 'Detalle añadido a factura FMCR6633 - Insumo: PARCE EN FRIO AUTOMOVIL - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:47:08', '2025-05-19 23:47:08', '2025-05-19 23:47:08'),
(124, 5, NULL, 'create', 'detalles_factura', 48, 'Detalle añadido a factura FMCR6633 - Insumo: BOMBILLO ALOGENO H4 12V - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:47:08', '2025-05-19 23:47:08', '2025-05-19 23:47:08'),
(125, 5, NULL, 'details', 'facturas', 12, 'Detalles de factura FMCR6633: Insumo: ACEITE HAVOLINE SYN 15W30 1/4 - Vehículo: OKZ 122 - Cantidad: 3.000 - Total: $183,000.00 | Insumo: FILTRO DE ACEITE PARMO OLP-005 - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $26,800.00 | Insumo: PARCE EN FRIO AUTOMOVIL - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $28,000.00 | Insumo: BOMBILLO ALOGENO H4 12V - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $36,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:47:08', '2025-05-19 23:47:08', '2025-05-19 23:47:08');
INSERT INTO `activity_logs` (`id`, `user_id`, `role_name`, `action_type`, `entity_type`, `entity_id`, `details`, `ip_address`, `user_agent`, `session_id`, `device_type`, `browser`, `platform`, `location`, `request_data`, `status`, `duration_ms`, `module`, `sub_action`, `is_suspicious`, `risk_factors`, `action_time`, `created_at`, `updated_at`) VALUES
(126, 5, NULL, 'update', 'facturas', 8, 'Factura FMCR6637 modificada - Fecha: 2025-05-19 → 2025-05-03, Recibido por: Carlos Jairton Valderrama Orobios\r\n → Carlos Jairton Valderrama Orobios', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:47:33', '2025-05-19 23:47:33', '2025-05-19 23:47:33'),
(127, 5, NULL, 'update', 'facturas', 10, 'Factura FMCR6632 modificada - Fecha: 2025-05-19 → 2025-05-03', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:47:46', '2025-05-19 23:47:46', '2025-05-19 23:47:46'),
(128, 5, NULL, 'update', 'facturas', 11, 'Factura FMCR6631 modificada - Fecha: 2025-05-19 → 2025-05-03', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:47:58', '2025-05-19 23:47:58', '2025-05-19 23:47:58'),
(129, 5, NULL, 'create', 'vehiculoshuv', 30, 'Vehículo creado: ONK 140 FORD ESCAPE 2010', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-19 23:59:08', '2025-05-19 23:59:08', '2025-05-19 23:59:08'),
(130, 5, NULL, 'create', 'facturas', 13, 'Factura creada: FMCR6630 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $28,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 00:01:20', '2025-05-20 00:01:20', '2025-05-20 00:01:20'),
(131, 5, NULL, 'create', 'detalles_factura', 49, 'Detalle añadido a factura FMCR6630 - Insumo: PARCE EN FRIO AUTOMOVIL - Vehículo: ONK 140', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 00:01:20', '2025-05-20 00:01:20', '2025-05-20 00:01:20'),
(132, 5, NULL, 'details', 'facturas', 13, 'Detalles de factura FMCR6630: Insumo: PARCE EN FRIO AUTOMOVIL - Vehículo: ONK 140 - Cantidad: 1.000 - Total: $28,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 00:01:20', '2025-05-20 00:01:20', '2025-05-20 00:01:20'),
(133, 5, NULL, 'create', 'facturas', 14, 'Factura creada: FMCR6629 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $237,800.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 01:32:52', '2025-05-20 01:32:52', '2025-05-20 01:32:52'),
(134, 5, NULL, 'create', 'detalles_factura', 50, 'Detalle añadido a factura FMCR6629 - Insumo: ACEITE HAVOLINE SYN 15W30 1/4 - Vehículo: OKZ 123', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 01:32:52', '2025-05-20 01:32:52', '2025-05-20 01:32:52'),
(135, 5, NULL, 'create', 'detalles_factura', 51, 'Detalle añadido a factura FMCR6629 - Insumo: FILTRO DE ACEITE PARMO OLP-005 - Vehículo: OKZ 123', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 01:32:52', '2025-05-20 01:32:52', '2025-05-20 01:32:52'),
(136, 5, NULL, 'create', 'detalles_factura', 52, 'Detalle añadido a factura FMCR6629 - Insumo: PARCE EN FRIO AUTOMOVIL - Vehículo: OKZ 123', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 01:32:52', '2025-05-20 01:32:52', '2025-05-20 01:32:52'),
(137, 5, NULL, 'details', 'facturas', 14, 'Detalles de factura FMCR6629: Insumo: ACEITE HAVOLINE SYN 15W30 1/4 - Vehículo: OKZ 123 - Cantidad: 3.000 - Total: $183,000.00 | Insumo: FILTRO DE ACEITE PARMO OLP-005 - Vehículo: OKZ 123 - Cantidad: 1.000 - Total: $26,800.00 | Insumo: PARCE EN FRIO AUTOMOVIL - Vehículo: OKZ 123 - Cantidad: 1.000 - Total: $28,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 01:32:52', '2025-05-20 01:32:52', '2025-05-20 01:32:52'),
(138, 5, NULL, 'update', 'facturas', 14, 'Factura FMCR6629 modificada - Fecha: 2025-05-19 → 2025-05-03', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 01:33:20', '2025-05-20 01:33:20', '2025-05-20 01:33:20'),
(139, 5, NULL, 'create', 'facturas', 15, 'Factura creada: FMCR6628 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $28,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 01:36:26', '2025-05-20 01:36:26', '2025-05-20 01:36:26'),
(140, 5, NULL, 'create', 'detalles_factura', 53, 'Detalle añadido a factura FMCR6628 - Insumo: PARCE EN FRIO AUTOMOVIL - Vehículo: OKZ 125', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 01:36:26', '2025-05-20 01:36:26', '2025-05-20 01:36:26'),
(141, 5, NULL, 'details', 'facturas', 15, 'Detalles de factura FMCR6628: Insumo: PARCE EN FRIO AUTOMOVIL - Vehículo: OKZ 125 - Cantidad: 1.000 - Total: $28,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 01:36:26', '2025-05-20 01:36:26', '2025-05-20 01:36:26'),
(142, 5, NULL, 'create', 'insumos', 157, 'Creación de insumo: MECANICA CAMBIO REPARACION BRAZOS,DEPOSITO LIMPIPARA,BAJAR Y MONTAR REPARAR RADIADOR (Código: 13055)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 02:18:27', '2025-05-20 02:18:27', '2025-05-20 02:18:27'),
(143, 5, NULL, 'create', 'insumos', 158, 'Creación de insumo: CORREGIR REPARAR CAMBER DELANTERO (Código: 72214)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 02:19:34', '2025-05-20 02:19:34', '2025-05-20 02:19:34'),
(144, 5, NULL, 'create', 'insumos', 159, 'Creación de insumo: LLANTA CHAOYANG 165/70 R13 (Código: 3397)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 02:22:19', '2025-05-20 02:22:19', '2025-05-20 02:22:19'),
(145, 5, NULL, 'create', 'insumos', 160, 'Creación de insumo: VALVULAS SELLOMATIC (Código: 6076)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 02:23:57', '2025-05-20 02:23:57', '2025-05-20 02:23:57'),
(146, 5, NULL, 'create', 'insumos', 161, 'Creación de insumo: BRAZO AXIAL RIDEX (Código: 70082)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 02:25:44', '2025-05-20 02:25:44', '2025-05-20 02:25:44'),
(147, 5, NULL, 'create', 'insumos', 162, 'Creación de insumo: SONDEO Y/O REPARACION Y CAMBIO TANQUE RADIADOR (Código: 70140)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 02:27:22', '2025-05-20 02:27:22', '2025-05-20 02:27:22'),
(148, 5, NULL, 'create', 'insumos', 163, 'Creación de insumo: REFRIGERANTE VERDE HAVOLINE GALON (Código: 6202)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 02:28:06', '2025-05-20 02:28:06', '2025-05-20 02:28:06'),
(149, 5, NULL, 'create', 'insumos', 164, 'Creación de insumo: DEPOSITO PLUMILLAS  ATOS (Código: 7118)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 02:34:25', '2025-05-20 02:34:25', '2025-05-20 02:34:25'),
(150, 5, NULL, 'create', 'insumos', 165, 'Creación de insumo: LIMPIAPARABRISAS (Código: 6064)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 02:35:07', '2025-05-20 02:35:07', '2025-05-20 02:35:07'),
(151, 5, NULL, 'create', 'facturas', 16, 'Factura creada: FMCR6626 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $2,064,500.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:04:31', '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(152, 5, NULL, 'create', 'detalles_factura', 54, 'Detalle añadido a factura FMCR6626 - Insumo: MECANICA CAMBIO REPARACION BRAZOS,DEPOSITO LIMPIPARA,BAJAR Y MONTAR REPARAR RADIADOR - Vehículo: ONK 436', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:04:31', '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(153, 5, NULL, 'create', 'detalles_factura', 55, 'Detalle añadido a factura FMCR6626 - Insumo: CORREGIR REPARAR CAMBER DELANTERO - Vehículo: ONK 436', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:04:31', '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(154, 5, NULL, 'create', 'detalles_factura', 56, 'Detalle añadido a factura FMCR6626 - Insumo: LLANTA CHAOYANG 165/70 R13 - Vehículo: ONK 436', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:04:31', '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(155, 5, NULL, 'create', 'detalles_factura', 57, 'Detalle añadido a factura FMCR6626 - Insumo: VALVULAS SELLOMATIC - Vehículo: ONK 436', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:04:31', '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(156, 5, NULL, 'create', 'detalles_factura', 58, 'Detalle añadido a factura FMCR6626 - Insumo: BRAZO AXIAL RIDEX - Vehículo: ONK 436', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:04:31', '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(157, 5, NULL, 'create', 'detalles_factura', 59, 'Detalle añadido a factura FMCR6626 - Insumo: SONDEO Y/O REPARACION Y CAMBIO TANQUE RADIADOR - Vehículo: ONK 436', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:04:31', '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(158, 5, NULL, 'create', 'detalles_factura', 60, 'Detalle añadido a factura FMCR6626 - Insumo: REFRIGERANTE VERDE HAVOLINE GALON - Vehículo: ONK 436', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:04:31', '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(159, 5, NULL, 'create', 'detalles_factura', 61, 'Detalle añadido a factura FMCR6626 - Insumo: DEPOSITO PLUMILLAS  ATOS - Vehículo: ONK 436', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:04:31', '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(160, 5, NULL, 'create', 'detalles_factura', 62, 'Detalle añadido a factura FMCR6626 - Insumo: LIMPIAPARABRISAS - Vehículo: ONK 436', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:04:31', '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(161, 5, NULL, 'create', 'detalles_factura', 63, 'Detalle añadido a factura FMCR6626 - Insumo: LAVADO SENCILLO VEHICULO - Vehículo: ONK 436', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:04:31', '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(162, 5, NULL, 'create', 'detalles_factura', 64, 'Detalle añadido a factura FMCR6626 - Insumo: ALINEACION  Y  BALANCEOS LLANTAS - Vehículo: ONK 436', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:04:31', '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(163, 5, NULL, 'details', 'facturas', 16, 'Detalles de factura FMCR6626: Insumo: MECANICA CAMBIO REPARACION BRAZOS,DEPOSITO LIMPIPARA,BAJAR Y MONTAR REPARAR RADIADOR - Vehículo: ONK 436 - Cantidad: 1.000 - Total: $236,000.00 | Insumo: CORREGIR REPARAR CAMBER DELANTERO - Vehículo: ONK 436 - Cantidad: 1.000 - Total: $95,200.00 | Insumo: LLANTA CHAOYANG 165/70 R13 - Vehículo: ONK 436 - Cantidad: 4.000 - Total: $840,000.00 | Insumo: VALVULAS SELLOMATIC - Vehículo: ONK 436 - Cantidad: 4.000 - Total: $62,000.00 | Insumo: BRAZO AXIAL RIDEX - Vehículo: ONK 436 - Cantidad: 2.000 - Total: $180,000.00 | ... y 6 detalles más.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:04:31', '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(164, 5, NULL, 'create', 'insumos', 166, 'Creación de insumo: REPARACION ARREGLO EXOSTO (Código: 7102)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:11:35', '2025-05-20 03:11:35', '2025-05-20 03:11:35'),
(165, 5, NULL, 'create', 'insumos', 167, 'Creación de insumo: SERVICIO SELLADO  E IMPERMEABILIZACION (Código: 7318)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:13:31', '2025-05-20 03:13:31', '2025-05-20 03:13:31'),
(166, 5, NULL, 'create', 'facturas', 17, 'Factura creada: FMCR6625 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $621,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:15:28', '2025-05-20 03:15:28', '2025-05-20 03:15:28'),
(167, 5, NULL, 'create', 'detalles_factura', 65, 'Detalle añadido a factura FMCR6625 - Insumo: LAVADO RASQUETEADO CAMIONETA - Vehículo: ONK 063', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:15:28', '2025-05-20 03:15:28', '2025-05-20 03:15:28'),
(168, 5, NULL, 'create', 'detalles_factura', 66, 'Detalle añadido a factura FMCR6625 - Insumo: SERVICIO SELLADO  E IMPERMEABILIZACION - Vehículo: ONK 063', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:15:28', '2025-05-20 03:15:28', '2025-05-20 03:15:28'),
(169, 5, NULL, 'create', 'detalles_factura', 67, 'Detalle añadido a factura FMCR6625 - Insumo: REPARACION ARREGLO EXOSTO - Vehículo: ONK 063', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:15:28', '2025-05-20 03:15:28', '2025-05-20 03:15:28'),
(170, 5, NULL, 'details', 'facturas', 17, 'Detalles de factura FMCR6625: Insumo: LAVADO RASQUETEADO CAMIONETA - Vehículo: ONK 063 - Cantidad: 1.000 - Total: $72,000.00 | Insumo: SERVICIO SELLADO  E IMPERMEABILIZACION - Vehículo: ONK 063 - Cantidad: 1.000 - Total: $350,000.00 | Insumo: REPARACION ARREGLO EXOSTO - Vehículo: ONK 063 - Cantidad: 1.000 - Total: $199,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 03:15:28', '2025-05-20 03:15:28', '2025-05-20 03:15:28'),
(171, 5, NULL, 'create', 'insumos', 168, 'Creación de insumo: FILTRO COMBUSTIBLE TOYOTA ORIGINAL (Código: 2266)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:11:24', '2025-05-20 17:11:24', '2025-05-20 17:11:24'),
(172, 5, NULL, 'create', 'insumos', 169, 'Creación de insumo: FILTRO ACEITE NISSAN-RENAULT OLP 052 (Código: 2165)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:13:13', '2025-05-20 17:13:13', '2025-05-20 17:13:13'),
(173, 5, NULL, 'create', 'insumos', 170, 'Creación de insumo: FILTRO AIRE MAZDA ALLEGRO AIP-520 (Código: 2047)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:15:36', '2025-05-20 17:15:36', '2025-05-20 17:15:36'),
(174, 5, NULL, 'create', 'insumos', 171, 'Creación de insumo: FILTRO AIRE AIP558 TOYOTA (Código: 2662)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:20:14', '2025-05-20 17:20:14', '2025-05-20 17:20:14'),
(175, 5, NULL, 'create', 'insumos', 172, 'Creación de insumo: FILTRO AIRE A TOYOTA (Código: 2243)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:25:35', '2025-05-20 17:25:35', '2025-05-20 17:25:35'),
(176, 5, NULL, 'create', 'insumos', 173, 'Creación de insumo: EMPAQUETADURA SINFIN Y CUERPO CAJA (Código: 7319)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:27:19', '2025-05-20 17:27:19', '2025-05-20 17:27:19'),
(177, 5, NULL, 'create', 'insumos', 174, 'Creación de insumo: LUBRICANTE SM (Código: 6065)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:30:09', '2025-05-20 17:30:09', '2025-05-20 17:30:09'),
(178, 5, NULL, 'create', 'insumos', 175, 'Creación de insumo: SILICONA ULTRA GREY (Código: 6091)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:42:41', '2025-05-20 17:42:41', '2025-05-20 17:42:41'),
(179, 5, NULL, 'create', 'insumos', 176, 'Creación de insumo: DESEGRASANTE MOTOR (Código: 1099)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:43:50', '2025-05-20 17:43:50', '2025-05-20 17:43:50'),
(180, 5, NULL, 'create', 'insumos', 177, 'Creación de insumo: BATERIA BYG N40 (Código: 9054)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:45:33', '2025-05-20 17:45:33', '2025-05-20 17:45:33'),
(181, 5, NULL, 'create', 'insumos', 178, 'Creación de insumo: EMPAQUETADURA BOMBA DE DIRECCION HIDRAULICA (Código: 70121)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:46:47', '2025-05-20 17:46:47', '2025-05-20 17:46:47'),
(182, 5, NULL, 'create', 'facturas', 18, 'Factura creada: FMCR6154 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $575,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:47:19', '2025-05-20 17:47:19', '2025-05-20 17:47:19'),
(183, 5, NULL, 'create', 'detalles_factura', 68, 'Detalle añadido a factura FMCR6154 - Insumo: REFRIGERANTE VERDE HAVOLINE GALON - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:47:19', '2025-05-20 17:47:19', '2025-05-20 17:47:19'),
(184, 5, NULL, 'create', 'detalles_factura', 69, 'Detalle añadido a factura FMCR6154 - Insumo: FILTRO DE ACEITE PARMO 1402 - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:47:20', '2025-05-20 17:47:20', '2025-05-20 17:47:20'),
(185, 5, NULL, 'create', 'detalles_factura', 70, 'Detalle añadido a factura FMCR6154 - Insumo: REFRIGERANTE VERDE HAVOLINE - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:47:20', '2025-05-20 17:47:20', '2025-05-20 17:47:20'),
(186, 5, NULL, 'create', 'detalles_factura', 71, 'Detalle añadido a factura FMCR6154 - Insumo: MT1 FILTRO ACEITE ORIGINAL TOYOTA - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:47:20', '2025-05-20 17:47:20', '2025-05-20 17:47:20'),
(187, 5, NULL, 'create', 'detalles_factura', 72, 'Detalle añadido a factura FMCR6154 - Insumo: JUEGO DE PASTILLAS DELANTERAS TOYOTA - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:47:20', '2025-05-20 17:47:20', '2025-05-20 17:47:20'),
(188, 5, NULL, 'create', 'detalles_factura', 73, 'Detalle añadido a factura FMCR6154 - Insumo: LIMPIAPARABRISAS - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:47:20', '2025-05-20 17:47:20', '2025-05-20 17:47:20'),
(189, 5, NULL, 'details', 'facturas', 18, 'Detalles de factura FMCR6154: Insumo: REFRIGERANTE VERDE HAVOLINE GALON - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $76,900.00 | Insumo: FILTRO DE ACEITE PARMO 1402 - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $26,800.00 | Insumo: REFRIGERANTE VERDE HAVOLINE - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $26,900.00 | Insumo: MT1 FILTRO ACEITE ORIGINAL TOYOTA - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $42,900.00 | Insumo: JUEGO DE PASTILLAS DELANTERAS TOYOTA - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $390,000.00 | ... y 1 detalles más.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 17:47:20', '2025-05-20 17:47:20', '2025-05-20 17:47:20'),
(190, 5, NULL, 'create', 'detalles_factura', 74, 'Detalle añadido a factura FMCR6154 - Insumo: FILTRO COMBUSTIBLE TOYOTA ORIGINAL - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $52,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:13:24', '2025-05-20 18:13:24', '2025-05-20 18:13:24'),
(191, 5, NULL, 'update', 'facturas', 18, 'Actualización del total de factura FMCR6154 - Nuevo total: $627,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:13:24', '2025-05-20 18:13:24', '2025-05-20 18:13:24'),
(192, 5, NULL, 'create', 'detalles_factura', 75, 'Detalle añadido a factura FMCR6154 - Insumo: FILTRO COMBUSTIBLE TOYOTA ORIGINAL - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $146,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:14:28', '2025-05-20 18:14:28', '2025-05-20 18:14:28'),
(193, 5, NULL, 'update', 'facturas', 18, 'Actualización del total de factura FMCR6154 - Nuevo total: $774,800.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:14:28', '2025-05-20 18:14:28', '2025-05-20 18:14:28'),
(194, 5, NULL, 'create', 'detalles_factura', 76, 'Detalle añadido a factura FMCR6154 - Insumo: FILTRO ACEITE NISSAN-RENAULT OLP 052 - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $49,800.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:15:04', '2025-05-20 18:15:04', '2025-05-20 18:15:04'),
(195, 5, NULL, 'update', 'facturas', 18, 'Actualización del total de factura FMCR6154 - Nuevo total: $824,600.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:15:04', '2025-05-20 18:15:04', '2025-05-20 18:15:04'),
(196, 5, NULL, 'create', 'detalles_factura', 77, 'Detalle añadido a factura FMCR6154 - Insumo: FILTRO AIRE MAZDA ALLEGRO AIP-520 - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $27,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:15:38', '2025-05-20 18:15:38', '2025-05-20 18:15:38'),
(197, 5, NULL, 'update', 'facturas', 18, 'Actualización del total de factura FMCR6154 - Nuevo total: $852,500.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:15:38', '2025-05-20 18:15:38', '2025-05-20 18:15:38'),
(198, 5, NULL, 'create', 'detalles_factura', 78, 'Detalle añadido a factura FMCR6154 - Insumo: FILTRO AIRE AIP558 TOYOTA - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $27,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:19:57', '2025-05-20 18:19:57', '2025-05-20 18:19:57'),
(199, 5, NULL, 'update', 'facturas', 18, 'Actualización del total de factura FMCR6154 - Nuevo total: $880,400.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:19:57', '2025-05-20 18:19:57', '2025-05-20 18:19:57'),
(200, 5, NULL, 'create', 'detalles_factura', 79, 'Detalle añadido a factura FMCR6154 - Insumo: FILTRO AIRE A TOYOTA - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $35,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:21:17', '2025-05-20 18:21:17', '2025-05-20 18:21:17'),
(201, 5, NULL, 'update', 'facturas', 18, 'Actualización del total de factura FMCR6154 - Nuevo total: $916,300.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:21:17', '2025-05-20 18:21:17', '2025-05-20 18:21:17'),
(202, 5, NULL, 'create', 'detalles_factura', 80, 'Detalle añadido a factura FMCR6154 - Insumo: EMPAQUETADURA SINFIN Y CUERPO CAJA - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $920,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:21:49', '2025-05-20 18:21:49', '2025-05-20 18:21:49'),
(203, 5, NULL, 'update', 'facturas', 18, 'Actualización del total de factura FMCR6154 - Nuevo total: $1,836,300.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:21:49', '2025-05-20 18:21:49', '2025-05-20 18:21:49'),
(204, 5, NULL, 'create', 'detalles_factura', 81, 'Detalle añadido a factura FMCR6154 - Insumo: LUBRICANTE SM - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $80,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:22:18', '2025-05-20 18:22:18', '2025-05-20 18:22:18'),
(205, 5, NULL, 'update', 'facturas', 18, 'Actualización del total de factura FMCR6154 - Nuevo total: $1,916,300.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:22:18', '2025-05-20 18:22:18', '2025-05-20 18:22:18'),
(206, 5, NULL, 'create', 'detalles_factura', 82, 'Detalle añadido a factura FMCR6154 - Insumo: SILICONA ULTRA GREY - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $50,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:23:56', '2025-05-20 18:23:56', '2025-05-20 18:23:56'),
(207, 5, NULL, 'update', 'facturas', 18, 'Actualización del total de factura FMCR6154 - Nuevo total: $1,966,300.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:23:56', '2025-05-20 18:23:56', '2025-05-20 18:23:56'),
(208, 5, NULL, 'create', 'detalles_factura', 83, 'Detalle añadido a factura FMCR6154 - Insumo: DESEGRASANTE MOTOR - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $52,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:24:28', '2025-05-20 18:24:28', '2025-05-20 18:24:28'),
(209, 5, NULL, 'update', 'facturas', 18, 'Actualización del total de factura FMCR6154 - Nuevo total: $2,018,300.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:24:28', '2025-05-20 18:24:28', '2025-05-20 18:24:28'),
(210, 5, NULL, 'create', 'detalles_factura', 84, 'Detalle añadido a factura FMCR6154 - Insumo: BATERIA BYG N40 - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $480,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:24:58', '2025-05-20 18:24:58', '2025-05-20 18:24:58'),
(211, 5, NULL, 'update', 'facturas', 18, 'Actualización del total de factura FMCR6154 - Nuevo total: $2,498,300.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:24:58', '2025-05-20 18:24:58', '2025-05-20 18:24:58'),
(212, 5, NULL, 'create', 'detalles_factura', 85, 'Detalle añadido a factura FMCR6154 - Insumo: FILTRO DE ACEITE PARMO A20 - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $33,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:49:54', '2025-05-20 18:49:54', '2025-05-20 18:49:54'),
(213, 5, NULL, 'update', 'facturas', 18, 'Actualización del total de factura FMCR6154 - Nuevo total: $2,532,200.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 18:49:54', '2025-05-20 18:49:54', '2025-05-20 18:49:54'),
(214, 5, NULL, 'create', 'detalles_factura', 86, 'Detalle añadido a factura FMCR6154 - Insumo: FILTRO DE AIRE HYUNDAI - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $629,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 19:53:12', '2025-05-20 19:53:12', '2025-05-20 19:53:12'),
(215, 5, NULL, 'update', 'facturas', 18, 'Actualización del total de factura FMCR6154 - Nuevo total: $3,161,200.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 19:53:12', '2025-05-20 19:53:12', '2025-05-20 19:53:12'),
(216, 5, NULL, 'update', 'detalles_factura', 86, 'Detalle de factura FMCR6154 actualizado - Valor unitario: $629,000.00 → $62,900.00, Total parcial: $629,000.00 → $62,900.00, IVA: $0.00 → $0.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 19:53:35', '2025-05-20 19:53:35', '2025-05-20 19:53:35'),
(217, 5, NULL, 'update', 'facturas', 18, 'Total de factura FMCR6154 actualizado - Total: $3,161,200.00 → $2,595,100.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 19:53:35', '2025-05-20 19:53:35', '2025-05-20 19:53:35'),
(218, 5, NULL, 'update', 'detalles_factura', 78, 'Detalle de factura FMCR6154 actualizado - Valor unitario: $27,900.00 → $59,900.00, Total parcial: $27,900.00 → $59,900.00, IVA: $0.00 → $0.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:25:37', '2025-05-20 20:25:37', '2025-05-20 20:25:37'),
(219, 5, NULL, 'update', 'facturas', 18, 'Total de factura FMCR6154 actualizado - Total: $2,595,100.00 → $2,627,100.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:25:37', '2025-05-20 20:25:37', '2025-05-20 20:25:37'),
(220, 5, NULL, 'create', 'detalles_factura', 87, 'Detalle añadido a factura FMCR6154 - Insumo: EMPAQUETADURA BOMBA DE DIRECCION HIDRAULICA - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $315,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:28:11', '2025-05-20 20:28:11', '2025-05-20 20:28:11'),
(221, 5, NULL, 'update', 'facturas', 18, 'Actualización del total de factura FMCR6154 - Nuevo total: $2,942,100.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:28:11', '2025-05-20 20:28:11', '2025-05-20 20:28:11'),
(222, 5, NULL, 'create', 'insumos', 179, 'Creación de insumo: ACEITE HAVOLINE SAE 20W 50 GALON (Código: 1014)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:40:36', '2025-05-20 20:40:36', '2025-05-20 20:40:36'),
(223, 5, NULL, 'create', 'insumos', 180, 'Creación de insumo: ACEITE URSA SUPER PLUS SAE 15W40 1/4 (Código: 1019)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:43:01', '2025-05-20 20:43:01', '2025-05-20 20:43:01'),
(224, 5, NULL, 'create', 'insumos', 181, 'Creación de insumo: ACEITE HAVOLINE PREMIUM SAE 10W30 1/4 (Código: 1007)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:44:12', '2025-05-20 20:44:12', '2025-05-20 20:44:12'),
(225, 5, NULL, 'create', 'insumos', 182, 'Creación de insumo: GRASA MARFAK MULTIPURPOSE 2R (Código: 1093)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:45:10', '2025-05-20 20:45:10', '2025-05-20 20:45:10'),
(226, 5, NULL, 'create', 'insumos', 183, 'Creación de insumo: ACEITE DELO 15W40 1/4 (Código: 1049)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:46:08', '2025-05-20 20:46:08', '2025-05-20 20:46:08'),
(227, 5, NULL, 'create', 'insumos', 184, 'Creación de insumo: ACPM PURGAR FILTRO (Código: 12002)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:47:18', '2025-05-20 20:47:18', '2025-05-20 20:47:18'),
(228, 5, NULL, 'create', 'facturas', 19, 'Factura creada: FMCR6155 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $1,422,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:57:51', '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(229, 5, NULL, 'create', 'detalles_factura', 88, 'Detalle añadido a factura FMCR6155 - Insumo: ACEITE HAVOLINE SAE 20W 50 GALON - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:57:51', '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(230, 5, NULL, 'create', 'detalles_factura', 89, 'Detalle añadido a factura FMCR6155 - Insumo: ACEITE URSA SUPER PLUS SAE 15W40 GALON - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:57:51', '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(231, 5, NULL, 'create', 'detalles_factura', 90, 'Detalle añadido a factura FMCR6155 - Insumo: ACEITE URSA SUPER PLUS SAE 15W40 1/4 - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:57:51', '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(232, 5, NULL, 'create', 'detalles_factura', 91, 'Detalle añadido a factura FMCR6155 - Insumo: ACEITE URSA SUPER PLUS SAE 15W40 GALON - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:57:51', '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(233, 5, NULL, 'create', 'detalles_factura', 92, 'Detalle añadido a factura FMCR6155 - Insumo: ACEITE HAVOLINE PREMIUM SAE 10W30 1/4 - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:57:51', '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(234, 5, NULL, 'create', 'detalles_factura', 93, 'Detalle añadido a factura FMCR6155 - Insumo: GRASA MARFAK MULTIPURPOSE 2R - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:57:51', '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(235, 5, NULL, 'create', 'detalles_factura', 94, 'Detalle añadido a factura FMCR6155 - Insumo: ACEITE DELO 15W40 1/4 - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:57:51', '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(236, 5, NULL, 'create', 'detalles_factura', 95, 'Detalle añadido a factura FMCR6155 - Insumo: ACEITE HAVOLINE MERCON DEXRON III 1/4 - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:57:51', '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(237, 5, NULL, 'create', 'detalles_factura', 96, 'Detalle añadido a factura FMCR6155 - Insumo: ACPM PURGAR FILTRO - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:57:51', '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(238, 5, NULL, 'create', 'detalles_factura', 97, 'Detalle añadido a factura FMCR6155 - Insumo: ACEITE CHEVRON DELO 15W 40 GALON - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:57:51', '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(239, 5, NULL, 'details', 'facturas', 19, 'Detalles de factura FMCR6155: Insumo: ACEITE HAVOLINE SAE 20W 50 GALON - Vehículo: IHQ 991 - Cantidad: 1.000 - Total: $134,000.00 | Insumo: ACEITE URSA SUPER PLUS SAE 15W40 GALON - Vehículo: IHQ 991 - Cantidad: 1.000 - Total: $138,000.00 | Insumo: ACEITE URSA SUPER PLUS SAE 15W40 1/4 - Vehículo: IHQ 991 - Cantidad: 4.000 - Total: $146,000.00 | Insumo: ACEITE URSA SUPER PLUS SAE 15W40 GALON - Vehículo: IHQ 991 - Cantidad: 2.000 - Total: $276,000.00 | Insumo: ACEITE HAVOLINE PREMIUM SAE 10W30 1/4 - Vehículo: IHQ 991 - Cantidad: 4.000 - Total: $138,000.00 | ... y 5 detalles más.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-20 20:57:51', '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(240, 5, NULL, 'create', 'detalles_factura', 98, 'Detalle añadido a factura FMCR6635 - Insumo: TIJERAS CHEVROLET N300 SM - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $1.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 00:29:36', '2025-05-21 00:29:36', '2025-05-21 00:29:36'),
(241, 5, NULL, 'update', 'facturas', 6, 'Actualización del total de factura FMCR6635 - Nuevo total: $5,022,801.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 00:29:36', '2025-05-21 00:29:36', '2025-05-21 00:29:36'),
(242, 5, NULL, 'delete', 'detalles_factura', 98, 'Detalle eliminado de factura FMCR6635 - Insumo: TIJERAS CHEVROLET N300 SM - Vehículo: OKZ 122 - Total parcial: $1.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 00:29:48', '2025-05-21 00:29:48', '2025-05-21 00:29:48');
INSERT INTO `activity_logs` (`id`, `user_id`, `role_name`, `action_type`, `entity_type`, `entity_id`, `details`, `ip_address`, `user_agent`, `session_id`, `device_type`, `browser`, `platform`, `location`, `request_data`, `status`, `duration_ms`, `module`, `sub_action`, `is_suspicious`, `risk_factors`, `action_time`, `created_at`, `updated_at`) VALUES
(243, 5, NULL, 'update', 'facturas', 6, 'Total de factura FMCR6635 actualizado tras eliminar detalle - Total: $5,022,801.00 → $5,022,800.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 00:29:48', '2025-05-21 00:29:48', '2025-05-21 00:29:48'),
(244, 5, NULL, 'create', 'insumos', 185, 'Creación de insumo: LAVADO CAMION PEQUEYO CON SHAMPOO (Código: 14006)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 17:10:48', '2025-05-21 17:10:48', '2025-05-21 17:10:48'),
(245, 5, NULL, 'update', 'insumos', 155, 'Actualización de insumo: PARCHE EN FRIO AUTOMOVIL (Código: 15003)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 17:13:01', '2025-05-21 17:13:01', '2025-05-21 17:13:01'),
(246, 5, NULL, 'create', 'insumos', 186, 'Creación de insumo: ASEGURAR EMBLEMAS, ESPEJOS Y/O ACCESORIOS (Código: 7352)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 17:14:35', '2025-05-21 17:14:35', '2025-05-21 17:14:35'),
(247, 5, NULL, 'create', 'insumos', 187, 'Creación de insumo: MECANICA BAJAR,  MONTAR  Y/O REPARAR  CAJA (Código: 13058)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 17:16:35', '2025-05-21 17:16:35', '2025-05-21 17:16:35'),
(248, 5, NULL, 'create', 'insumos', 188, 'Creación de insumo: MANO DE OBRA (Código: 701101)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 17:20:05', '2025-05-21 17:20:05', '2025-05-21 17:20:05'),
(249, 5, NULL, 'create', 'insumos', 189, 'Creación de insumo: BAJAR, MONTAR Y/O REPARAR BOMBA (Código: 7317)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 17:24:55', '2025-05-21 17:24:55', '2025-05-21 17:24:55'),
(250, 5, NULL, 'create', 'insumos', 190, 'Creación de insumo: RECARGA EXTINTOR SM (Código: 7111)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 17:28:14', '2025-05-21 17:28:14', '2025-05-21 17:28:14'),
(251, 5, NULL, 'create', 'facturas', 20, 'Factura creada: FMCR6156 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $2,637,300.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 18:14:15', '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(252, 5, NULL, 'create', 'detalles_factura', 99, 'Detalle añadido a factura FMCR6156 - Insumo: LAVADO CAMION PEQUEYO CON SHAMPOO - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 18:14:15', '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(253, 5, NULL, 'create', 'detalles_factura', 100, 'Detalle añadido a factura FMCR6156 - Insumo: LAVADO MICRO BUS CON SHAMPOO - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 18:14:15', '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(254, 5, NULL, 'create', 'detalles_factura', 101, 'Detalle añadido a factura FMCR6156 - Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 18:14:15', '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(255, 5, NULL, 'create', 'detalles_factura', 102, 'Detalle añadido a factura FMCR6156 - Insumo: ASEGURAR EMBLEMAS, ESPEJOS Y/O ACCESORIOS - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 18:14:15', '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(256, 5, NULL, 'create', 'detalles_factura', 103, 'Detalle añadido a factura FMCR6156 - Insumo: MECANICA CAMBIO PASTILLAS Y/O MANTENIMIENTO FRENOS - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 18:14:15', '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(257, 5, NULL, 'create', 'detalles_factura', 104, 'Detalle añadido a factura FMCR6156 - Insumo: MECANICA BAJAR,  MONTAR  Y/O REPARAR  CAJA - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 18:14:15', '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(258, 5, NULL, 'create', 'detalles_factura', 105, 'Detalle añadido a factura FMCR6156 - Insumo: REPARACION Y/O MANTENIMIENTO AIRE ACONDICIONADO - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 18:14:15', '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(259, 5, NULL, 'create', 'detalles_factura', 106, 'Detalle añadido a factura FMCR6156 - Insumo: MANO DE OBRA - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 18:14:15', '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(260, 5, NULL, 'create', 'detalles_factura', 107, 'Detalle añadido a factura FMCR6156 - Insumo: BAJAR, MONTAR Y/O REPARAR BOMBA - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 18:14:15', '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(261, 5, NULL, 'create', 'detalles_factura', 108, 'Detalle añadido a factura FMCR6156 - Insumo: RECARGA EXTINTOR SM - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 18:14:15', '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(262, 5, NULL, 'details', 'facturas', 20, 'Detalles de factura FMCR6156: Insumo: LAVADO CAMION PEQUEYO CON SHAMPOO - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $89,500.00 | Insumo: LAVADO MICRO BUS CON SHAMPOO - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $50,500.00 | Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $28,000.00 | Insumo: ASEGURAR EMBLEMAS, ESPEJOS Y/O ACCESORIOS - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $380,000.00 | Insumo: MECANICA CAMBIO PASTILLAS Y/O MANTENIMIENTO FRENOS - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $130,900.00 | ... y 5 detalles más.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 18:14:15', '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(263, 5, NULL, 'preview', 'documentos', 2, 'Usuario Carlos Jairton Valderrama Orobios visualizó el documento \'FMCR6156\'', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 13:41:37', '2025-05-21 13:41:37', '2025-05-21 13:41:37'),
(264, 5, NULL, 'preview', 'documentos', 1, 'Usuario Carlos Jairton Valderrama Orobios visualizó el documento \'FMCR6625\'', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 13:41:42', '2025-05-21 13:41:42', '2025-05-21 13:41:42'),
(265, 5, NULL, 'preview', 'documentos', 1, 'Usuario Carlos Jairton Valderrama Orobios visualizó el documento \'FMCR6625\'', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-21 16:07:40', '2025-05-21 16:07:40', '2025-05-21 16:07:40'),
(266, 5, NULL, 'create', 'facturas', 21, 'Factura creada: FMCR6627 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $38,500.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 18:26:51', '2025-05-22 18:26:51', '2025-05-22 18:26:51'),
(267, 5, NULL, 'create', 'detalles_factura', 109, 'Detalle añadido a factura FMCR6627 - Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 031', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 18:26:51', '2025-05-22 18:26:51', '2025-05-22 18:26:51'),
(268, 5, NULL, 'details', 'facturas', 21, 'Detalles de factura FMCR6627: Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 031 - Cantidad: 1.000 - Total: $38,500.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 18:26:51', '2025-05-22 18:26:51', '2025-05-22 18:26:51'),
(269, 5, NULL, 'create', 'insumos', 191, 'Creación de insumo: ACEITE HAVOLINE CLASSIC SAE 40 (Código: 1004)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 18:35:02', '2025-05-22 18:35:02', '2025-05-22 18:35:02'),
(270, 5, NULL, 'create', 'insumos', 192, 'Creación de insumo: BATERIA VARTA REF 4DV31400 (Código: 9015)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 18:37:11', '2025-05-22 18:37:11', '2025-05-22 18:37:11'),
(271, 5, NULL, 'update', 'insumos', 191, 'Actualización de insumo: ACEITE HAVOLINE CLASSIC SAE 40 1/4 (Código: 1004)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 18:38:16', '2025-05-22 18:38:16', '2025-05-22 18:38:16'),
(272, 5, NULL, 'create', 'vehiculoshuv', 31, 'Vehículo creado: PLANTA PLANTA 2018', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 18:42:20', '2025-05-22 18:42:20', '2025-05-22 18:42:20'),
(273, 5, NULL, 'create', 'facturas', 22, 'Factura creada: FMCR6639 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $3,233,500.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 18:44:14', '2025-05-22 18:44:15', '2025-05-22 18:44:15'),
(274, 5, NULL, 'create', 'detalles_factura', 110, 'Detalle añadido a factura FMCR6639 - Insumo: ACEITE HAVOLINE CLASSIC SAE 40 1/4 - Vehículo: PLANTA', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 18:44:15', '2025-05-22 18:44:15', '2025-05-22 18:44:15'),
(275, 5, NULL, 'create', 'detalles_factura', 111, 'Detalle añadido a factura FMCR6639 - Insumo: BATERIA VARTA REF 4DV31400 - Vehículo: PLANTA', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 18:44:15', '2025-05-22 18:44:15', '2025-05-22 18:44:15'),
(276, 5, NULL, 'details', 'facturas', 22, 'Detalles de factura FMCR6639: Insumo: ACEITE HAVOLINE CLASSIC SAE 40 1/4 - Vehículo: PLANTA - Cantidad: 1.000 - Total: $33,500.00 | Insumo: BATERIA VARTA REF 4DV31400 - Vehículo: PLANTA - Cantidad: 2.000 - Total: $3,200,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 18:44:15', '2025-05-22 18:44:15', '2025-05-22 18:44:15'),
(277, 5, NULL, 'create', 'insumos', 193, 'Creación de insumo: MECANICA BAJAR Y MONTAR ALTERNADOR (Código: 13028)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 18:51:49', '2025-05-22 18:51:49', '2025-05-22 18:51:49'),
(278, 5, NULL, 'create', 'insumos', 194, 'Creación de insumo: SOPORTE MOTOR SM (Código: 7425)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 18:55:40', '2025-05-22 18:55:40', '2025-05-22 18:55:40'),
(279, 5, NULL, 'create', 'insumos', 195, 'Creación de insumo: POLEA UNIDIRECCIONAL RENAULT SM (Código: 70040)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:00:42', '2025-05-22 19:00:42', '2025-05-22 19:00:42'),
(280, 5, NULL, 'create', 'insumos', 196, 'Creación de insumo: RECTIFICAR COLECTORAL ALT (Código: 7605)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:08:49', '2025-05-22 19:08:49', '2025-05-22 19:08:49'),
(281, 5, NULL, 'create', 'insumos', 197, 'Creación de insumo: JGO RODAMIETOS (Código: 70244)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:12:01', '2025-05-22 19:12:01', '2025-05-22 19:12:01'),
(282, 5, NULL, 'create', 'insumos', 198, 'Creación de insumo: JGO ESCOBILLAS SM (Código: 70078)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:15:18', '2025-05-22 19:15:18', '2025-05-22 19:15:18'),
(283, 5, NULL, 'update', 'insumos', 139, 'Actualización de insumo: LAVADO CORTESIA (Código: 14020)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:16:20', '2025-05-22 19:16:20', '2025-05-22 19:16:20'),
(284, 5, NULL, 'create', 'insumos', 199, 'Creación de insumo: FILTRO ACEITE RENAULT KOLEOS OLP-093 (Código: 2415)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:20:53', '2025-05-22 19:20:53', '2025-05-22 19:20:53'),
(285, 5, NULL, 'create', 'insumos', 200, 'Creación de insumo: FILTRO AIRE RENAULT (Código: 2403)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:27:28', '2025-05-22 19:27:28', '2025-05-22 19:27:28'),
(286, 5, NULL, 'create', 'insumos', 201, 'Creación de insumo: FILTRO COMBUSTIBLE RENAULT (Código: 2416)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:28:24', '2025-05-22 19:28:24', '2025-05-22 19:28:24'),
(287, 5, NULL, 'create', 'insumos', 202, 'Creación de insumo: FUSIBLE 10AMP (Código: 70158)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:30:58', '2025-05-22 19:30:58', '2025-05-22 19:30:58'),
(288, 5, NULL, 'create', 'facturas', 23, 'Factura creada: FMCR6638 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $1,496,500.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(289, 5, NULL, 'create', 'detalles_factura', 112, 'Detalle añadido a factura FMCR6638 - Insumo: MECANICA BAJAR Y MONTAR ALTERNADOR - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(290, 5, NULL, 'create', 'detalles_factura', 113, 'Detalle añadido a factura FMCR6638 - Insumo: SOPORTE MOTOR SM - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(291, 5, NULL, 'create', 'detalles_factura', 114, 'Detalle añadido a factura FMCR6638 - Insumo: RECTIFICAR COLECTORAL ALT - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(292, 5, NULL, 'create', 'detalles_factura', 115, 'Detalle añadido a factura FMCR6638 - Insumo: JGO RODAMIETOS - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(293, 5, NULL, 'create', 'detalles_factura', 116, 'Detalle añadido a factura FMCR6638 - Insumo: JGO ESCOBILLAS SM - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(294, 5, NULL, 'create', 'detalles_factura', 117, 'Detalle añadido a factura FMCR6638 - Insumo: MANO DE OBRA - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(295, 5, NULL, 'create', 'detalles_factura', 118, 'Detalle añadido a factura FMCR6638 - Insumo: LAVADO CORTESIA - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(296, 5, NULL, 'create', 'detalles_factura', 119, 'Detalle añadido a factura FMCR6638 - Insumo: ACEITE URSA SUPER PLUS SAE 15W40 GALON - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(297, 5, NULL, 'create', 'detalles_factura', 120, 'Detalle añadido a factura FMCR6638 - Insumo: FILTRO ACEITE RENAULT KOLEOS OLP-093 - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(298, 5, NULL, 'create', 'detalles_factura', 121, 'Detalle añadido a factura FMCR6638 - Insumo: FILTRO AIRE RENAULT - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(299, 5, NULL, 'create', 'detalles_factura', 122, 'Detalle añadido a factura FMCR6638 - Insumo: FILTRO COMBUSTIBLE RENAULT - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(300, 5, NULL, 'create', 'detalles_factura', 123, 'Detalle añadido a factura FMCR6638 - Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(301, 5, NULL, 'create', 'detalles_factura', 124, 'Detalle añadido a factura FMCR6638 - Insumo: LAVADO CORTESIA - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(302, 5, NULL, 'create', 'detalles_factura', 125, 'Detalle añadido a factura FMCR6638 - Insumo: JUEGO DE PLUMILLAS - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(303, 5, NULL, 'create', 'detalles_factura', 126, 'Detalle añadido a factura FMCR6638 - Insumo: FUSIBLE 10AMP - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(304, 5, NULL, 'create', 'detalles_factura', 127, 'Detalle añadido a factura FMCR6638 - Insumo: POLEA UNIDIRECCIONAL RENAULT SM - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(305, 5, NULL, 'details', 'facturas', 23, 'Detalles de factura FMCR6638: Insumo: MECANICA BAJAR Y MONTAR ALTERNADOR - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $154,700.00 | Insumo: SOPORTE MOTOR SM - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $140,000.00 | Insumo: RECTIFICAR COLECTORAL ALT - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $40,000.00 | Insumo: JGO RODAMIETOS - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $150,000.00 | Insumo: JGO ESCOBILLAS SM - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $40,000.00 | ... y 11 detalles más.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(306, 5, NULL, 'update', 'vehiculoshuv', 27, 'Actualización de vehículo: TOYOTA 2000 (Placa: OTM 020)', '192.168.2.236', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 20:30:10', '2025-05-22 20:30:10', '2025-05-22 20:30:10'),
(307, 5, NULL, 'export', 'consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los resultados de la consulta de facturas', '192.168.2.236', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 20:37:33', '2025-05-22 20:37:33', '2025-05-22 20:37:33'),
(308, 5, NULL, 'create', 'facturas', 24, 'Factura creada: FMCR6634 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $237,800.00', '192.168.2.236', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 21:11:12', '2025-05-22 21:11:12', '2025-05-22 21:11:12'),
(309, 5, NULL, 'create', 'detalles_factura', 128, 'Detalle añadido a factura FMCR6634 - Insumo: ACEITE HAVOLINE SYN 15W30 1/4 - Vehículo: OKZ 126', '192.168.2.236', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 21:11:12', '2025-05-22 21:11:12', '2025-05-22 21:11:12'),
(310, 5, NULL, 'create', 'detalles_factura', 129, 'Detalle añadido a factura FMCR6634 - Insumo: FILTRO DE ACEITE PARMO OLP-005 - Vehículo: OKZ 126', '192.168.2.236', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 21:11:12', '2025-05-22 21:11:12', '2025-05-22 21:11:12'),
(311, 5, NULL, 'create', 'detalles_factura', 130, 'Detalle añadido a factura FMCR6634 - Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: OKZ 126', '192.168.2.236', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 21:11:12', '2025-05-22 21:11:12', '2025-05-22 21:11:12'),
(312, 5, NULL, 'details', 'facturas', 24, 'Detalles de factura FMCR6634: Insumo: ACEITE HAVOLINE SYN 15W30 1/4 - Vehículo: OKZ 126 - Cantidad: 3.000 - Total: $183,000.00 | Insumo: FILTRO DE ACEITE PARMO OLP-005 - Vehículo: OKZ 126 - Cantidad: 1.000 - Total: $26,800.00 | Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: OKZ 126 - Cantidad: 1.000 - Total: $28,000.00', '192.168.2.236', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 21:11:12', '2025-05-22 21:11:12', '2025-05-22 21:11:12'),
(313, 5, NULL, 'update', 'insumos', 153, 'Actualización de insumo: ACEITE HAVOLINE SYN 5W30 1/4 (Código: 1034)', '192.168.2.236', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-22 21:13:10', '2025-05-22 21:13:10', '2025-05-22 21:13:10'),
(314, 5, NULL, 'create', 'insumos', 203, 'Creación de insumo: MANTENIMIENTO/REPARACION DE AIRE ACONDICIONADO (Código: 7236)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 12:18:28', '2025-05-23 12:18:28', '2025-05-23 12:18:28'),
(315, 5, NULL, 'create', 'insumos', 204, 'Creación de insumo: REPARACION ACLARA OLLA (Código: 7040)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 12:19:36', '2025-05-23 12:19:36', '2025-05-23 12:19:36'),
(316, 5, NULL, 'create', 'facturas', 25, 'Factura creada: FMCR6636 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $1,770,500.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 12:31:59', '2025-05-23 12:31:59', '2025-05-23 12:31:59'),
(317, 5, NULL, 'create', 'detalles_factura', 131, 'Detalle añadido a factura FMCR6636 - Insumo: LAVADO CAMION PEQUEYO CON SHAMPOO - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 12:31:59', '2025-05-23 12:31:59', '2025-05-23 12:31:59'),
(318, 5, NULL, 'create', 'detalles_factura', 132, 'Detalle añadido a factura FMCR6636 - Insumo: MANTENIMIENTO/REPARACION DE AIRE ACONDICIONADO - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 12:31:59', '2025-05-23 12:31:59', '2025-05-23 12:31:59'),
(319, 5, NULL, 'create', 'detalles_factura', 133, 'Detalle añadido a factura FMCR6636 - Insumo: LAVADO CAMION PEQUEYO CON SHAMPOO - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 12:31:59', '2025-05-23 12:31:59', '2025-05-23 12:31:59'),
(320, 5, NULL, 'create', 'detalles_factura', 134, 'Detalle añadido a factura FMCR6636 - Insumo: REPARACION ACLARA OLLA - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 12:31:59', '2025-05-23 12:31:59', '2025-05-23 12:31:59'),
(321, 5, NULL, 'create', 'detalles_factura', 135, 'Detalle añadido a factura FMCR6636 - Insumo: LIMPIAPARABRISAS - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 12:31:59', '2025-05-23 12:31:59', '2025-05-23 12:31:59'),
(322, 5, NULL, 'create', 'detalles_factura', 136, 'Detalle añadido a factura FMCR6636 - Insumo: JUEGO DE PLUMILLAS - Vehículo: IHQ 991', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 12:31:59', '2025-05-23 12:31:59', '2025-05-23 12:31:59'),
(323, 5, NULL, 'details', 'facturas', 25, 'Detalles de factura FMCR6636: Insumo: LAVADO CAMION PEQUEYO CON SHAMPOO - Vehículo: IHQ 991 - Cantidad: 1.000 - Total: $89,500.00 | Insumo: MANTENIMIENTO/REPARACION DE AIRE ACONDICIONADO - Vehículo: IHQ 991 - Cantidad: 1.000 - Total: $1,000,000.00 | Insumo: LAVADO CAMION PEQUEYO CON SHAMPOO - Vehículo: IHQ 991 - Cantidad: 1.000 - Total: $89,500.00 | Insumo: REPARACION ACLARA OLLA - Vehículo: IHQ 991 - Cantidad: 1.000 - Total: $360,000.00 | Insumo: LIMPIAPARABRISAS - Vehículo: IHQ 991 - Cantidad: 1.000 - Total: $11,500.00 | ... y 1 detalles más.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 12:31:59', '2025-05-23 12:31:59', '2025-05-23 12:31:59'),
(324, 5, NULL, 'create', 'insumos', 205, 'Creación de insumo: REPARACION BRAZO PLUMILLA (Código: 70086)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 12:40:48', '2025-05-23 12:40:48', '2025-05-23 12:40:48'),
(325, 5, NULL, 'update', 'detalles_factura', 136, 'Detalle de factura FMCR6636 actualizado - Insumo: JUEGO DE PLUMILLAS → REPARACION BRAZO PLUMILLA, Total parcial: $220,000.00 → $220,000.00, IVA: $0.00 → $0.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 12:41:42', '2025-05-23 12:41:42', '2025-05-23 12:41:42'),
(326, 5, NULL, 'update', 'insumos', 150, 'Actualización de insumo: HIDROBLUE 1 GRANEL X LITRO TEXACO LA 25 (Código: 1107)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 16:55:10', '2025-05-23 16:55:10', '2025-05-23 16:55:10'),
(327, 5, NULL, 'update', 'insumos', 184, 'Actualización de insumo: ACPM PURGAR FILTRO (Código: 12002)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 16:59:14', '2025-05-23 16:59:14', '2025-05-23 16:59:14'),
(328, 5, NULL, 'update', 'insumos', 176, 'Actualización de insumo: DESEGRASANTE MOTOR (Código: 1099)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 16:59:39', '2025-05-23 16:59:39', '2025-05-23 16:59:39'),
(329, 5, NULL, 'update', 'facturas', 25, 'Factura FMCR6636 actualizada: Fecha: 2025-05-23 → 2025-05-03', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 17:20:23', '2025-05-23 17:20:23', '2025-05-23 17:20:23'),
(330, 5, NULL, 'update', 'facturas', 24, 'Factura FMCR6634 actualizada: Fecha: 2025-05-22 → 2025-05-03', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 17:20:40', '2025-05-23 17:20:40', '2025-05-23 17:20:40'),
(331, 5, NULL, 'update', 'vehiculoshuv', 14, 'Actualización de vehículo: CHEVROLET 2016 (Placa: IHQ 991)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-23 17:23:43', '2025-05-23 17:23:43', '2025-05-23 17:23:43'),
(332, 5, NULL, 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a Excel los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-29 20:09:24', '2025-05-29 20:09:24', '2025-05-29 20:09:24'),
(333, 5, NULL, 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-29 20:14:04', '2025-05-29 20:14:04', '2025-05-29 20:14:04'),
(334, 5, NULL, 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-29 20:14:19', '2025-05-29 20:14:19', '2025-05-29 20:14:19'),
(335, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:23:31', '2025-05-30 12:23:31', '2025-05-30 12:23:31'),
(336, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:25:38', '2025-05-30 12:25:38', '2025-05-30 12:25:38'),
(337, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:36:33', '2025-05-30 12:36:33', '2025-05-30 12:36:33'),
(338, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:36:39', '2025-05-30 12:36:39', '2025-05-30 12:36:39'),
(339, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:36:47', '2025-05-30 12:36:47', '2025-05-30 12:36:47'),
(340, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:37:25', '2025-05-30 12:37:25', '2025-05-30 12:37:25'),
(341, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:37:35', '2025-05-30 12:37:35', '2025-05-30 12:37:35'),
(342, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:37:47', '2025-05-30 12:37:47', '2025-05-30 12:37:47'),
(343, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:54:00', '2025-05-30 12:54:00', '2025-05-30 12:54:00'),
(344, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:58:34', '2025-05-30 12:58:34', '2025-05-30 12:58:34'),
(345, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:58:38', '2025-05-30 12:58:38', '2025-05-30 12:58:38'),
(346, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:58:43', '2025-05-30 12:58:43', '2025-05-30 12:58:43'),
(347, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:58:49', '2025-05-30 12:58:49', '2025-05-30 12:58:49'),
(348, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:58:58', '2025-05-30 12:58:58', '2025-05-30 12:58:58'),
(349, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:59:01', '2025-05-30 12:59:01', '2025-05-30 12:59:01'),
(350, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 12:59:04', '2025-05-30 12:59:04', '2025-05-30 12:59:04'),
(351, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 13:28:37', '2025-05-30 13:28:37', '2025-05-30 13:28:37'),
(352, 5, NULL, 'export', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los datos del dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 13:32:28', '2025-05-30 13:32:28', '2025-05-30 13:32:28'),
(353, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 13:33:27', '2025-05-30 13:33:27', '2025-05-30 13:33:27'),
(354, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 13:33:34', '2025-05-30 13:33:34', '2025-05-30 13:33:34'),
(355, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 13:33:43', '2025-05-30 13:33:43', '2025-05-30 13:33:43'),
(356, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 14:59:11', '2025-05-30 14:59:11', '2025-05-30 14:59:11'),
(357, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 15:06:47', '2025-05-30 15:06:47', '2025-05-30 15:06:47'),
(358, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 15:31:01', '2025-05-30 15:31:01', '2025-05-30 15:31:01'),
(359, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 16:35:11', '2025-05-30 16:35:11', '2025-05-30 16:35:11'),
(360, 5, NULL, 'preview', 'documentos', 2, 'Usuario Carlos Jairton Valderrama Orobios visualizó el documento \'FMCR6156\'', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 16:44:27', '2025-05-30 16:44:27', '2025-05-30 16:44:27'),
(361, 5, NULL, 'update', 'facturas', 8, 'Documento PDF de la factura FMCR6637 actualizado', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 16:51:27', '2025-05-30 16:51:27', '2025-05-30 16:51:27'),
(362, 5, NULL, 'update', 'facturas', 8, 'Factura FMCR6637 actualizada: Documento PDF actualizado', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 16:51:27', '2025-05-30 16:51:27', '2025-05-30 16:51:27'),
(363, 5, NULL, 'update', 'facturas', 6, 'Documento PDF de la factura FMCR6635 actualizado', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 21:30:38', '2025-05-30 21:30:38', '2025-05-30 21:30:38'),
(364, 5, NULL, 'update', 'facturas', 6, 'Factura FMCR6635 actualizada: Documento PDF actualizado', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 21:30:38', '2025-05-30 21:30:38', '2025-05-30 21:30:38');
INSERT INTO `activity_logs` (`id`, `user_id`, `role_name`, `action_type`, `entity_type`, `entity_id`, `details`, `ip_address`, `user_agent`, `session_id`, `device_type`, `browser`, `platform`, `location`, `request_data`, `status`, `duration_ms`, `module`, `sub_action`, `is_suspicious`, `risk_factors`, `action_time`, `created_at`, `updated_at`) VALUES
(365, 5, NULL, 'print', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios generó un informe imprimible de la vista detallada', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 21:45:58', '2025-05-30 21:45:58', '2025-05-30 21:45:58'),
(366, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-30 22:17:46', '2025-05-30 22:17:46', '2025-05-30 22:17:46'),
(367, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 02:53:09', '2025-05-31 02:53:09', '2025-05-31 02:53:09'),
(368, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 02:53:18', '2025-05-31 02:53:18', '2025-05-31 02:53:18'),
(369, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 02:53:27', '2025-05-31 02:53:27', '2025-05-31 02:53:27'),
(370, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 02:57:59', '2025-05-31 02:57:59', '2025-05-31 02:57:59'),
(371, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 02:58:56', '2025-05-31 02:58:56', '2025-05-31 02:58:56'),
(372, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:02:42', '2025-05-31 03:02:42', '2025-05-31 03:02:42'),
(373, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:04:49', '2025-05-31 03:04:49', '2025-05-31 03:04:49'),
(374, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:06:05', '2025-05-31 03:06:05', '2025-05-31 03:06:05'),
(375, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:10:25', '2025-05-31 03:10:25', '2025-05-31 03:10:25'),
(376, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:12:48', '2025-05-31 03:12:48', '2025-05-31 03:12:48'),
(377, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:18:30', '2025-05-31 03:18:30', '2025-05-31 03:18:30'),
(378, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:18:48', '2025-05-31 03:18:48', '2025-05-31 03:18:48'),
(379, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:20:57', '2025-05-31 03:20:57', '2025-05-31 03:20:57'),
(380, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:21:00', '2025-05-31 03:21:00', '2025-05-31 03:21:00'),
(381, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:21:00', '2025-05-31 03:21:00', '2025-05-31 03:21:00'),
(382, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:21:01', '2025-05-31 03:21:01', '2025-05-31 03:21:01'),
(383, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:21:01', '2025-05-31 03:21:01', '2025-05-31 03:21:01'),
(384, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:21:01', '2025-05-31 03:21:01', '2025-05-31 03:21:01'),
(385, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:21:02', '2025-05-31 03:21:02', '2025-05-31 03:21:02'),
(386, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:21:02', '2025-05-31 03:21:02', '2025-05-31 03:21:02'),
(387, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:27:42', '2025-05-31 03:27:42', '2025-05-31 03:27:42'),
(388, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:27:49', '2025-05-31 03:27:49', '2025-05-31 03:27:49'),
(389, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:33:03', '2025-05-31 03:33:03', '2025-05-31 03:33:03'),
(390, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:33:11', '2025-05-31 03:33:11', '2025-05-31 03:33:11'),
(391, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:37:16', '2025-05-31 03:37:16', '2025-05-31 03:37:16'),
(392, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:38:42', '2025-05-31 03:38:42', '2025-05-31 03:38:42'),
(393, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:45:10', '2025-05-31 03:45:10', '2025-05-31 03:45:10'),
(394, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:46:09', '2025-05-31 03:46:09', '2025-05-31 03:46:09'),
(395, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:46:14', '2025-05-31 03:46:14', '2025-05-31 03:46:14'),
(396, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:46:35', '2025-05-31 03:46:35', '2025-05-31 03:46:35'),
(397, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:46:41', '2025-05-31 03:46:41', '2025-05-31 03:46:41'),
(398, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:46:44', '2025-05-31 03:46:44', '2025-05-31 03:46:44'),
(399, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:46:48', '2025-05-31 03:46:48', '2025-05-31 03:46:48'),
(400, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:46:55', '2025-05-31 03:46:55', '2025-05-31 03:46:55'),
(401, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:47:00', '2025-05-31 03:47:00', '2025-05-31 03:47:00'),
(402, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:50:24', '2025-05-31 03:50:24', '2025-05-31 03:50:24'),
(403, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:50:32', '2025-05-31 03:50:32', '2025-05-31 03:50:32'),
(404, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-05-31 03:51:26', '2025-05-31 03:51:26', '2025-05-31 03:51:26'),
(405, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 12:26:51', '2025-06-20 12:26:51', '2025-06-20 12:26:51'),
(406, 5, NULL, 'create', 'insumos', 206, 'Creación de insumo: FILTRO DE AIRE SUZUKI SWIT (Código: 2522)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 14:30:16', '2025-06-20 14:30:16', '2025-06-20 14:30:16'),
(407, 5, NULL, 'update', 'insumos', 154, 'Actualización de insumo: FILTRO DE ACEITE PARMO OLP-005 (Código: 2109)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 14:31:17', '2025-06-20 14:31:17', '2025-06-20 14:31:17'),
(408, 5, NULL, 'update', 'insumos', 200, 'Actualización de insumo: FILTRO AIRE RENAULT (Código: 2403)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 14:31:34', '2025-06-20 14:31:34', '2025-06-20 14:31:34'),
(409, 5, NULL, 'update', 'insumos', 199, 'Actualización de insumo: FILTRO ACEITE RENAULT KOLEOS OLP-093 (Código: 2415)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 14:31:48', '2025-06-20 14:31:48', '2025-06-20 14:31:48'),
(410, 5, NULL, 'update', 'insumos', 201, 'Actualización de insumo: FILTRO COMBUSTIBLE RENAULT (Código: 2416)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 14:32:06', '2025-06-20 14:32:06', '2025-06-20 14:32:06'),
(411, 5, NULL, 'update', 'insumos', 206, 'Actualización de insumo: FILTRO DE AIRE SUZUKI SWIT (Código: 2522)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 14:32:22', '2025-06-20 14:32:22', '2025-06-20 14:32:22'),
(412, 5, NULL, 'update', 'insumos', 116, 'Actualización de insumo: FILTRO COMBUSTIBLE A5368 NISSAN URBAN (Código: 76199)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 14:33:35', '2025-06-20 14:33:35', '2025-06-20 14:33:35'),
(413, 5, NULL, 'update', 'insumos', 116, 'Actualización de insumo: FILTRO COMBUSTIBLE A5368 NISSAN URVAN (Código: 76199)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 14:34:09', '2025-06-20 14:34:09', '2025-06-20 14:34:09'),
(414, 5, NULL, 'create', 'insumos', 207, 'Creación de insumo: FILTRO COMBUSTIBLE NISSAN (Código: 2428)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 14:38:14', '2025-06-20 14:38:14', '2025-06-20 14:38:14'),
(415, 5, NULL, 'create', 'insumos', 208, 'Creación de insumo: CABLE #2 (Código: 70048)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 14:44:01', '2025-06-20 14:44:01', '2025-06-20 14:44:01'),
(416, 5, NULL, 'create', 'insumos', 209, 'Creación de insumo: TERMINALES 100 AMP  M8 M12 M23 Connectors (Código: 6025)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 15:08:45', '2025-06-20 15:08:45', '2025-06-20 15:08:45'),
(417, 5, NULL, 'create', 'insumos', 210, 'Creación de insumo: CUCHILLA BATERIA (Código: 70015)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 15:10:49', '2025-06-20 15:10:49', '2025-06-20 15:10:49'),
(418, 5, NULL, 'create', 'facturas', 26, 'Factura creada: FMCR6847 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $119,800.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 15:14:31', '2025-06-20 15:14:31', '2025-06-20 15:14:31'),
(419, 5, NULL, 'create', 'detalles_factura', 137, 'Detalle añadido a factura FMCR6847 - Insumo: FILTRO DE AIRE SUZUKI SWIT - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $40,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:19:19', '2025-06-20 16:19:19', '2025-06-20 16:19:19'),
(420, 5, NULL, 'update', 'facturas', 26, 'Actualización del total de factura FMCR6847 - Nuevo total: $48,671.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:19:19', '2025-06-20 16:19:19', '2025-06-20 16:19:19'),
(421, 5, NULL, 'create', 'detalles_factura', 138, 'Detalle añadido a factura FMCR6847 - Insumo: REFRIGERANTE VERDE HAVOLINE GALON - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $78,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:20:01', '2025-06-20 16:20:01', '2025-06-20 16:20:01'),
(422, 5, NULL, 'update', 'facturas', 26, 'Actualización del total de factura FMCR6847 - Nuevo total: $142,562.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:20:01', '2025-06-20 16:20:01', '2025-06-20 16:20:01'),
(423, 5, NULL, 'delete', 'detalles_factura', 137, 'Detalle eliminado de factura FMCR6847 - Insumo: FILTRO DE AIRE SUZUKI SWIT - Vehículo: OKZ 122 - Total parcial: $40,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:21:32', '2025-06-20 16:21:32', '2025-06-20 16:21:32'),
(424, 5, NULL, 'update', 'facturas', 26, 'Total de factura FMCR6847 actualizado tras eliminar detalle - Total: $142,562.00 → $93,891.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:21:32', '2025-06-20 16:21:32', '2025-06-20 16:21:32'),
(425, 5, NULL, 'delete', 'detalles_factura', 138, 'Detalle eliminado de factura FMCR6847 - Insumo: REFRIGERANTE VERDE HAVOLINE GALON - Vehículo: OKZ 122 - Total parcial: $78,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:21:40', '2025-06-20 16:21:40', '2025-06-20 16:21:40'),
(426, 5, NULL, 'update', 'facturas', 26, 'Total de factura FMCR6847 actualizado tras eliminar detalle - Total: $93,891.00 → $0.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:21:40', '2025-06-20 16:21:40', '2025-06-20 16:21:40'),
(427, 5, NULL, 'create', 'facturas', 27, 'Factura creada: FMCR6847 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $119,800.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:25:55', '2025-06-20 16:25:55', '2025-06-20 16:25:55'),
(428, 5, NULL, 'create', 'detalles_factura', 139, 'Detalle añadido a factura FMCR6847 - Insumo: FILTRO DE AIRE SUZUKI SWIT - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:25:55', '2025-06-20 16:25:55', '2025-06-20 16:25:55'),
(429, 5, NULL, 'create', 'detalles_factura', 140, 'Detalle añadido a factura FMCR6847 - Insumo: REFRIGERANTE VERDE HAVOLINE GALON - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:25:55', '2025-06-20 16:25:55', '2025-06-20 16:25:55'),
(430, 5, NULL, 'details', 'facturas', 27, 'Detalles de factura FMCR6847: Insumo: FILTRO DE AIRE SUZUKI SWIT - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $40,900.00 | Insumo: REFRIGERANTE VERDE HAVOLINE GALON - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $78,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:25:55', '2025-06-20 16:25:55', '2025-06-20 16:25:55'),
(431, 5, NULL, 'create', 'insumos', 211, 'Creación de insumo: FILTRO DE AIRE NISSAN URVAN DIESEL (Código: 2672)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:32:28', '2025-06-20 16:32:28', '2025-06-20 16:32:28'),
(432, 5, NULL, 'create', 'facturas', 28, 'Factura creada: FMCR6844 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $1,697,800.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:53:21', '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(433, 5, NULL, 'create', 'detalles_factura', 141, 'Detalle añadido a factura FMCR6844 - Insumo: FILTRO DE ACEITE PARMO A20 - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:53:21', '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(434, 5, NULL, 'create', 'detalles_factura', 142, 'Detalle añadido a factura FMCR6844 - Insumo: ACEITE URSA SUPER PLUS SAE 15W40 GALON - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:53:21', '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(435, 5, NULL, 'create', 'detalles_factura', 143, 'Detalle añadido a factura FMCR6844 - Insumo: FILTRO DE AIRE NISSAN URVAN DIESEL - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:53:21', '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(436, 5, NULL, 'create', 'detalles_factura', 144, 'Detalle añadido a factura FMCR6844 - Insumo: FILTRO COMBUSTIBLE NISSAN - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:53:21', '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(437, 5, NULL, 'create', 'detalles_factura', 145, 'Detalle añadido a factura FMCR6844 - Insumo: BATERIA VARTA 30HV31200 - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:53:21', '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(438, 5, NULL, 'create', 'detalles_factura', 146, 'Detalle añadido a factura FMCR6844 - Insumo: CABLE #2 - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:53:21', '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(439, 5, NULL, 'create', 'detalles_factura', 147, 'Detalle añadido a factura FMCR6844 - Insumo: CUCHILLA BATERIA - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:53:21', '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(440, 5, NULL, 'create', 'detalles_factura', 148, 'Detalle añadido a factura FMCR6844 - Insumo: TERMINALES 100 AMP  M8 M12 M23 Connectors - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:53:21', '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(441, 5, NULL, 'details', 'facturas', 28, 'Detalles de factura FMCR6844: Insumo: FILTRO DE ACEITE PARMO A20 - Vehículo: ONL 340 - Cantidad: 1.000 - Total: $33,900.00 | Insumo: ACEITE URSA SUPER PLUS SAE 15W40 GALON - Vehículo: ONL 340 - Cantidad: 2.000 - Total: $344,000.00 | Insumo: FILTRO DE AIRE NISSAN URVAN DIESEL - Vehículo: ONL 340 - Cantidad: 1.000 - Total: $66,900.00 | Insumo: FILTRO COMBUSTIBLE NISSAN - Vehículo: ONL 340 - Cantidad: 1.000 - Total: $73,000.00 | Insumo: BATERIA VARTA 30HV31200 - Vehículo: ONL 340 - Cantidad: 1.000 - Total: $900,000.00 | ... y 3 detalles más.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 16:53:21', '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(442, 5, NULL, 'create', 'insumos', 212, 'Creación de insumo: FILTRO AA SUZUKI (Código: 2369)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:00:12', '2025-06-20 17:00:12', '2025-06-20 17:00:12'),
(443, 5, NULL, 'create', 'facturas', 29, 'Factura creada: FMCR6837 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $366,500.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:10:49', '2025-06-20 17:10:49', '2025-06-20 17:10:49'),
(444, 5, NULL, 'create', 'detalles_factura', 149, 'Detalle añadido a factura FMCR6837 - Insumo: FILTRO DE AIRE SUZUKI SWIT - Vehículo: OKZ 123', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:10:49', '2025-06-20 17:10:49', '2025-06-20 17:10:49'),
(445, 5, NULL, 'create', 'detalles_factura', 150, 'Detalle añadido a factura FMCR6837 - Insumo: ACEITE HAVOLINE SYN 5W30 1/4 - Vehículo: OKZ 123', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:10:49', '2025-06-20 17:10:49', '2025-06-20 17:10:49'),
(446, 5, NULL, 'create', 'detalles_factura', 151, 'Detalle añadido a factura FMCR6837 - Insumo: FILTRO DE ACEITE PARMO OLP-005 - Vehículo: OKZ 123', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:10:49', '2025-06-20 17:10:49', '2025-06-20 17:10:49'),
(447, 5, NULL, 'create', 'detalles_factura', 152, 'Detalle añadido a factura FMCR6837 - Insumo: FILTRO AA RENAULT - Vehículo: OKZ 123', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:10:49', '2025-06-20 17:10:49', '2025-06-20 17:10:49'),
(448, 5, NULL, 'create', 'detalles_factura', 153, 'Detalle añadido a factura FMCR6837 - Insumo: REFRIGERANTE VERDE HAVOLINE GALON - Vehículo: OKZ 123', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:10:49', '2025-06-20 17:10:49', '2025-06-20 17:10:49'),
(449, 5, NULL, 'details', 'facturas', 29, 'Detalles de factura FMCR6837: Insumo: FILTRO DE AIRE SUZUKI SWIT - Vehículo: OKZ 123 - Cantidad: 1.000 - Total: $40,900.00 | Insumo: ACEITE HAVOLINE SYN 5W30 1/4 - Vehículo: OKZ 123 - Cantidad: 3.000 - Total: $183,000.00 | Insumo: FILTRO DE ACEITE PARMO OLP-005 - Vehículo: OKZ 123 - Cantidad: 1.000 - Total: $26,800.00 | Insumo: FILTRO AA RENAULT - Vehículo: OKZ 123 - Cantidad: 1.000 - Total: $36,900.00 | Insumo: REFRIGERANTE VERDE HAVOLINE GALON - Vehículo: OKZ 123 - Cantidad: 1.000 - Total: $78,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:10:49', '2025-06-20 17:10:49', '2025-06-20 17:10:49'),
(450, 5, NULL, 'update', 'insumos', 142, 'Actualización de insumo: JUEGO PASTILLAS VEHICULO (Código: 70024)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:33:26', '2025-06-20 17:33:26', '2025-06-20 17:33:26'),
(451, 5, NULL, 'create', 'facturas', 30, 'Factura creada: FMCR6848 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $773,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:41:01', '2025-06-20 17:41:01', '2025-06-20 17:41:01'),
(452, 5, NULL, 'create', 'detalles_factura', 154, 'Detalle añadido a factura FMCR6848 - Insumo: JUEGO PASTILLAS VEHICULO - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:41:02', '2025-06-20 17:41:02', '2025-06-20 17:41:02'),
(453, 5, NULL, 'create', 'detalles_factura', 155, 'Detalle añadido a factura FMCR6848 - Insumo: JUEGO DE PASTILLAS TRASERAS  - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:41:02', '2025-06-20 17:41:02', '2025-06-20 17:41:02'),
(454, 5, NULL, 'create', 'detalles_factura', 156, 'Detalle añadido a factura FMCR6848 - Insumo: LIQUIDO FRENOS DOT4 CUATRO - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:41:02', '2025-06-20 17:41:02', '2025-06-20 17:41:02'),
(455, 5, NULL, 'details', 'facturas', 30, 'Detalles de factura FMCR6848: Insumo: JUEGO PASTILLAS VEHICULO - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $390,000.00 | Insumo: JUEGO DE PASTILLAS TRASERAS  - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $360,000.00 | Insumo: LIQUIDO FRENOS DOT4 CUATRO - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $23,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:41:02', '2025-06-20 17:41:02', '2025-06-20 17:41:02'),
(456, 5, NULL, 'create', 'facturas', 31, 'Factura creada: FMCR6845 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $54,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:45:17', '2025-06-20 17:45:17', '2025-06-20 17:45:17'),
(457, 5, NULL, 'create', 'detalles_factura', 157, 'Detalle añadido a factura FMCR6845 - Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: ONK 436', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:45:18', '2025-06-20 17:45:18', '2025-06-20 17:45:18'),
(458, 5, NULL, 'create', 'detalles_factura', 158, 'Detalle añadido a factura FMCR6845 - Insumo: REFRIGERANTE VERDE HAVOLINE - Vehículo: ONK 436', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:45:18', '2025-06-20 17:45:18', '2025-06-20 17:45:18'),
(459, 5, NULL, 'details', 'facturas', 31, 'Detalles de factura FMCR6845: Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: ONK 436 - Cantidad: 1.000 - Total: $28,000.00 | Insumo: REFRIGERANTE VERDE HAVOLINE - Vehículo: ONK 436 - Cantidad: 1.000 - Total: $26,900.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 17:45:18', '2025-06-20 17:45:18', '2025-06-20 17:45:18'),
(460, 5, NULL, 'create', 'facturas', 32, 'Factura creada: FMCR6846 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $20,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 18:21:19', '2025-06-20 18:21:19', '2025-06-20 18:21:19'),
(461, 5, NULL, 'create', 'detalles_factura', 159, 'Detalle añadido a factura FMCR6846 - Insumo: FUSIBLE 10AMP - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 18:21:19', '2025-06-20 18:21:19', '2025-06-20 18:21:19'),
(462, 5, NULL, 'details', 'facturas', 32, 'Detalles de factura FMCR6846: Insumo: FUSIBLE 10AMP - Vehículo: ONI 917 - Cantidad: 1.000 - Total: $20,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 18:21:19', '2025-06-20 18:21:19', '2025-06-20 18:21:19'),
(463, 5, NULL, 'create', 'insumos', 213, 'Creación de insumo: PORTA FUSIBLE SM (Código: 7261)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 18:32:11', '2025-06-20 18:32:11', '2025-06-20 18:32:11'),
(464, 5, NULL, 'create', 'insumos', 214, 'Creación de insumo: BOMBILLO 12V (Código: 6075)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 18:41:41', '2025-06-20 18:41:41', '2025-06-20 18:41:41'),
(465, 5, NULL, 'create', 'insumos', 215, 'Creación de insumo: BOMBILLO NARVA 12V55W (Código: 7010)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 18:44:58', '2025-06-20 18:44:58', '2025-06-20 18:44:58'),
(466, 5, NULL, 'create', 'insumos', 216, 'Creación de insumo: TORNILLO SM (Código: 70196)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 18:47:47', '2025-06-20 18:47:47', '2025-06-20 18:47:47'),
(467, 5, NULL, 'create', 'insumos', 217, 'Creación de insumo: BOMBA CLUTCH PRINCIPAL (Código: 7230)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 18:50:12', '2025-06-20 18:50:12', '2025-06-20 18:50:12'),
(468, 5, NULL, 'create', 'insumos', 218, 'Creación de insumo: BOMBA CLUTCH PRINCIPAL (Código: 72301)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 18:54:50', '2025-06-20 18:54:50', '2025-06-20 18:54:50'),
(469, 5, NULL, 'delete', 'insumos', 218, 'Eliminación de insumo: BOMBA CLUTCH PRINCIPAL (Código: 72301)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 18:55:00', '2025-06-20 18:55:00', '2025-06-20 18:55:00'),
(470, 5, NULL, 'create', 'facturas', 33, 'Factura creada: FMCR6841 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $1,685,200.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:03:19', '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(471, 5, NULL, 'create', 'detalles_factura', 160, 'Detalle añadido a factura FMCR6841 - Insumo: PORTA FUSIBLE SM - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:03:19', '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(472, 5, NULL, 'create', 'detalles_factura', 161, 'Detalle añadido a factura FMCR6841 - Insumo: FUSIBLE AUTO 15AMP SYSCOM - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:03:19', '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(473, 5, NULL, 'create', 'detalles_factura', 162, 'Detalle añadido a factura FMCR6841 - Insumo: FUSIBLE 10AMP - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:03:19', '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(474, 5, NULL, 'create', 'detalles_factura', 163, 'Detalle añadido a factura FMCR6841 - Insumo: BOMBILLO 12V - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:03:19', '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(475, 5, NULL, 'create', 'detalles_factura', 164, 'Detalle añadido a factura FMCR6841 - Insumo: BOMBILLO NARVA 12V55W - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:03:19', '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(476, 5, NULL, 'create', 'detalles_factura', 165, 'Detalle añadido a factura FMCR6841 - Insumo: ACEITE URSA SUPER PLUS SAE 15W40 - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:03:19', '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(477, 5, NULL, 'create', 'detalles_factura', 166, 'Detalle añadido a factura FMCR6841 - Insumo: FILTRO ACEITE RENAULT KOLEOS OLP-093 - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:03:19', '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(478, 5, NULL, 'create', 'detalles_factura', 167, 'Detalle añadido a factura FMCR6841 - Insumo: FILTRO AIRE RENAULT - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:03:19', '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(479, 5, NULL, 'create', 'detalles_factura', 168, 'Detalle añadido a factura FMCR6841 - Insumo: FILTRO COMBUSTIBLE RENAULT - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:03:19', '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(480, 5, NULL, 'create', 'detalles_factura', 169, 'Detalle añadido a factura FMCR6841 - Insumo: ACEITE URSA SUPER PLUS SAE 15W40 1/4 - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:03:19', '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(481, 5, NULL, 'create', 'detalles_factura', 170, 'Detalle añadido a factura FMCR6841 - Insumo: TORNILLO SM - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:03:19', '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(482, 5, NULL, 'create', 'detalles_factura', 171, 'Detalle añadido a factura FMCR6841 - Insumo: BOMBA CLUTCH PRINCIPAL - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:03:19', '2025-06-20 19:03:19', '2025-06-20 19:03:19');
INSERT INTO `activity_logs` (`id`, `user_id`, `role_name`, `action_type`, `entity_type`, `entity_id`, `details`, `ip_address`, `user_agent`, `session_id`, `device_type`, `browser`, `platform`, `location`, `request_data`, `status`, `duration_ms`, `module`, `sub_action`, `is_suspicious`, `risk_factors`, `action_time`, `created_at`, `updated_at`) VALUES
(483, 5, NULL, 'details', 'facturas', 33, 'Detalles de factura FMCR6841: Insumo: PORTA FUSIBLE SM - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $30,000.00 | Insumo: FUSIBLE AUTO 15AMP SYSCOM - Vehículo: ONL 115 - Cantidad: 3.000 - Total: $15,000.00 | Insumo: FUSIBLE 10AMP - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $10,000.00 | Insumo: BOMBILLO 12V - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $11,900.00 | Insumo: BOMBILLO NARVA 12V55W - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $25,000.00 | ... y 7 detalles más.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:03:19', '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(484, 5, NULL, 'create', 'insumos', 219, 'Creación de insumo: MICHELIN 215/75 R16AGILIS (Código: 4147)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:29:32', '2025-06-20 19:29:32', '2025-06-20 19:29:32'),
(485, 5, NULL, 'create', 'facturas', 34, 'Factura creada: FMCR6840 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $4,476,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:31:03', '2025-06-20 19:31:03', '2025-06-20 19:31:03'),
(486, 5, NULL, 'create', 'detalles_factura', 172, 'Detalle añadido a factura FMCR6840 - Insumo: MICHELIN 215/75 R16AGILIS - Vehículo: OJZ 692', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:31:03', '2025-06-20 19:31:03', '2025-06-20 19:31:03'),
(487, 5, NULL, 'details', 'facturas', 34, 'Detalles de factura FMCR6840: Insumo: MICHELIN 215/75 R16AGILIS - Vehículo: OJZ 692 - Cantidad: 4.000 - Total: $4,476,000.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:31:03', '2025-06-20 19:31:03', '2025-06-20 19:31:03'),
(488, 5, NULL, 'update', 'facturas', 32, 'Detalles de factura FMCR6846 actualizados: FUSIBLE 10AMP (Cant: 1.000, Total: $20,000.00)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:39:18', '2025-06-20 19:39:18', '2025-06-20 19:39:18'),
(489, 5, NULL, 'update', 'facturas', 32, 'Factura FMCR6846 actualizada: Fecha: 2025-06-20 → 2025-06-03', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:39:18', '2025-06-20 19:39:18', '2025-06-20 19:39:18'),
(490, 5, NULL, 'create', 'facturas', 35, 'Factura creada: FMCR6842 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $327,100.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:44:44', '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(491, 5, NULL, 'create', 'detalles_factura', 174, 'Detalle añadido a factura FMCR6842 - Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: OKZ 126', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:44:44', '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(492, 5, NULL, 'create', 'detalles_factura', 175, 'Detalle añadido a factura FMCR6842 - Insumo: ACEITE HAVOLINE SYN 5W30 1/4 - Vehículo: OKZ 126', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:44:44', '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(493, 5, NULL, 'create', 'detalles_factura', 176, 'Detalle añadido a factura FMCR6842 - Insumo: FILTRO DE ACEITE PARMO OLP-005 - Vehículo: OKZ 126', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:44:44', '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(494, 5, NULL, 'create', 'detalles_factura', 177, 'Detalle añadido a factura FMCR6842 - Insumo: FILTRO DE AIRE SUZUKI SWIT - Vehículo: OKZ 126', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:44:44', '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(495, 5, NULL, 'create', 'detalles_factura', 178, 'Detalle añadido a factura FMCR6842 - Insumo: FILTRO AA SUZUKI - Vehículo: OKZ 126', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:44:44', '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(496, 5, NULL, 'create', 'detalles_factura', 179, 'Detalle añadido a factura FMCR6842 - Insumo: LIMPIAPARABRISAS - Vehículo: OKZ 126', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:44:44', '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(497, 5, NULL, 'details', 'facturas', 35, 'Detalles de factura FMCR6842: Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: OKZ 126 - Cantidad: 1.000 - Total: $28,000.00 | Insumo: ACEITE HAVOLINE SYN 5W30 1/4 - Vehículo: OKZ 126 - Cantidad: 3.000 - Total: $183,000.00 | Insumo: FILTRO DE ACEITE PARMO OLP-005 - Vehículo: OKZ 126 - Cantidad: 1.000 - Total: $26,800.00 | Insumo: FILTRO DE AIRE SUZUKI SWIT - Vehículo: OKZ 126 - Cantidad: 1.000 - Total: $40,900.00 | Insumo: FILTRO AA SUZUKI - Vehículo: OKZ 126 - Cantidad: 1.000 - Total: $36,900.00 | ... y 1 detalles más.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:44:44', '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(498, 5, NULL, 'create', 'insumos', 220, 'Creación de insumo: MECANICA CAMBIO BOMBA CLUTCH (Código: 13005)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:51:02', '2025-06-20 19:51:02', '2025-06-20 19:51:02'),
(499, 5, NULL, 'create', 'insumos', 221, 'Creación de insumo: MECANICA REVISION SISTEMA (Código: 13014)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:52:10', '2025-06-20 19:52:10', '2025-06-20 19:52:10'),
(500, 5, NULL, 'update', 'insumos', 221, 'Actualización de insumo: MECANICA REVISION SISTEMA ELECTRICO (Código: 13014)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:52:36', '2025-06-20 19:52:36', '2025-06-20 19:52:36'),
(501, 5, NULL, 'create', 'insumos', 222, 'Creación de insumo: ARREGLO RADIO, ACCESORIOS (Código: 70334)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:55:21', '2025-06-20 19:55:21', '2025-06-20 19:55:21'),
(502, 5, NULL, 'create', 'insumos', 223, 'Creación de insumo: MANTENIMIENTO DE CHAPA (Código: 70129)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 19:58:27', '2025-06-20 19:58:27', '2025-06-20 19:58:27'),
(503, 5, NULL, 'create', 'insumos', 224, 'Creación de insumo: LAVADO Y RASQUETEADO (Código: 14040)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:00:19', '2025-06-20 20:00:19', '2025-06-20 20:00:19'),
(504, 5, NULL, 'create', 'insumos', 225, 'Creación de insumo: MECANICA ARREGLO PUNTE SOPORTE (Código: 13008)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:01:44', '2025-06-20 20:01:44', '2025-06-20 20:01:44'),
(505, 5, NULL, 'create', 'insumos', 226, 'Creación de insumo: MECANICA BAJAR Y MONTAR RADIADOR (Código: 13024)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:03:19', '2025-06-20 20:03:19', '2025-06-20 20:03:19'),
(506, 5, NULL, 'create', 'insumos', 227, 'Creación de insumo: ENDEREZAR Y REPARA RADIADOR (Código: 7194)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:04:23', '2025-06-20 20:04:23', '2025-06-20 20:04:23'),
(507, 5, NULL, 'create', 'insumos', 228, 'Creación de insumo: REPARAR Y ENDEREZAR CONDENSADOR A.A (Código: 7197)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:05:12', '2025-06-20 20:05:12', '2025-06-20 20:05:12'),
(508, 5, NULL, 'create', 'insumos', 229, 'Creación de insumo: RECARGAR AIRE AA (Código: 70059)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:06:42', '2025-06-20 20:06:42', '2025-06-20 20:06:42'),
(509, 5, NULL, 'create', 'insumos', 230, 'Creación de insumo: MONTAJE LLANTA BLINDADA (Código: 15011)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:08:08', '2025-06-20 20:08:08', '2025-06-20 20:08:08'),
(510, 5, NULL, 'create', 'insumos', 231, 'Creación de insumo: MECANICA AJUSTE TREN DELANTERO (Código: 13018)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:10:04', '2025-06-20 20:10:04', '2025-06-20 20:10:04'),
(511, 5, NULL, 'create', 'facturas', 36, 'Factura creada: FMCR6849 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $3,417,400.00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(512, 5, NULL, 'create', 'detalles_factura', 180, 'Detalle añadido a factura FMCR6849 - Insumo: MECANICA AJUSTE TREN DELANTERO - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(513, 5, NULL, 'create', 'detalles_factura', 181, 'Detalle añadido a factura FMCR6849 - Insumo: MECANICA CAMBIO BOMBA CLUTCH - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(514, 5, NULL, 'create', 'detalles_factura', 182, 'Detalle añadido a factura FMCR6849 - Insumo: MECANICA REVISION SISTEMA ELECTRICO - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(515, 5, NULL, 'create', 'detalles_factura', 183, 'Detalle añadido a factura FMCR6849 - Insumo: ALINEACION  Y  BALANCEOS LLANTAS - Vehículo: OJZ 692', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(516, 5, NULL, 'create', 'detalles_factura', 184, 'Detalle añadido a factura FMCR6849 - Insumo: MECANICA REVISION SISTEMA ELECTRICO - Vehículo: ONK 436', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(517, 5, NULL, 'create', 'detalles_factura', 185, 'Detalle añadido a factura FMCR6849 - Insumo: LIMPIEZA Y/O MANTENIMIENTO  PIEZAS - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(518, 5, NULL, 'create', 'detalles_factura', 186, 'Detalle añadido a factura FMCR6849 - Insumo: ARREGLO RADIO, ACCESORIOS - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(519, 5, NULL, 'create', 'detalles_factura', 187, 'Detalle añadido a factura FMCR6849 - Insumo: MANTENIMIENTO DE CHAPA - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(520, 5, NULL, 'create', 'detalles_factura', 188, 'Detalle añadido a factura FMCR6849 - Insumo: LAVADO Y RASQUETEADO - Vehículo: ONI 917', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(521, 5, NULL, 'create', 'detalles_factura', 189, 'Detalle añadido a factura FMCR6849 - Insumo: MECANICA REVISION SISTEMA ELECTRICO - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(522, 5, NULL, 'create', 'detalles_factura', 190, 'Detalle añadido a factura FMCR6849 - Insumo: MECANICA ARREGLO PUNTE SOPORTE - Vehículo: OJZ 729', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(523, 5, NULL, 'create', 'detalles_factura', 191, 'Detalle añadido a factura FMCR6849 - Insumo: MECANICA BAJAR Y MONTAR RADIADOR - Vehículo: OJZ 729', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(524, 5, NULL, 'create', 'detalles_factura', 192, 'Detalle añadido a factura FMCR6849 - Insumo: ENDEREZAR Y REPARA RADIADOR - Vehículo: OJZ 729', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(525, 5, NULL, 'create', 'detalles_factura', 193, 'Detalle añadido a factura FMCR6849 - Insumo: REPARAR Y ENDEREZAR CONDENSADOR A.A - Vehículo: OJZ 729', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(526, 5, NULL, 'create', 'detalles_factura', 194, 'Detalle añadido a factura FMCR6849 - Insumo: RECARGAR AIRE AA - Vehículo: OJZ 729', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(527, 5, NULL, 'create', 'detalles_factura', 195, 'Detalle añadido a factura FMCR6849 - Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: OJZ 733', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(528, 5, NULL, 'create', 'detalles_factura', 196, 'Detalle añadido a factura FMCR6849 - Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(529, 5, NULL, 'create', 'detalles_factura', 197, 'Detalle añadido a factura FMCR6849 - Insumo: MONTAJE LLANTA BLINDADA - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(530, 5, NULL, 'create', 'detalles_factura', 198, 'Detalle añadido a factura FMCR6849 - Insumo: MECANICA CAMBIO PASTILLAS Y/O MANTENIMIENTO FRENOS - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(531, 5, NULL, 'details', 'facturas', 36, 'Detalles de factura FMCR6849: Insumo: MECANICA AJUSTE TREN DELANTERO - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $119,000.00 | Insumo: MECANICA CAMBIO BOMBA CLUTCH - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $166,600.00 | Insumo: MECANICA REVISION SISTEMA ELECTRICO - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $166,600.00 | Insumo: ALINEACION  Y  BALANCEOS LLANTAS - Vehículo: OJZ 692 - Cantidad: 1.000 - Total: $170,900.00 | Insumo: MECANICA REVISION SISTEMA ELECTRICO - Vehículo: ONK 436 - Cantidad: 1.000 - Total: $166,600.00 | ... y 14 detalles más.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:28', '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(532, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:53:47', '2025-06-20 20:53:47', '2025-06-20 20:53:47'),
(533, 5, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:54:20', '2025-06-20 20:54:20', '2025-06-20 20:54:20'),
(534, 5, NULL, 'export', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los datos del dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-20 20:56:58', '2025-06-20 20:56:58', '2025-06-20 20:56:58'),
(535, 5, NULL, 'delete', 'users', 3, 'Eliminación de usuario: Cristian Salamanca (Email: salamanca@gmail.com)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-25 14:20:51', '2025-06-25 14:20:51', '2025-06-25 14:20:51'),
(536, 5, NULL, 'delete', 'users', 6, 'Eliminación de usuario: Daniver Torres (Email: daniver@gmail.com)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-25 14:20:55', '2025-06-25 14:20:55', '2025-06-25 14:20:55'),
(537, 5, NULL, 'delete', 'users', 8, 'Eliminación de usuario: ESTACION DE SERVICIO (Email: estaciondeserviciola25@gmail.com)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-25 14:20:57', '2025-06-25 14:20:57', '2025-06-25 14:20:57'),
(538, 5, NULL, 'delete', 'users', 2, 'Eliminación de usuario: Kevin David (Email: kevin@gmail.com)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-25 14:21:01', '2025-06-25 14:21:01', '2025-06-25 14:21:01'),
(539, 5, NULL, 'create', 'users', 9, 'Usuario creado: Armando Bermudez (Email: abermudezpaez@gmail.com)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-25 14:24:45', '2025-06-25 14:24:45', '2025-06-25 14:24:45'),
(540, 5, NULL, 'update', 'users', 9, 'Actualización de usuario: Armando Bermudez (ID: 9)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-25 14:25:02', '2025-06-25 14:25:02', '2025-06-25 14:25:02'),
(541, 10, NULL, 'preview', 'documentos', 2, 'Usuario Cristian Salamanca Robles visualizó el documento \'FMCR6156\'', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-25 16:58:23', '2025-06-25 16:58:23', '2025-06-25 16:58:23'),
(542, 5, NULL, 'update', 'users', 9, 'Actualización de usuario: Armando Bermudez (ID: 9)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-25 17:43:49', '2025-06-25 17:43:49', '2025-06-25 17:43:49'),
(543, 9, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Armando Bermudez Paez consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-25 19:11:24', '2025-06-25 19:11:24', '2025-06-25 19:11:24'),
(544, 9, NULL, 'view', 'dashboard-consultas', NULL, 'Usuario Armando Bermudez Paez consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-25 19:17:11', '2025-06-25 19:17:11', '2025-06-25 19:17:11'),
(545, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'U7C4huxIDGAWFHjX1ocm8nZdOJ0DKuos0zaHIGlG', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-06-25 22:01:37', '2025-06-25 22:01:37', '2025-06-25 22:01:37'),
(546, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5UFP3qM7jZbDg8v8ZHPqPx2CcXNrClDUDKdPi9G2', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-06-26 11:22:28', '2025-06-26 11:22:28', '2025-06-26 11:22:28'),
(547, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5UFP3qM7jZbDg8v8ZHPqPx2CcXNrClDUDKdPi9G2', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-06-26 11:22:28', '2025-06-26 11:22:28', '2025-06-26 11:22:28'),
(548, 5, 'Administrador', 'preview', 'documentos', 2, 'Usuario Carlos Jairton Valderrama Orobios visualizó el documento \'FMCR6156\'', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'tm8dod2g5bGLHbJCFyw8rNGorhD5kWCvK6lq4CLw', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Documentos', NULL, 0, NULL, '2025-06-26 13:14:55', '2025-06-26 13:14:55', '2025-06-26 13:14:55'),
(549, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'tm8dod2g5bGLHbJCFyw8rNGorhD5kWCvK6lq4CLw', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-06-26 15:41:16', '2025-06-26 15:41:16', '2025-06-26 15:41:16'),
(550, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'tm8dod2g5bGLHbJCFyw8rNGorhD5kWCvK6lq4CLw', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-06-26 15:41:51', '2025-06-26 15:41:51', '2025-06-26 15:41:51'),
(551, 5, NULL, 'update', 'users', 10, 'Actualización de usuario: Cristian Salamanca (ID: 10)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', NULL, NULL, NULL, NULL, NULL, NULL, 'success', NULL, NULL, NULL, 0, NULL, '2025-06-27 20:57:11', '2025-06-27 20:57:11', '2025-06-27 20:57:11'),
(552, 10, 'Proveedor', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'FdLFi6yfiL7EJmOvp46UBZKlXqAgj5u5ZYk7gWIf', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-06-27 21:03:15', '2025-06-27 21:03:15', '2025-06-27 21:03:15'),
(553, 10, 'Proveedor', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'FdLFi6yfiL7EJmOvp46UBZKlXqAgj5u5ZYk7gWIf', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-06-27 21:03:15', '2025-06-27 21:03:15', '2025-06-27 21:03:15'),
(554, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'dlZQpidxIgSEylDuOFvtbvAzs0gvtndhsGbumWIM', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-06-27 21:03:24', '2025-06-27 21:03:24', '2025-06-27 21:03:24'),
(555, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'dlZQpidxIgSEylDuOFvtbvAzs0gvtndhsGbumWIM', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-06-27 21:03:24', '2025-06-27 21:03:24', '2025-06-27 21:03:24'),
(556, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'YYtnVIDOnjjRNOOlDsZZW7HHSs2FnuEu6hJF5ohv', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-01 12:13:36', '2025-07-01 12:13:36', '2025-07-01 12:13:36'),
(557, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'YYtnVIDOnjjRNOOlDsZZW7HHSs2FnuEu6hJF5ohv', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-01 12:13:37', '2025-07-01 12:13:37', '2025-07-01 12:13:37'),
(558, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 12:22:31', '2025-07-01 12:22:31', '2025-07-01 12:22:31'),
(559, 5, 'Administrador', 'create', 'eventos_vehiculares', 1, 'Usuario creó nuevo evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'create_event', 0, NULL, '2025-07-01 12:23:30', '2025-07-01 12:23:30', '2025-07-01 12:23:30'),
(560, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 12:23:30', '2025-07-01 12:23:30', '2025-07-01 12:23:30'),
(561, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 12:24:43', '2025-07-01 12:24:43', '2025-07-01 12:24:43'),
(562, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 12:35:07', '2025-07-01 12:35:07', '2025-07-01 12:35:07'),
(563, 5, 'Administrador', 'create', 'eventos_vehiculares', 2, 'Usuario creó nuevo evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'create_event', 0, NULL, '2025-07-01 12:55:42', '2025-07-01 12:55:42', '2025-07-01 12:55:42'),
(564, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 12:55:43', '2025-07-01 12:55:43', '2025-07-01 12:55:43'),
(565, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 12:56:09', '2025-07-01 12:56:09', '2025-07-01 12:56:09'),
(566, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '4IxBVl9ipYwvCFSOYJdKr91HiSGtLoC1wOd0hLT3', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-01 13:30:41', '2025-07-01 13:30:41', '2025-07-01 13:30:41'),
(567, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '4IxBVl9ipYwvCFSOYJdKr91HiSGtLoC1wOd0hLT3', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-01 13:30:41', '2025-07-01 13:30:41', '2025-07-01 13:30:41'),
(568, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'kMWJsW7JbDC1IMXIuSHUYK1bcM0iitXNOdJHlwLq', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 13:32:35', '2025-07-01 13:32:35', '2025-07-01 13:32:35'),
(569, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 13:34:37', '2025-07-01 13:34:37', '2025-07-01 13:34:37'),
(570, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 14:14:49', '2025-07-01 14:14:49', '2025-07-01 14:14:49'),
(571, 5, 'Administrador', 'create', 'eventos_vehiculares', 3, 'Usuario creó nuevo evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'create_event', 0, NULL, '2025-07-01 14:45:01', '2025-07-01 14:45:01', '2025-07-01 14:45:01'),
(572, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 14:45:01', '2025-07-01 14:45:01', '2025-07-01 14:45:01'),
(573, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-07-01 15:17:41', '2025-07-01 15:17:41', '2025-07-01 15:17:41'),
(574, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-07-01 15:28:27', '2025-07-01 15:28:27', '2025-07-01 15:28:27'),
(575, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-07-01 15:33:36', '2025-07-01 15:33:36', '2025-07-01 15:33:36'),
(576, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-07-01 15:36:06', '2025-07-01 15:36:06', '2025-07-01 15:36:06'),
(577, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-07-01 15:39:11', '2025-07-01 15:39:11', '2025-07-01 15:39:11'),
(578, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-07-01 15:39:29', '2025-07-01 15:39:29', '2025-07-01 15:39:29'),
(579, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-07-01 15:40:29', '2025-07-01 15:40:29', '2025-07-01 15:40:29'),
(580, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 16:16:24', '2025-07-01 16:16:24', '2025-07-01 16:16:24'),
(581, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 16:19:06', '2025-07-01 16:19:06', '2025-07-01 16:19:06'),
(582, 5, 'Administrador', 'create', 'eventos_vehiculares', 4, 'Usuario creó nuevo evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'create_event', 0, NULL, '2025-07-01 16:19:44', '2025-07-01 16:19:44', '2025-07-01 16:19:44'),
(583, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 16:19:44', '2025-07-01 16:19:44', '2025-07-01 16:19:44'),
(584, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 16:31:44', '2025-07-01 16:31:44', '2025-07-01 16:31:44'),
(585, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 17:32:10', '2025-07-01 17:32:10', '2025-07-01 17:32:10'),
(586, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 18:00:11', '2025-07-01 18:00:11', '2025-07-01 18:00:11'),
(587, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 18:00:22', '2025-07-01 18:00:22', '2025-07-01 18:00:22'),
(588, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:00:36', '2025-07-01 18:00:36', '2025-07-01 18:00:36'),
(589, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 18:00:38', '2025-07-01 18:00:38', '2025-07-01 18:00:38'),
(590, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 18:07:21', '2025-07-01 18:07:21', '2025-07-01 18:07:21'),
(591, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 18:08:34', '2025-07-01 18:08:34', '2025-07-01 18:08:34'),
(592, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:08:42', '2025-07-01 18:08:42', '2025-07-01 18:08:42'),
(593, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 18:08:47', '2025-07-01 18:08:47', '2025-07-01 18:08:47');
INSERT INTO `activity_logs` (`id`, `user_id`, `role_name`, `action_type`, `entity_type`, `entity_id`, `details`, `ip_address`, `user_agent`, `session_id`, `device_type`, `browser`, `platform`, `location`, `request_data`, `status`, `duration_ms`, `module`, `sub_action`, `is_suspicious`, `risk_factors`, `action_time`, `created_at`, `updated_at`) VALUES
(594, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 18:18:22', '2025-07-01 18:18:22', '2025-07-01 18:18:22'),
(595, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 18:27:42', '2025-07-01 18:27:42', '2025-07-01 18:27:42'),
(596, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 18:28:09', '2025-07-01 18:28:09', '2025-07-01 18:28:09'),
(597, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 18:28:28', '2025-07-01 18:28:28', '2025-07-01 18:28:28'),
(598, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:28:46', '2025-07-01 18:28:46', '2025-07-01 18:28:46'),
(599, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:33:47', '2025-07-01 18:33:47', '2025-07-01 18:33:47'),
(600, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:33:51', '2025-07-01 18:33:51', '2025-07-01 18:33:51'),
(601, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:33:55', '2025-07-01 18:33:55', '2025-07-01 18:33:55'),
(602, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:33:58', '2025-07-01 18:33:58', '2025-07-01 18:33:58'),
(603, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:34:25', '2025-07-01 18:34:25', '2025-07-01 18:34:25'),
(604, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:34:30', '2025-07-01 18:34:30', '2025-07-01 18:34:30'),
(605, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:34:34', '2025-07-01 18:34:34', '2025-07-01 18:34:34'),
(606, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:34:53', '2025-07-01 18:34:53', '2025-07-01 18:34:53'),
(607, 5, 'Administrador', 'create', 'eventos_vehiculares', 5, 'Usuario creó nuevo evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'create_event', 0, NULL, '2025-07-01 18:35:45', '2025-07-01 18:35:45', '2025-07-01 18:35:45'),
(608, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:35:45', '2025-07-01 18:35:45', '2025-07-01 18:35:45'),
(609, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 18:35:49', '2025-07-01 18:35:49', '2025-07-01 18:35:49'),
(610, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 18:36:13', '2025-07-01 18:36:13', '2025-07-01 18:36:13'),
(611, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 18:44:31', '2025-07-01 18:44:31', '2025-07-01 18:44:31'),
(612, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:44:45', '2025-07-01 18:44:45', '2025-07-01 18:44:45'),
(613, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:44:50', '2025-07-01 18:44:50', '2025-07-01 18:44:50'),
(614, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:53:49', '2025-07-01 18:53:49', '2025-07-01 18:53:49'),
(615, 5, 'Administrador', 'create', 'eventos_vehiculares', 6, 'Usuario creó nuevo evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'create_event', 0, NULL, '2025-07-01 18:54:30', '2025-07-01 18:54:30', '2025-07-01 18:54:30'),
(616, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:54:30', '2025-07-01 18:54:30', '2025-07-01 18:54:30'),
(617, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 18:54:34', '2025-07-01 18:54:34', '2025-07-01 18:54:34'),
(618, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 18:59:56', '2025-07-01 18:59:56', '2025-07-01 18:59:56'),
(619, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 19:00:27', '2025-07-01 19:00:27', '2025-07-01 19:00:27'),
(620, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 19:00:58', '2025-07-01 19:00:58', '2025-07-01 19:00:58'),
(621, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 19:04:36', '2025-07-01 19:04:36', '2025-07-01 19:04:36'),
(622, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 19:04:40', '2025-07-01 19:04:40', '2025-07-01 19:04:40'),
(623, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 19:04:45', '2025-07-01 19:04:45', '2025-07-01 19:04:45'),
(624, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:140.0) Gecko/20100101 Firefox/140.0', 'stqXhiND1rFmrW7a22PHKGmMizS2vnogwpd9OwVP', 'desktop', 'Firefox 140.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-01 19:09:23', '2025-07-01 19:09:23', '2025-07-01 19:09:23'),
(625, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:140.0) Gecko/20100101 Firefox/140.0', 'stqXhiND1rFmrW7a22PHKGmMizS2vnogwpd9OwVP', 'desktop', 'Firefox 140.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-01 19:09:23', '2025-07-01 19:09:23', '2025-07-01 19:09:23'),
(626, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:140.0) Gecko/20100101 Firefox/140.0', 'RQb0zzg0K4xaI4QpoTSaig0Wfmu021mMBV3unXux', 'desktop', 'Firefox 140.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 19:09:29', '2025-07-01 19:09:29', '2025-07-01 19:09:29'),
(627, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:140.0) Gecko/20100101 Firefox/140.0', 'RQb0zzg0K4xaI4QpoTSaig0Wfmu021mMBV3unXux', 'desktop', 'Firefox 140.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 19:09:33', '2025-07-01 19:09:33', '2025-07-01 19:09:33'),
(628, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 19:16:57', '2025-07-01 19:16:57', '2025-07-01 19:16:57'),
(629, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 19:17:00', '2025-07-01 19:17:00', '2025-07-01 19:17:00'),
(630, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 19:17:07', '2025-07-01 19:17:07', '2025-07-01 19:17:07'),
(631, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 19:17:19', '2025-07-01 19:17:19', '2025-07-01 19:17:19'),
(632, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 19:39:44', '2025-07-01 19:39:44', '2025-07-01 19:39:44'),
(633, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 19:39:48', '2025-07-01 19:39:48', '2025-07-01 19:39:48'),
(634, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 19:44:19', '2025-07-01 19:44:19', '2025-07-01 19:44:19'),
(635, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 20:02:16', '2025-07-01 20:02:16', '2025-07-01 20:02:16'),
(636, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 20:02:19', '2025-07-01 20:02:19', '2025-07-01 20:02:19'),
(637, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 20:02:22', '2025-07-01 20:02:22', '2025-07-01 20:02:22'),
(638, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 20:02:24', '2025-07-01 20:02:24', '2025-07-01 20:02:24'),
(639, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 20:02:29', '2025-07-01 20:02:29', '2025-07-01 20:02:29'),
(640, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 20:09:58', '2025-07-01 20:09:58', '2025-07-01 20:09:58'),
(641, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 20:10:30', '2025-07-01 20:10:30', '2025-07-01 20:10:30'),
(642, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 20:10:33', '2025-07-01 20:10:33', '2025-07-01 20:10:33'),
(643, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 22:09:18', '2025-07-01 22:09:18', '2025-07-01 22:09:18'),
(644, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 22:09:21', '2025-07-01 22:09:21', '2025-07-01 22:09:21'),
(645, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-07-01 22:11:55', '2025-07-01 22:11:55', '2025-07-01 22:11:55'),
(646, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'VRM4iXYAtJh15XZJw4XWvZMaa6MxIThFHsVxGxDj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-07-01 22:11:55', '2025-07-01 22:11:55', '2025-07-01 22:11:55'),
(647, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'UybYLqLmkT9jIUyn1MqGkLqXKmMakOonaeAqFfyg', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-01 22:12:23', '2025-07-01 22:12:23', '2025-07-01 22:12:23'),
(648, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'UybYLqLmkT9jIUyn1MqGkLqXKmMakOonaeAqFfyg', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-01 22:12:23', '2025-07-01 22:12:23', '2025-07-01 22:12:23'),
(649, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'czCGr273b36cvMIUK8W5o9ChMVSmGIcbLJvhKO2F', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-01 22:13:00', '2025-07-01 22:13:00', '2025-07-01 22:13:00'),
(650, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'czCGr273b36cvMIUK8W5o9ChMVSmGIcbLJvhKO2F', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 22:13:03', '2025-07-01 22:13:03', '2025-07-01 22:13:03'),
(651, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'czCGr273b36cvMIUK8W5o9ChMVSmGIcbLJvhKO2F', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 22:16:47', '2025-07-01 22:16:47', '2025-07-01 22:16:47'),
(652, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Symfony', 'ie7k5ir9edqmOpFQx6GuiM7bJ22d4WEWhTYC0KT8', 'desktop', ' ', ' ', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-01 22:18:07', '2025-07-01 22:18:07', '2025-07-01 22:18:07'),
(653, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Symfony', 'ie7k5ir9edqmOpFQx6GuiM7bJ22d4WEWhTYC0KT8', 'desktop', ' ', ' ', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-01 22:18:07', '2025-07-01 22:18:07', '2025-07-01 22:18:07'),
(654, 5, 'Administrador', 'view', 'eventos_vehiculares', 6, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Symfony', 'ie7k5ir9edqmOpFQx6GuiM7bJ22d4WEWhTYC0KT8', 'desktop', ' ', ' ', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 22:18:07', '2025-07-01 22:18:07', '2025-07-01 22:18:07'),
(655, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Symfony', 'ukhN1VMzH6oQJvQVfP1qiLgSBBypwAmmz7v6Az5v', 'desktop', ' ', ' ', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-01 22:20:02', '2025-07-01 22:20:02', '2025-07-01 22:20:02'),
(656, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Symfony', 'ukhN1VMzH6oQJvQVfP1qiLgSBBypwAmmz7v6Az5v', 'desktop', ' ', ' ', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-01 22:20:02', '2025-07-01 22:20:02', '2025-07-01 22:20:02'),
(657, 5, 'Administrador', 'view', 'eventos_vehiculares', 6, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Symfony', 'ukhN1VMzH6oQJvQVfP1qiLgSBBypwAmmz7v6Az5v', 'desktop', ' ', ' ', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 22:20:02', '2025-07-01 22:20:02', '2025-07-01 22:20:02'),
(658, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'czCGr273b36cvMIUK8W5o9ChMVSmGIcbLJvhKO2F', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-01 22:21:56', '2025-07-01 22:21:56', '2025-07-01 22:21:56'),
(659, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'czCGr273b36cvMIUK8W5o9ChMVSmGIcbLJvhKO2F', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-07-01 22:22:01', '2025-07-01 22:22:01', '2025-07-01 22:22:01'),
(660, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'czCGr273b36cvMIUK8W5o9ChMVSmGIcbLJvhKO2F', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-07-01 22:22:01', '2025-07-01 22:22:01', '2025-07-01 22:22:01'),
(661, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MsT9U796Iu630cf5gx7Zb1DFflwi8xaf5Hey9CGe', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-02 12:09:37', '2025-07-02 12:09:37', '2025-07-02 12:09:37'),
(662, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MsT9U796Iu630cf5gx7Zb1DFflwi8xaf5Hey9CGe', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-02 12:09:37', '2025-07-02 12:09:37', '2025-07-02 12:09:37'),
(663, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5o8zKuye8IkqAnF1SZJFf0Yu501WQ7BQ1wJV1ohN', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 12:20:51', '2025-07-02 12:20:51', '2025-07-02 12:20:51'),
(664, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5o8zKuye8IkqAnF1SZJFf0Yu501WQ7BQ1wJV1ohN', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 12:21:04', '2025-07-02 12:21:04', '2025-07-02 12:21:04'),
(665, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5o8zKuye8IkqAnF1SZJFf0Yu501WQ7BQ1wJV1ohN', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 12:21:07', '2025-07-02 12:21:07', '2025-07-02 12:21:07'),
(666, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5o8zKuye8IkqAnF1SZJFf0Yu501WQ7BQ1wJV1ohN', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-07-02 12:24:01', '2025-07-02 12:24:01', '2025-07-02 12:24:01'),
(667, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5o8zKuye8IkqAnF1SZJFf0Yu501WQ7BQ1wJV1ohN', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-07-02 12:24:01', '2025-07-02 12:24:01', '2025-07-02 12:24:01'),
(668, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'jABQGwnMUlSzXM7l77ZXMj8M0LzGRf8GmtQdnxq3', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-02 12:24:21', '2025-07-02 12:24:21', '2025-07-02 12:24:21'),
(669, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'jABQGwnMUlSzXM7l77ZXMj8M0LzGRf8GmtQdnxq3', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-02 12:24:21', '2025-07-02 12:24:21', '2025-07-02 12:24:21'),
(670, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 12:24:27', '2025-07-02 12:24:27', '2025-07-02 12:24:27'),
(671, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 12:24:30', '2025-07-02 12:24:30', '2025-07-02 12:24:30'),
(672, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 12:25:03', '2025-07-02 12:25:03', '2025-07-02 12:25:03'),
(673, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 12:57:08', '2025-07-02 12:57:08', '2025-07-02 12:57:08'),
(674, 5, 'Administrador', 'view', 'eventos_vehiculares', NULL, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 12:59:06', '2025-07-02 12:59:06', '2025-07-02 12:59:06'),
(675, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:02:52', '2025-07-02 13:02:52', '2025-07-02 13:02:52'),
(676, 5, 'Administrador', 'view', 'eventos_vehiculares', 6, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 13:02:58', '2025-07-02 13:02:58', '2025-07-02 13:02:58'),
(677, 5, 'Administrador', 'view', 'eventos_vehiculares', 6, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 13:03:54', '2025-07-02 13:03:54', '2025-07-02 13:03:54'),
(678, 5, 'Administrador', 'view', 'eventos_vehiculares', 6, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 13:04:40', '2025-07-02 13:04:40', '2025-07-02 13:04:40'),
(679, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:05:14', '2025-07-02 13:05:14', '2025-07-02 13:05:14'),
(680, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:05:32', '2025-07-02 13:05:32', '2025-07-02 13:05:32'),
(681, 5, 'Administrador', 'view', 'eventos_vehiculares', 6, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 13:05:39', '2025-07-02 13:05:39', '2025-07-02 13:05:39'),
(682, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:05:52', '2025-07-02 13:05:52', '2025-07-02 13:05:52'),
(683, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:06:29', '2025-07-02 13:06:29', '2025-07-02 13:06:29'),
(684, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:10:10', '2025-07-02 13:10:10', '2025-07-02 13:10:10'),
(685, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:15:53', '2025-07-02 13:15:53', '2025-07-02 13:15:53'),
(686, 5, 'Administrador', 'view', 'eventos_vehiculares', 6, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 13:16:00', '2025-07-02 13:16:00', '2025-07-02 13:16:00'),
(687, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:16:10', '2025-07-02 13:16:10', '2025-07-02 13:16:10'),
(688, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:16:29', '2025-07-02 13:16:29', '2025-07-02 13:16:29'),
(689, 5, 'Administrador', 'create', 'eventos_vehiculares', 7, 'Usuario creó nuevo evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'create_event', 0, NULL, '2025-07-02 13:18:34', '2025-07-02 13:18:34', '2025-07-02 13:18:34'),
(690, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:18:34', '2025-07-02 13:18:34', '2025-07-02 13:18:34'),
(691, 5, 'Administrador', 'view', 'eventos_vehiculares', 6, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 13:18:39', '2025-07-02 13:18:39', '2025-07-02 13:18:39'),
(692, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:18:42', '2025-07-02 13:18:42', '2025-07-02 13:18:42'),
(693, 5, 'Administrador', 'view', 'eventos_vehiculares', 7, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 13:18:44', '2025-07-02 13:18:44', '2025-07-02 13:18:44'),
(694, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:47:50', '2025-07-02 13:47:50', '2025-07-02 13:47:50'),
(695, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:49:26', '2025-07-02 13:49:26', '2025-07-02 13:49:26'),
(696, 5, 'Administrador', 'view', 'eventos_vehiculares', 7, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 13:49:33', '2025-07-02 13:49:33', '2025-07-02 13:49:33'),
(697, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:56:54', '2025-07-02 13:56:54', '2025-07-02 13:56:54'),
(698, 5, 'Administrador', 'view', 'eventos_vehiculares', 7, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 13:58:27', '2025-07-02 13:58:27', '2025-07-02 13:58:27'),
(699, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:58:38', '2025-07-02 13:58:38', '2025-07-02 13:58:38'),
(700, 5, 'Administrador', 'view', 'eventos_vehiculares', 7, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 13:58:40', '2025-07-02 13:58:40', '2025-07-02 13:58:40');
INSERT INTO `activity_logs` (`id`, `user_id`, `role_name`, `action_type`, `entity_type`, `entity_id`, `details`, `ip_address`, `user_agent`, `session_id`, `device_type`, `browser`, `platform`, `location`, `request_data`, `status`, `duration_ms`, `module`, `sub_action`, `is_suspicious`, `risk_factors`, `action_time`, `created_at`, `updated_at`) VALUES
(701, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 13:58:43', '2025-07-02 13:58:43', '2025-07-02 13:58:43'),
(702, 5, 'Administrador', 'view', 'eventos_vehiculares', 7, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 13:58:49', '2025-07-02 13:58:49', '2025-07-02 13:58:49'),
(703, 5, 'Administrador', 'view', 'eventos_vehiculares', 7, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 14:01:22', '2025-07-02 14:01:22', '2025-07-02 14:01:22'),
(704, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 14:01:32', '2025-07-02 14:01:32', '2025-07-02 14:01:32'),
(705, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 14:08:46', '2025-07-02 14:08:46', '2025-07-02 14:08:46'),
(706, 5, 'Administrador', 'view', 'eventos_vehiculares', 6, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 14:11:45', '2025-07-02 14:11:45', '2025-07-02 14:11:45'),
(707, 5, 'Administrador', 'view', 'eventos_vehiculares', 6, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 14:11:53', '2025-07-02 14:11:53', '2025-07-02 14:11:53'),
(708, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 14:11:56', '2025-07-02 14:11:56', '2025-07-02 14:11:56'),
(709, 5, 'Administrador', 'update', 'eventos_vehiculares', NULL, 'Usuario actualizó evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'update_event', 0, NULL, '2025-07-02 14:12:13', '2025-07-02 14:12:13', '2025-07-02 14:12:13'),
(710, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 14:12:13', '2025-07-02 14:12:13', '2025-07-02 14:12:13'),
(711, 5, 'Administrador', 'update', 'eventos_vehiculares', NULL, 'Usuario actualizó evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'update_event', 0, NULL, '2025-07-02 14:13:53', '2025-07-02 14:13:53', '2025-07-02 14:13:53'),
(712, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'MWvLJAdU63TDFqBLgE8DIkdaAgwiNoCUPAh3ScFj', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 14:13:53', '2025-07-02 14:13:53', '2025-07-02 14:13:53'),
(713, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Symfony', 'x10taHR6xpHiZEMO4jo6uS3BMamLPSPUwnbe7qwI', 'desktop', ' ', ' ', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-02 17:09:36', '2025-07-02 17:09:36', '2025-07-02 17:09:36'),
(714, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Symfony', 'x10taHR6xpHiZEMO4jo6uS3BMamLPSPUwnbe7qwI', 'desktop', ' ', ' ', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-02 17:09:36', '2025-07-02 17:09:36', '2025-07-02 17:09:36'),
(715, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'uZxNRR7J578aC7080bdbTxKlgNgyuXKwcyQJLn5J', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-02 17:39:38', '2025-07-02 17:39:38', '2025-07-02 17:39:38'),
(716, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'uZxNRR7J578aC7080bdbTxKlgNgyuXKwcyQJLn5J', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-07-02 17:39:38', '2025-07-02 17:39:38', '2025-07-02 17:39:38'),
(717, 5, 'Administrador', 'update', 'eventos_vehiculares', 7, 'Usuario actualizó evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5eB0RjsTym7D4FpZcpRW9eTpESq2h8XB5xsJYoTz', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'update_event', 0, NULL, '2025-07-02 17:39:51', '2025-07-02 17:39:51', '2025-07-02 17:39:51'),
(718, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5eB0RjsTym7D4FpZcpRW9eTpESq2h8XB5xsJYoTz', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 17:39:51', '2025-07-02 17:39:51', '2025-07-02 17:39:51'),
(719, 5, 'Administrador', 'update', 'eventos_vehiculares', 7, 'Usuario actualizó evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5eB0RjsTym7D4FpZcpRW9eTpESq2h8XB5xsJYoTz', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'update_event', 0, NULL, '2025-07-02 17:40:03', '2025-07-02 17:40:03', '2025-07-02 17:40:03'),
(720, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5eB0RjsTym7D4FpZcpRW9eTpESq2h8XB5xsJYoTz', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 17:40:03', '2025-07-02 17:40:03', '2025-07-02 17:40:03'),
(721, 5, 'Administrador', 'update', 'eventos_vehiculares', 6, 'Usuario actualizó evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5eB0RjsTym7D4FpZcpRW9eTpESq2h8XB5xsJYoTz', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'update_event', 0, NULL, '2025-07-02 17:40:12', '2025-07-02 17:40:12', '2025-07-02 17:40:12'),
(722, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5eB0RjsTym7D4FpZcpRW9eTpESq2h8XB5xsJYoTz', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 17:40:12', '2025-07-02 17:40:12', '2025-07-02 17:40:12'),
(723, 5, 'Administrador', 'view', 'eventos_vehiculares', 7, 'Usuario consultó detalles de evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5eB0RjsTym7D4FpZcpRW9eTpESq2h8XB5xsJYoTz', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-07-02 17:40:18', '2025-07-02 17:40:18', '2025-07-02 17:40:18'),
(724, 5, 'Administrador', 'update', 'eventos_vehiculares', 7, 'Usuario actualizó evento vehicular', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5eB0RjsTym7D4FpZcpRW9eTpESq2h8XB5xsJYoTz', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'update_event', 0, NULL, '2025-07-02 17:42:55', '2025-07-02 17:42:55', '2025-07-02 17:42:55'),
(725, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '5eB0RjsTym7D4FpZcpRW9eTpESq2h8XB5xsJYoTz', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-07-02 17:42:55', '2025-07-02 17:42:55', '2025-07-02 17:42:55');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `centros_costos`
--

CREATE TABLE `centros_costos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `codigo_cent_costo` varchar(50) NOT NULL,
  `nom_cent_costo` varchar(100) NOT NULL,
  `estado` enum('Activo','Inactivo') NOT NULL DEFAULT 'Activo',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `centros_costos`
--

INSERT INTO `centros_costos` (`id`, `codigo_cent_costo`, `nom_cent_costo`, `estado`, `created_at`, `updated_at`) VALUES
(0, '1004', 'Oficina Gerencia General', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1050', 'Control interno', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1055', 'Control Interno Disciplinario', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1012', 'Jefatura oficina Asesor de planeacion', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1013', 'Proyectos', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1020', 'Mercadeo', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1030', 'Mejoramiento continuo y garantía de la calidad', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1031', 'Auditoría medica', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1041', 'Oficina Asesoría Jurídica', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1201', 'Oficina gerencia administrativa', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1511', 'Oficina gestión de Talento Humano', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1513', 'Salud ocupacional', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1514', 'Bienestar social', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1515', 'Nomina relaciones laborales', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1517', 'Pasivo prestacional', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1061', 'Jefatura Oficina gestión de la información', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1202', 'Centro documental', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1070', 'Estadística y archivo de historias clínicas', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1063', 'Archivo general correspondencia', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1706', 'Planta telefónica', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1550', 'Oficina Gestión Técnica y logística', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1702', 'Mantenimiento caldera', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1703', 'Mantenimiento mecánico', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1704', 'Mantenimiento locativo', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1705', 'Mantenimiento Biomedico', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1707', 'Central de gases', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1802', 'Imprenta', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1803', 'Costurero (Roperia)', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1810', 'Lavandería', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1811', 'Gestión ambiental', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1601', 'Suministros', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1602', 'Compras', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1603', 'Almacén general', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1606', 'Servicio de alimentación (cocina y repostero)', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1609', 'Lactario', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1301', 'Atención al Usuario CIAU', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1308', 'Trabajo social', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1311', 'Quejas y reclamos', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1090', 'OFICINA ASESORA DE COMUNICACIONES', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1101', 'Oficina subgerencia financiera', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1161', 'Contratación', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1110', 'Presupuesto y Contabilidad', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1150', 'Inventarios', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1170', 'Costos', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1130', 'Crédito y Cobranzas', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1140', 'Facturación', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1513', 'Salud ocupacional', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1514', 'Bienestar social', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1515', 'Nomina relaciones laborales', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1517', 'Pasivo prestacional', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1061', 'Jefatura Oficina gestión de la información', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1202', 'Centro documental', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1070', 'Estadística y archivo de historias clínicas', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1063', 'Archivo general correspondencia', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1706', 'Planta telefónica', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1550', 'Oficina Gestión Técnica y logística', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1702', 'Mantenimiento caldera', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1703', 'Mantenimiento mecánico', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1704', 'Mantenimiento locativo', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1705', 'Mantenimiento Biomedico', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1707', 'Central de gases', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1802', 'Imprenta', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1803', 'Costurero (Roperia)', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1810', 'Lavandería', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1811', 'Gestión ambiental', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1601', 'Suministros', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1602', 'Compras', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1603', 'Almacén general', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1606', 'Servicio de alimentación (cocina y repostero)', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1609', 'Lactario', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1301', 'Atención al Usuario CIAU', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1308', 'Trabajo social', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1311', 'Quejas y reclamos', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1090', 'OFICINA ASESORA DE COMUNICACIONES', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1101', 'Oficina subgerencia financiera', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1161', 'Contratación', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1110', 'Presupuesto y Contabilidad', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1150', 'Inventarios', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1170', 'Costos', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1130', 'Crédito y Cobranzas', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1140', 'Facturación', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1160', 'Estampilla prohospitales', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1120', 'Tesoreria General', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '100', 'Jubilados y pensionados', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '300', 'Revisor fiscal', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '400', 'Sindicato de trabajadores oficiales', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '401', 'Sindicato de servidores públicos', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '402', 'Sindicato de Empleados Publicos', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '501', 'Departamento de medicina interna', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '502', 'Departamento de pediatría', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '503', 'Departamento de cirugía', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '504', 'Sección de ortopedia', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '505', 'Sección de otorrinolaringología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '506', 'Departamento de neurocirugía', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '507', 'Departamento de gineco-obstetricia', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '508', 'Departamento de anestesiología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '509', 'Sección de urología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '510', 'Departamento de medicina física y rehabilitación', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '511', 'Sección de oftalmología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '512', 'Biblioteca univalle', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '600', 'Fondo empleados huv', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '701', 'Restaurante y cafetería séptimo piso', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '800', 'Voluntariado', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1560', 'Capellanía', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1807', 'Arrendamientos (no existe físicamente)', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1901', 'Jefatura oficina gerencia servicios de salud', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1080', 'Epidemiología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1401', 'Coordinación oficina academica', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1410', 'Docencia asistencial y extensión', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1420', 'Investigación', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1904', 'Oficina Coordinacion de Enfermería', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '3100', 'Coordinacion Ginecología y Obstetricia', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9100', 'Coordinación de Pediatría', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9801', 'Coordinación medicina interna', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9799', 'Trasplantes', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9113', 'Sala pediatría general', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9114', 'Sala pediatría infecto', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9115', 'Unid. Recién nacidos (cirena)', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '6115', 'Sala cirugía pediatrica ana frank', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '6175', 'U.c.i. cipaf pediatría ana frank', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '6192', 'Soporte nutricional pediatrico', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '6193', 'Terapia enterostomal pediátrica', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9810', 'Sala medica hombres', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9815', 'Sala medica mujeres', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '8600', 'Unidad salud mental hospitalización', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '8700', 'Terapia ocupacional u.s.m.', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '3101', 'Admisión y sala de partos', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '3102', 'Unidad de alto riesgo obstétrico 1', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '3103', 'Unidad de alto riesgo obstétrico 2- antes sala alto riesgo septico', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '3115', 'Sala de puerperio', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '3143', 'Unidad de diagnóstico perinatal', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '8615', 'Unid salud mental consulta externa', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9116', 'Banco de Leche', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9117', 'Unidad de Cuidado Especial', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7099', 'Cons. Ext. Trasplante', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '4203', 'Quirofano Trasplante', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9401', 'Hospitalizacion trasplante', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '6100', 'Coordinación de Area Quirúrgica', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9400', 'Sala de ortopedia', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '6125', 'Sala cirugía hombres', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '6133', 'Sala cirugía mujeres', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '8150', 'Sala de neurocirugía', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '6240', 'Unidad de quemados', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '4201', 'Quirófano central', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '4202', 'Quirofano Cardio', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '4700', 'Recuperación', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '3120', 'Quirófano partos', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1801', 'Jefatura central de esterilización', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7017', 'Endoscopia', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '6201', 'Soporte nutricional adulto y terapia enterostomal', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '2001', 'Coordinación de urgencias y emergencias', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '2005', 'Central de referencia y contra-referencia', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '2003', 'Transporte asistencial', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '2103', 'Unidad de trauma y reanimación', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '2106', 'Observación cirugía', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '2201', 'Filtro urgencias (consultorios de urgencias)', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '2204', 'Medicina interna urgencias', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1910', 'Toxicología clínica analítica y ambiental', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '2108', 'Pediatria urgencias', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '2207', 'Sala SOAT Urgencias', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '2107', 'Sala de procedimientos de urgencias', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5001', 'Coordinación Apoyo Diagnóstico y Terapéutico', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1501', 'Oficina servicio farmaceutico', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1604', 'Servicio farmaceútico', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '1605', 'Nutrición y dietética', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5100', 'Imagenología Rx', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5103', 'Ecografía', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5104', 'Cardiologia no Invasiva AIREC', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5105', 'Tomografía', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5110', 'Mamografia', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5112', 'Cardiologia Invasiva (Hemodinamia)', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5113', 'Electroenfecefalografía/VIDEO T', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5117', 'Tomografo Univalle', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5630', 'Medicina nuclear', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5311', 'Resonancia magnética', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5300', 'Laboratorio clínico general', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5600', 'Laboratorio de patología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5601', 'Consulta post morten', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7009', 'Fisiatria', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7209', 'Electrodiagnostico', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7210', 'Terapia física', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7225', 'Terapia ocupacional', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7238', 'Terapia del lenguaje', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7240', 'Terapia respiratoria', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7242', 'Rehabilitación cardiopulmonar', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7037', 'Nutrición y dietética', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9880', 'Unidad renal diálisis', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '8200', 'U.c.i. neurocirugía', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '6275', 'Terapia intensiva (UCI)', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9820', 'Unidad cuidado intermedio', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5621', 'Banco de sangre', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7008', 'Coordinación Servicios ambulatorios', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '8810', 'Coordinación oncología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '8815', 'Oncología hospitalización', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7010', 'Quimioterapia', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7013', 'Ginecología consulta externa', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7095', 'Pediatría (consulta externa)', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7004', 'Dermatología consulta externa', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7011', 'Geriatría - gerontología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7020', 'Medicina interna consulta externa', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7080', 'Psicologia', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7260', 'Programa vida', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9826', 'Cardiología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9830', 'Neumología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7007', 'Estomatología-odontología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7027', 'Ortopedia', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7029', 'Otorrinolaringología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7034', 'Urología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7038', 'Oftalmología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7200', 'Cirugía consulta externa', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7207', 'Neurocirugía', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7208', 'Unidad de oncología', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '5400', 'Radioterapia', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '9805', 'Programa de atención domiciliaria', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '6220', 'Especialidades quirúrgicas (vascular, gastro, tórax, cardiovascular, general)', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '6232', 'Cirugia plastica', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7096', 'Programa Inserción Catéter Central (P.I.C.C)', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7097', 'Consultorio Rosa', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00'),
(0, '7098', 'Enfermedades Huerfanas', 'Activo', '2025-04-28 22:30:00', '2025-04-28 22:30:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `deta_factura`
--

CREATE TABLE `deta_factura` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cod_factura` varchar(255) NOT NULL,
  `cod_insumo` varchar(255) NOT NULL,
  `placa_vehiculo` varchar(255) NOT NULL,
  `cantidad` decimal(10,3) NOT NULL,
  `valor_unit` decimal(10,3) NOT NULL DEFAULT 0.000,
  `subtotal` decimal(10,3) NOT NULL DEFAULT 0.000,
  `total_parcial` decimal(10,3) NOT NULL DEFAULT 0.000,
  `iva` decimal(10,3) NOT NULL DEFAULT 0.000,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `deta_factura`
--

INSERT INTO `deta_factura` (`id`, `cod_factura`, `cod_insumo`, `placa_vehiculo`, `cantidad`, `valor_unit`, `subtotal`, `total_parcial`, `iva`, `created_at`, `updated_at`) VALUES
(8, 'FMCR6635', '13054', 'ONI 917', 1.000, 963900.000, 963900.000, 1190000.000, 226100.000, '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(9, 'FMCR6635', '70319', 'ONI 917', 1.000, 2073600.000, 2073600.000, 2560000.000, 486400.000, '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(10, 'FMCR6635', '7415', 'ONI 917', 1.000, 332100.000, 332100.000, 410000.000, 77900.000, '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(11, 'FMCR6635', '70239', 'ONI 917', 1.000, 178200.000, 178200.000, 220000.000, 41800.000, '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(12, 'FMCR6635', '7181', 'ONI 917', 2.000, 4050.000, 8100.000, 10000.000, 1900.000, '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(13, 'FMCR6635', '1015', 'ONI 917', 3.000, 38900.000, 116700.000, 116700.000, 0.000, '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(14, 'FMCR6635', '1092', 'ONI 917', 1.000, 16000.000, 16000.000, 16000.000, 0.000, '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(15, 'FMCR6635', '70110', 'ONI 917', 1.000, 134946.000, 134946.000, 166600.000, 31654.000, '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(16, 'FMCR6635', '70212', 'ONI 917', 1.000, 97200.000, 97200.000, 120000.000, 22800.000, '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(17, 'FMCR6635', '1022', 'ONI 917', 1.000, 51000.000, 51000.000, 51000.000, 0.000, '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(18, 'FMCR6635', '14019', 'ONI 917', 1.000, 58320.000, 58320.000, 72000.000, 13680.000, '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(19, 'FMCR6635', '14010', 'ONI 917', 1.000, 32400.000, 32400.000, 40000.000, 7600.000, '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(20, 'FMCR6635', '14049', 'ONI 917', 1.000, 40905.000, 40905.000, 50500.000, 9595.000, '2025-05-19 18:03:09', '2025-05-19 18:03:09'),
(21, 'FMCR6637', '1020', 'ONL 340', 2.000, 138000.000, 276000.000, 276000.000, 0.000, '2025-05-19 19:44:12', '2025-05-19 19:44:12'),
(22, 'FMCR6637', '76196', 'ONL 340', 1.000, 27459.000, 27459.000, 33900.000, 6441.000, '2025-05-19 19:44:12', '2025-05-19 19:44:12'),
(23, 'FMCR6637', '76199', 'ONL 340', 1.000, 59130.000, 59130.000, 73000.000, 13870.000, '2025-05-19 19:44:12', '2025-05-19 19:44:12'),
(24, 'FMCR6637', '75321', 'ONL 340', 1.000, 46008.000, 46008.000, 56800.000, 10792.000, '2025-05-19 19:44:12', '2025-05-19 19:44:12'),
(25, 'FMCR6637', '1048', 'ONL 340', 2.000, 172000.000, 344000.000, 344000.000, 0.000, '2025-05-19 19:44:12', '2025-05-19 19:44:12'),
(26, 'FMCR6637', '76196', 'ONL 340', 1.000, 27459.000, 27459.000, 33900.000, 6441.000, '2025-05-19 19:44:12', '2025-05-19 19:44:12'),
(27, 'FMCR6637', '75321', 'ONL 340', 1.000, 46008.000, 46008.000, 56800.000, 10792.000, '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(28, 'FMCR6637', '76199', 'ONL 340', 1.000, 59130.000, 59130.000, 73000.000, 13870.000, '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(29, 'FMCR6637', '15018', 'ONL 340', 2.000, 13689.000, 27378.000, 33800.000, 6422.000, '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(30, 'FMCR6637', '14020', 'ONL 340', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(31, 'FMCR6637', '10006', 'ONL 340', 1.000, 138429.000, 138429.000, 170900.000, 32471.000, '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(32, 'FMCR6637', '13023', 'ONL 340', 1.000, 115668.000, 115668.000, 142800.000, 27132.000, '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(33, 'FMCR6637', '13023', 'ONL 340', 1.000, 217890.000, 217890.000, 269000.000, 51110.000, '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(34, 'FMCR6637', '7009', 'ONL 340', 1.000, 32400.000, 32400.000, 40000.000, 7600.000, '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(35, 'FMCR6637', '7053', 'ONL 340', 3.000, 2430.000, 7290.000, 9000.000, 1710.000, '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(36, 'FMCR6637', '12001', 'ONL 340', 1.000, 8100.000, 8100.000, 10000.000, 1900.000, '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(37, 'FMCR6637', '4118', 'ONL 340', 4.000, 696600.000, 2786400.000, 3440000.000, 653600.000, '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(38, 'FMCR6637', '6138', 'ONL 340', 4.000, 12555.000, 50220.000, 62000.000, 11780.000, '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(39, 'FMCR6637', '7150', 'ONL 340', 1.000, 72090.000, 72090.000, 89000.000, 16910.000, '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(40, 'FMCR6637', '7215', 'ONL 340', 1.000, 291600.000, 291600.000, 360000.000, 68400.000, '2025-05-19 19:44:13', '2025-05-19 19:44:13'),
(41, 'FMCR6632', '7130', 'OJZ 750', 1.000, 891000.000, 891000.000, 1100000.000, 209000.000, '2025-05-19 21:56:56', '2025-05-19 21:56:56'),
(42, 'FMCR6632', '1107', 'OJZ 750', 9.247, 3750.000, 34676.250, 34676.250, 0.000, '2025-05-19 21:56:56', '2025-05-19 21:56:56'),
(43, 'FMCR6631', '14007', 'ONL 288', 1.000, 31185.000, 31185.000, 38500.000, 7315.000, '2025-05-19 23:37:06', '2025-05-19 23:37:06'),
(44, 'FMCR6631', '14007', 'ONL 288', 1.000, 31185.000, 31185.000, 38500.000, 7315.000, '2025-05-19 23:37:06', '2025-05-19 23:37:06'),
(45, 'FMCR6633', '1034', 'OKZ 122', 3.000, 61000.000, 183000.000, 183000.000, 0.000, '2025-05-19 23:47:08', '2025-05-19 23:47:08'),
(46, 'FMCR6633', '2109', 'OKZ 122', 1.000, 21708.000, 21708.000, 26800.000, 5092.000, '2025-05-19 23:47:08', '2025-05-19 23:47:08'),
(47, 'FMCR6633', '15003', 'OKZ 122', 1.000, 22680.000, 22680.000, 28000.000, 5320.000, '2025-05-19 23:47:08', '2025-05-19 23:47:08'),
(48, 'FMCR6633', '70175', 'OKZ 122', 1.000, 29889.000, 29889.000, 36900.000, 7011.000, '2025-05-19 23:47:08', '2025-05-19 23:47:08'),
(49, 'FMCR6630', '15003', 'ONK 140', 1.000, 19058.822, 19058.822, 23529.410, 4470.588, '2025-05-20 00:01:20', '2025-05-20 00:01:20'),
(50, 'FMCR6629', '1034', 'OKZ 123', 3.000, 61000.000, 183000.000, 183000.000, 0.000, '2025-05-20 01:32:52', '2025-05-20 01:32:52'),
(51, 'FMCR6629', '2109', 'OKZ 123', 1.000, 21708.000, 21708.000, 26800.000, 5092.000, '2025-05-20 01:32:52', '2025-05-20 01:32:52'),
(52, 'FMCR6629', '15003', 'OKZ 123', 1.000, 22680.000, 22680.000, 28000.000, 5320.000, '2025-05-20 01:32:52', '2025-05-20 01:32:52'),
(53, 'FMCR6628', '15003', 'OKZ 125', 1.000, 19058.822, 19058.822, 23529.410, 4470.588, '2025-05-20 01:36:26', '2025-05-20 01:36:26'),
(54, 'FMCR6626', '13055', 'ONK 436', 1.000, 191160.000, 191160.000, 236000.000, 44840.000, '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(55, 'FMCR6626', '72214', 'ONK 436', 1.000, 77112.000, 77112.000, 95200.000, 18088.000, '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(56, 'FMCR6626', '3397', 'ONK 436', 4.000, 170100.000, 680400.000, 840000.000, 159600.000, '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(57, 'FMCR6626', '6076', 'ONK 436', 4.000, 12555.000, 50220.000, 62000.000, 11780.000, '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(58, 'FMCR6626', '70082', 'ONK 436', 2.000, 72900.000, 145800.000, 180000.000, 34200.000, '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(59, 'FMCR6626', '70140', 'ONK 436', 1.000, 194400.000, 194400.000, 240000.000, 45600.000, '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(60, 'FMCR6626', '6202', 'ONK 436', 1.000, 63909.000, 63909.000, 78900.000, 14991.000, '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(61, 'FMCR6626', '7118', 'ONK 436', 1.000, 121500.000, 121500.000, 150000.000, 28500.000, '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(62, 'FMCR6626', '6064', 'ONK 436', 1.000, 9315.000, 9315.000, 11500.000, 2185.000, '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(63, 'FMCR6626', '14020', 'ONK 436', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(64, 'FMCR6626', '10006', 'ONK 436', 1.000, 138429.000, 138429.000, 170900.000, 32471.000, '2025-05-20 03:04:31', '2025-05-20 03:04:31'),
(65, 'FMCR6625', '14019', 'ONK 063', 1.000, 58320.000, 58320.000, 72000.000, 13680.000, '2025-05-20 03:15:28', '2025-05-20 03:15:28'),
(66, 'FMCR6625', '7318', 'ONK 063', 1.000, 283500.000, 283500.000, 350000.000, 66500.000, '2025-05-20 03:15:28', '2025-05-20 03:15:28'),
(67, 'FMCR6625', '7102', 'ONK 063', 1.000, 161919.000, 161919.000, 199900.000, 37981.000, '2025-05-20 03:15:28', '2025-05-20 03:15:28'),
(68, 'FMCR6154', '6202', 'ONL 288', 1.000, 62289.000, 62289.000, 76900.000, 14611.000, '2025-05-20 17:47:19', '2025-05-20 17:47:19'),
(69, 'FMCR6154', '78361', 'ONL 288', 1.000, 21708.000, 21708.000, 26800.000, 5092.000, '2025-05-20 17:47:19', '2025-05-20 17:47:19'),
(70, 'FMCR6154', '78699', 'ONL 288', 1.000, 21789.000, 21789.000, 26900.000, 5111.000, '2025-05-20 17:47:20', '2025-05-20 17:47:20'),
(71, 'FMCR6154', '76201', 'ONL 288', 1.000, 34749.000, 34749.000, 42900.000, 8151.000, '2025-05-20 17:47:20', '2025-05-20 17:47:20'),
(72, 'FMCR6154', '76185', 'ONL 288', 1.000, 315900.000, 315900.000, 390000.000, 74100.000, '2025-05-20 17:47:20', '2025-05-20 17:47:20'),
(73, 'FMCR6154', '6064', 'ONL 288', 1.000, 9315.000, 9315.000, 11500.000, 2185.000, '2025-05-20 17:47:20', '2025-05-20 17:47:20'),
(74, 'FMCR6154', '2266', 'ONL 288', 1.000, 42849.000, 42849.000, 52900.000, 10051.000, '2025-05-20 18:13:23', '2025-05-20 18:13:23'),
(75, 'FMCR6154', '2266', 'ONL 288', 1.000, 118989.000, 118989.000, 146900.000, 27911.000, '2025-05-20 18:14:28', '2025-05-20 18:14:28'),
(76, 'FMCR6154', '2165', 'ONL 288', 1.000, 40338.000, 40338.000, 49800.000, 9462.000, '2025-05-20 18:15:04', '2025-05-20 18:15:04'),
(77, 'FMCR6154', '2047', 'ONL 288', 1.000, 22599.000, 22599.000, 27900.000, 5301.000, '2025-05-20 18:15:38', '2025-05-20 18:15:38'),
(78, 'FMCR6154', '2662', 'ONL 288', 1.000, 48519.000, 48519.000, 59900.000, 11381.000, '2025-05-20 18:19:57', '2025-05-20 20:25:37'),
(79, 'FMCR6154', '2243', 'ONL 288', 1.000, 29079.000, 29079.000, 35900.000, 6821.000, '2025-05-20 18:21:17', '2025-05-20 18:21:17'),
(80, 'FMCR6154', '7319', 'ONL 288', 1.000, 745200.000, 745200.000, 920000.000, 174800.000, '2025-05-20 18:21:49', '2025-05-20 18:21:49'),
(81, 'FMCR6154', '6065', 'ONL 288', 1.000, 80000.000, 80000.000, 80000.000, 0.000, '2025-05-20 18:22:18', '2025-05-20 18:22:18'),
(82, 'FMCR6154', '6091', 'ONL 288', 1.000, 40500.000, 40500.000, 50000.000, 9500.000, '2025-05-20 18:23:55', '2025-05-20 18:23:55'),
(83, 'FMCR6154', '1099', 'ONL 288', 1.000, 52000.000, 52000.000, 52000.000, 0.000, '2025-05-20 18:24:28', '2025-05-20 18:24:28'),
(84, 'FMCR6154', '9054', 'ONL 288', 1.000, 388800.000, 388800.000, 480000.000, 91200.000, '2025-05-20 18:24:58', '2025-05-20 18:24:58'),
(85, 'FMCR6154', '76196', 'ONL 288', 1.000, 27459.000, 27459.000, 33900.000, 6441.000, '2025-05-20 18:49:54', '2025-05-20 18:49:54'),
(86, 'FMCR6154', '75321', 'ONL 288', 1.000, 50949.000, 50949.000, 62900.000, 11951.000, '2025-05-20 19:53:12', '2025-05-20 19:53:35'),
(87, 'FMCR6154', '70121', 'ONL 288', 1.000, 255150.000, 255150.000, 315000.000, 59850.000, '2025-05-20 20:28:11', '2025-05-20 20:28:11'),
(88, 'FMCR6155', '1014', 'IHQ 991', 1.000, 134000.000, 134000.000, 134000.000, 0.000, '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(89, 'FMCR6155', '1020', 'IHQ 991', 1.000, 138000.000, 138000.000, 138000.000, 0.000, '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(90, 'FMCR6155', '1019', 'IHQ 991', 4.000, 36500.000, 146000.000, 146000.000, 0.000, '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(91, 'FMCR6155', '1020', 'IHQ 991', 2.000, 138000.000, 276000.000, 276000.000, 0.000, '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(92, 'FMCR6155', '1007', 'IHQ 991', 4.000, 34500.000, 138000.000, 138000.000, 0.000, '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(93, 'FMCR6155', '1093', 'IHQ 991', 2.000, 70000.000, 140000.000, 140000.000, 0.000, '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(94, 'FMCR6155', '1049', 'IHQ 991', 4.000, 43000.000, 172000.000, 172000.000, 0.000, '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(95, 'FMCR6155', '1022', 'IHQ 991', 2.000, 51000.000, 102000.000, 102000.000, 0.000, '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(96, 'FMCR6155', '12002', 'IHQ 991', 1.000, 3240.000, 3240.000, 4000.000, 760.000, '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(97, 'FMCR6155', '1048', 'IHQ 991', 1.000, 172000.000, 172000.000, 172000.000, 0.000, '2025-05-20 20:57:51', '2025-05-20 20:57:51'),
(99, 'FMCR6156', '14006', 'OKZ 122', 1.000, 72495.000, 72495.000, 89500.000, 17005.000, '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(100, 'FMCR6156', '14049', 'OKZ 122', 1.000, 40905.000, 40905.000, 50500.000, 9595.000, '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(101, 'FMCR6156', '15003', 'OKZ 122', 1.000, 22680.000, 22680.000, 28000.000, 5320.000, '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(102, 'FMCR6156', '7352', 'OKZ 122', 1.000, 307800.000, 307800.000, 380000.000, 72200.000, '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(103, 'FMCR6156', '13023', 'OKZ 122', 1.000, 106029.000, 106029.000, 130900.000, 24871.000, '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(104, 'FMCR6156', '13058', 'OKZ 122', 1.000, 486000.000, 486000.000, 600000.000, 114000.000, '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(105, 'FMCR6156', '7215', 'OKZ 122', 1.000, 145800.000, 145800.000, 180000.000, 34200.000, '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(106, 'FMCR6156', '701101', 'OKZ 122', 1.000, 623700.000, 623700.000, 770000.000, 146300.000, '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(107, 'FMCR6156', '7317', 'OKZ 122', 1.000, 190350.000, 190350.000, 235000.000, 44650.000, '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(108, 'FMCR6156', '7111', 'OKZ 122', 1.000, 140454.000, 140454.000, 173400.000, 32946.000, '2025-05-21 18:14:15', '2025-05-21 18:14:15'),
(109, 'FMCR6627', '14007', 'ONL 031', 1.000, 31185.000, 31185.000, 38500.000, 7315.000, '2025-05-22 18:26:51', '2025-05-22 18:26:51'),
(110, 'FMCR6639', '1004', 'PLANTA', 1.000, 33500.000, 33500.000, 33500.000, 0.000, '2025-05-22 18:44:15', '2025-05-22 18:44:15'),
(111, 'FMCR6639', '9015', 'PLANTA', 2.000, 1296000.000, 2592000.000, 3200000.000, 608000.000, '2025-05-22 18:44:15', '2025-05-22 18:44:15'),
(112, 'FMCR6638', '13028', 'ONL 115', 1.000, 125307.000, 125307.000, 154700.000, 29393.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(113, 'FMCR6638', '7425', 'ONL 115', 1.000, 113400.000, 113400.000, 140000.000, 26600.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(114, 'FMCR6638', '7605', 'ONL 115', 1.000, 32400.000, 32400.000, 40000.000, 7600.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(115, 'FMCR6638', '70244', 'ONL 115', 1.000, 121500.000, 121500.000, 150000.000, 28500.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(116, 'FMCR6638', '70078', 'ONL 115', 1.000, 32400.000, 32400.000, 40000.000, 7600.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(117, 'FMCR6638', '701101', 'ONL 115', 1.000, 97200.000, 97200.000, 120000.000, 22800.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(118, 'FMCR6638', '14020', 'ONL 115', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(119, 'FMCR6638', '1020', 'ONL 115', 2.000, 138000.000, 276000.000, 276000.000, 0.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(120, 'FMCR6638', '2415', 'ONL 115', 1.000, 45360.000, 45360.000, 56000.000, 10640.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(121, 'FMCR6638', '2403', 'ONL 115', 1.000, 56619.000, 56619.000, 69900.000, 13281.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(122, 'FMCR6638', '2416', 'ONL 115', 1.000, 32319.000, 32319.000, 39900.000, 7581.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(123, 'FMCR6638', '15003', 'ONL 115', 1.000, 22680.000, 22680.000, 28000.000, 5320.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(124, 'FMCR6638', '14020', 'ONL 115', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(125, 'FMCR6638', '7150', 'ONL 115', 1.000, 72090.000, 72090.000, 89000.000, 16910.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(126, 'FMCR6638', '70158', 'ONL 115', 1.000, 2430.000, 2430.000, 3000.000, 570.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(127, 'FMCR6638', '70040', 'ONL 115', 1.000, 234900.000, 234900.000, 290000.000, 55100.000, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
(128, 'FMCR6634', '1034', 'OKZ 126', 3.000, 61000.000, 183000.000, 183000.000, 0.000, '2025-05-22 21:11:12', '2025-05-22 21:11:12'),
(129, 'FMCR6634', '2109', 'OKZ 126', 1.000, 21708.000, 21708.000, 26800.000, 5092.000, '2025-05-22 21:11:12', '2025-05-22 21:11:12'),
(130, 'FMCR6634', '15003', 'OKZ 126', 1.000, 22680.000, 22680.000, 28000.000, 5320.000, '2025-05-22 21:11:12', '2025-05-22 21:11:12'),
(131, 'FMCR6636', '14006', 'IHQ 991', 1.000, 72495.000, 72495.000, 89500.000, 17005.000, '2025-05-23 12:31:59', '2025-05-23 12:31:59'),
(132, 'FMCR6636', '7236', 'IHQ 991', 1.000, 810000.000, 810000.000, 1000000.000, 190000.000, '2025-05-23 12:31:59', '2025-05-23 12:31:59'),
(133, 'FMCR6636', '14006', 'IHQ 991', 1.000, 72495.000, 72495.000, 89500.000, 17005.000, '2025-05-23 12:31:59', '2025-05-23 12:31:59'),
(134, 'FMCR6636', '7040', 'IHQ 991', 1.000, 291600.000, 291600.000, 360000.000, 68400.000, '2025-05-23 12:31:59', '2025-05-23 12:31:59'),
(135, 'FMCR6636', '6064', 'IHQ 991', 1.000, 9315.000, 9315.000, 11500.000, 2185.000, '2025-05-23 12:31:59', '2025-05-23 12:31:59'),
(136, 'FMCR6636', '70086', 'IHQ 991', 1.000, 178200.000, 178200.000, 220000.000, 41800.000, '2025-05-23 12:31:59', '2025-05-23 12:41:42'),
(139, 'FMCR6847', '2522', 'OKZ 122', 1.000, 40900.000, 33129.000, 40900.000, 7771.000, '2025-06-20 16:25:55', '2025-06-20 16:25:55'),
(140, 'FMCR6847', '6202', 'OKZ 122', 1.000, 78900.000, 63909.000, 78900.000, 14991.000, '2025-06-20 16:25:55', '2025-06-20 16:25:55'),
(141, 'FMCR6844', '76196', 'ONL 340', 1.000, 33900.000, 27459.000, 33900.000, 6441.000, '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(142, 'FMCR6844', '1020', 'ONL 340', 2.000, 172000.000, 344000.000, 344000.000, 0.000, '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(143, 'FMCR6844', '2672', 'ONL 340', 1.000, 66900.000, 54189.000, 66900.000, 12711.000, '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(144, 'FMCR6844', '2428', 'ONL 340', 1.000, 73000.000, 59130.000, 73000.000, 13870.000, '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(145, 'FMCR6844', '74404', 'ONL 340', 1.000, 900000.000, 729000.000, 900000.000, 171000.000, '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(146, 'FMCR6844', '70048', 'ONL 340', 1.000, 160000.000, 129600.000, 160000.000, 30400.000, '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(147, 'FMCR6844', '70015', 'ONL 340', 1.000, 75000.000, 60750.000, 75000.000, 14250.000, '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(148, 'FMCR6844', '6025', 'ONL 340', 3.000, 15000.000, 36450.000, 45000.000, 8550.000, '2025-06-20 16:53:21', '2025-06-20 16:53:21'),
(149, 'FMCR6837', '2522', 'OKZ 123', 1.000, 40900.000, 33129.000, 40900.000, 7771.000, '2025-06-20 17:10:49', '2025-06-20 17:10:49'),
(150, 'FMCR6837', '1034', 'OKZ 123', 3.000, 61000.000, 183000.000, 183000.000, 0.000, '2025-06-20 17:10:49', '2025-06-20 17:10:49'),
(151, 'FMCR6837', '2109', 'OKZ 123', 1.000, 26800.000, 21708.000, 26800.000, 5092.000, '2025-06-20 17:10:49', '2025-06-20 17:10:49'),
(152, 'FMCR6837', '76256', 'OKZ 123', 1.000, 36900.000, 29889.000, 36900.000, 7011.000, '2025-06-20 17:10:49', '2025-06-20 17:10:49'),
(153, 'FMCR6837', '6202', 'OKZ 123', 1.000, 78900.000, 63909.000, 78900.000, 14991.000, '2025-06-20 17:10:49', '2025-06-20 17:10:49'),
(154, 'FMCR6848', '70024', 'ONL 288', 1.000, 390000.000, 315900.000, 390000.000, 74100.000, '2025-06-20 17:41:02', '2025-06-20 17:41:02'),
(155, 'FMCR6848', '64094', 'ONL 288', 1.000, 360000.000, 291600.000, 360000.000, 68400.000, '2025-06-20 17:41:02', '2025-06-20 17:41:02'),
(156, 'FMCR6848', '78533', 'ONL 288', 1.000, 23000.000, 23000.000, 23000.000, 0.000, '2025-06-20 17:41:02', '2025-06-20 17:41:02'),
(157, 'FMCR6845', '15003', 'ONK 436', 1.000, 28000.000, 22680.000, 28000.000, 5320.000, '2025-06-20 17:45:17', '2025-06-20 17:45:17'),
(158, 'FMCR6845', '78699', 'ONK 436', 1.000, 26900.000, 21789.000, 26900.000, 5111.000, '2025-06-20 17:45:18', '2025-06-20 17:45:18'),
(160, 'FMCR6841', '7261', 'ONL 115', 1.000, 30000.000, 24300.000, 30000.000, 5700.000, '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(161, 'FMCR6841', '7181', 'ONL 115', 3.000, 5000.000, 12150.000, 15000.000, 2850.000, '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(162, 'FMCR6841', '70158', 'ONL 115', 1.000, 10000.000, 8100.000, 10000.000, 1900.000, '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(163, 'FMCR6841', '6075', 'ONL 115', 1.000, 11900.000, 9639.000, 11900.000, 2261.000, '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(164, 'FMCR6841', '7010', 'ONL 115', 1.000, 25000.000, 20250.000, 25000.000, 4750.000, '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(165, 'FMCR6841', '75163', 'ONL 115', 2.000, 138000.000, 276000.000, 276000.000, 0.000, '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(166, 'FMCR6841', '2415', 'ONL 115', 1.000, 56000.000, 45360.000, 56000.000, 10640.000, '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(167, 'FMCR6841', '2403', 'ONL 115', 1.000, 69900.000, 56619.000, 69900.000, 13281.000, '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(168, 'FMCR6841', '2416', 'ONL 115', 1.000, 39900.000, 32319.000, 39900.000, 7581.000, '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(169, 'FMCR6841', '1019', 'ONL 115', 1.000, 36500.000, 36500.000, 36500.000, 0.000, '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(170, 'FMCR6841', '70196', 'ONL 115', 1.000, 15000.000, 12150.000, 15000.000, 2850.000, '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(171, 'FMCR6841', '7230', 'ONL 115', 1.000, 1100000.000, 891000.000, 1100000.000, 209000.000, '2025-06-20 19:03:19', '2025-06-20 19:03:19'),
(172, 'FMCR6840', '4147', 'OJZ 692', 4.000, 1119000.000, 3625560.000, 4476000.000, 850440.000, '2025-06-20 19:31:03', '2025-06-20 19:31:03'),
(173, 'FMCR6846', '70158', 'ONI 917', 1.000, 20000.000, 16200.000, 20000.000, 3800.000, '2025-06-20 19:39:18', '2025-06-20 19:39:18'),
(174, 'FMCR6842', '15003', 'OKZ 126', 1.000, 28000.000, 22680.000, 28000.000, 5320.000, '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(175, 'FMCR6842', '1034', 'OKZ 126', 3.000, 61000.000, 183000.000, 183000.000, 0.000, '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(176, 'FMCR6842', '2109', 'OKZ 126', 1.000, 26800.000, 21708.000, 26800.000, 5092.000, '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(177, 'FMCR6842', '2522', 'OKZ 126', 1.000, 40900.000, 33129.000, 40900.000, 7771.000, '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(178, 'FMCR6842', '2369', 'OKZ 126', 1.000, 36900.000, 29889.000, 36900.000, 7011.000, '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(179, 'FMCR6842', '6064', 'OKZ 126', 1.000, 11500.000, 9315.000, 11500.000, 2185.000, '2025-06-20 19:44:44', '2025-06-20 19:44:44'),
(180, 'FMCR6849', '13018', 'ONL 115', 1.000, 119000.000, 96390.000, 119000.000, 22610.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(181, 'FMCR6849', '13005', 'ONL 115', 1.000, 166600.000, 134946.000, 166600.000, 31654.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(182, 'FMCR6849', '13014', 'ONL 115', 1.000, 166600.000, 134946.000, 166600.000, 31654.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(183, 'FMCR6849', '10006', 'OJZ 692', 1.000, 170900.000, 138429.000, 170900.000, 32471.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(184, 'FMCR6849', '13014', 'ONK 436', 1.000, 166600.000, 134946.000, 166600.000, 31654.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(185, 'FMCR6849', '12001', 'ONI 917', 1.000, 7000.000, 5670.000, 7000.000, 1330.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(186, 'FMCR6849', '70334', 'ONI 917', 1.000, 170000.000, 137700.000, 170000.000, 32300.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(187, 'FMCR6849', '70129', 'ONI 917', 1.000, 142800.000, 115668.000, 142800.000, 27132.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(188, 'FMCR6849', '14040', 'ONI 917', 1.000, 84500.000, 68445.000, 84500.000, 16055.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(189, 'FMCR6849', '13014', 'OKZ 122', 1.000, 119000.000, 96390.000, 119000.000, 22610.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(190, 'FMCR6849', '13008', 'OJZ 729', 1.000, 238000.000, 192780.000, 238000.000, 45220.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(191, 'FMCR6849', '13024', 'OJZ 729', 1.000, 238000.000, 192780.000, 238000.000, 45220.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(192, 'FMCR6849', '7194', 'OJZ 729', 1.000, 535000.000, 433350.000, 535000.000, 101650.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(193, 'FMCR6849', '7197', 'OJZ 729', 1.000, 535000.000, 433350.000, 535000.000, 101650.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(194, 'FMCR6849', '70059', 'OJZ 729', 1.000, 238000.000, 192780.000, 238000.000, 45220.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(195, 'FMCR6849', '14007', 'OJZ 733', 1.000, 38500.000, 31185.000, 38500.000, 7315.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(196, 'FMCR6849', '14007', 'ONL 288', 1.000, 38500.000, 31185.000, 38500.000, 7315.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(197, 'FMCR6849', '15011', 'ONL 288', 1.000, 76800.000, 62208.000, 76800.000, 14592.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28'),
(198, 'FMCR6849', '13023', 'ONL 288', 1.000, 166600.000, 134946.000, 166600.000, 31654.000, '2025-06-20 20:53:28', '2025-06-20 20:53:28');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `documentos`
--

CREATE TABLE `documentos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `tipo_documento` varchar(255) NOT NULL,
  `ruta_archivo` varchar(255) NOT NULL,
  `extension` varchar(255) NOT NULL,
  `tamano` int(11) DEFAULT NULL COMMENT 'Tamaño en KB',
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `documentos`
--

INSERT INTO `documentos` (`id`, `nombre`, `descripcion`, `tipo_documento`, `ruta_archivo`, `extension`, `tamano`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'FMCR6625', 'compra de repuestos', 'PDF', 'documentos/9M41VyR5SfGZI1fBNZLV.pdf', 'pdf', 2258, 5, '2025-05-21 02:13:51', '2025-05-21 02:13:51'),
(2, 'FMCR6156', 'LAVADO Y COMPRAS', 'PDF', 'documentos/RPNkwHhLkQvhF86Drfh2.pdf', 'pdf', 1327, 5, '2025-05-21 13:31:23', '2025-05-21 13:31:23');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `email_reminders`
--

CREATE TABLE `email_reminders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `evento_vehicular_id` int(10) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `reminder_type` enum('2_days_before','1_day_before','4_hours_before','day_of','1_day_after') NOT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` enum('sent','failed','pending') NOT NULL DEFAULT 'pending',
  `error_message` text DEFAULT NULL,
  `retry_count` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `email_reminders`
--

INSERT INTO `email_reminders` (`id`, `evento_vehicular_id`, `user_id`, `email`, `reminder_type`, `sent_at`, `status`, `error_message`, `retry_count`, `created_at`, `updated_at`) VALUES
(1, 1, 5, 'carjavalosistem@gmail.com', '2_days_before', '2025-06-27 19:39:22', 'sent', NULL, 0, '2025-06-27 19:39:22', '2025-06-27 19:39:22');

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
(12, 'FMCR6633', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 274700.000, NULL, '2025-05-19 23:47:08', '2025-05-19 23:47:08'),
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
(23, 'FMCR6638', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 1496500.000, NULL, '2025-05-22 19:47:51', '2025-05-22 19:47:51'),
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
(36, 'FMCR6849', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 3417400.000, 'facturas/factura_FMCR6849_1750452808.pdf', '2025-06-20 20:53:28', '2025-06-20 20:53:28');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `insumos`
--

CREATE TABLE `insumos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `codigo` varchar(255) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `tipo_insumo` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `marca` varchar(255) DEFAULT NULL,
  `costo_unitario` decimal(10,2) DEFAULT 0.00,
  `estado` enum('Activo','Inactivo') NOT NULL DEFAULT 'Activo',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `insumos`
--

INSERT INTO `insumos` (`id`, `codigo`, `nombre`, `tipo_insumo`, `descripcion`, `marca`, `costo_unitario`, `estado`, `created_at`, `updated_at`) VALUES
(66, '74437', 'TIJERAS CHEVROLET N300 SM', 'REPUESTO', 'TIJERAS N300 SM', 'CHEVROLET', 0.00, 'Activo', '2025-04-24 05:00:00', '2025-04-24 05:00:00'),
(67, '747435', 'JUEGO DE EMPAQUES SM', 'REPUESTO', 'JUEGO DE EMPAQUES', 'SM', 0.00, 'Activo', '2025-04-25 05:00:00', '2025-04-25 05:00:00'),
(68, '74425', 'SILICONA H.D', 'CONSUMO', 'SILICONA H.D', 'H.D', 0.00, 'Activo', '2025-04-26 05:00:00', '2025-04-26 05:00:00'),
(69, '74424', 'LLANTA MICHELIN 225/65 R16', 'REPUESTO', 'LLANTA 225/65 R16', 'MICHELIN', 0.00, 'Activo', '2025-04-27 05:00:00', '2025-04-27 05:00:00'),
(70, '74404', 'BATERIA VARTA 30HV31200', 'REPUESTO', 'BATERIA 30HV31200', 'VARTA', 0.00, 'Activo', '2025-04-28 05:00:00', '2025-04-28 05:00:00'),
(71, '74403', 'RIEL COMBUSTIBLE ', 'REPUESTO', 'RIEL COMBUSTIBLE ', 'NISSAN', 0.00, 'Activo', '2025-04-29 05:00:00', '2025-04-29 05:00:00'),
(72, '74402', 'BOMBILLO MUELA LED 12V', 'REPUESTO', 'BOMBILLO MUELA LED 12V', 'NARVA', 0.00, 'Activo', '2025-04-30 05:00:00', '2025-04-30 05:00:00'),
(73, '74401', 'AMORTIGUADOR ', 'REPUESTO', 'AMORTIGUADOR DELANTERO', 'FORD', 0.00, 'Activo', '2025-05-01 05:00:00', '2025-05-01 05:00:00'),
(74, '74400', 'AMORTIGUADOR TRASERO', 'REPUESTO', 'AMORTIGUADOR TRASERO', 'FORD', 0.00, 'Activo', '2025-05-02 05:00:00', '2025-05-02 05:00:00'),
(75, '75259', 'FILTRO AIRE FORD', 'CONSUMO', 'FILTRO AIRE FORD', 'FORD', 0.00, 'Activo', '2025-05-03 05:00:00', '2025-05-03 05:00:00'),
(76, '78699', 'REFRIGERANTE VERDE HAVOLINE', 'CONSUMO', 'REFRIGERANTE VERDE HAVOLINE', 'FORD', 0.00, 'Activo', '2025-05-04 05:00:00', '2025-05-04 05:00:00'),
(77, '78432', 'FILTRO DE ACEITE PARMO A329', 'CONSUMO', 'FILTRO DE ACEITE PARMO A329', ' PARMO A329', 0.00, 'Activo', '2025-05-05 05:00:00', '2025-05-05 05:00:00'),
(78, '75261', 'FILTRO ', 'CONSUMO', 'FILTRO COMBUSTIBLE', 'RENAULT', 0.00, 'Activo', '2025-05-06 05:00:00', '2025-05-06 05:00:00'),
(79, '73911', 'FILTRO AIRE RENAULT', 'CONSUMO', 'FILTRO AIRE ', 'RENAULT', 0.00, 'Activo', '2025-05-07 05:00:00', '2025-05-07 05:00:00'),
(80, '78533', 'LIQUIDO FRENOS DOT4 CUATRO', 'LUBRICANTE', 'LIQUIDO FRENOS DOT4 CUATRO', 'RENAULT', 0.00, 'Activo', '2025-05-08 05:00:00', '2025-05-08 05:00:00'),
(81, '76185', 'JUEGO DE PASTILLAS DELANTERAS TOYOTA', 'REPUESTO', 'JUEGO DE PASTILLAS DELANTERAS TOYOTA', 'TOYOTA', 0.00, 'Activo', '2025-05-09 05:00:00', '2025-05-09 05:00:00'),
(82, '64094', 'JUEGO DE PASTILLAS TRASERAS ', 'REPUESTO', 'JUEGO DE PASTILLAS TRASERAS ', 'RENAULT', 0.00, 'Activo', '2025-05-10 05:00:00', '2025-05-10 05:00:00'),
(83, '74399', 'FILTRO ACEITE  RENAULT', 'CONSUMO', 'FILTRO ACEITE  ', 'RENAULT', 0.00, 'Activo', '2025-05-11 05:00:00', '2025-05-11 05:00:00'),
(84, '70023', 'ACEITE HAVOLINE SAE 20W50 ', 'LUBRICANTE', 'HAVOLINE SAE 20W50 ', 'HAVOLINE', 0.00, 'Activo', '2025-05-12 05:00:00', '2025-05-12 05:00:00'),
(85, '76082', 'ACEITE URSA SUPER PLUS 15W40', 'LUBRICANTE', 'ACEITE URSA SUPER PLUS 15W40', 'URSA SUPER PLUS', 0.00, 'Activo', '2025-05-13 05:00:00', '2025-05-13 05:00:00'),
(86, '75163', 'ACEITE URSA SUPER PLUS SAE 15W40', 'LUBRICANTE', 'ACEITE URSA SUPER PLUS SAE 15W40', 'URSA SUPER PLUS', 0.00, 'Activo', '2025-05-14 05:00:00', '2025-05-14 05:00:00'),
(87, '78469', 'ACEITE HAVOLINE 20W50 1/4', 'LUBRICANTE', 'HAVOLINE SAE 20W50 ', 'HAVOLINE', 0.00, 'Activo', '2025-05-15 05:00:00', '2025-05-15 05:00:00'),
(88, '78361', 'FILTRO DE ACEITE PARMO 1402', 'CONSUMO', 'FILTRO DE ACEITE PARMO 1402', 'HYUNDAI ATOS', 0.00, 'Activo', '2025-05-16 05:00:00', '2025-05-16 05:00:00'),
(89, '78468', 'FILTRO DE ACEITE CHEVROLET', 'CONSUMO', 'FILTRO DE ACEITE CHEVROLET', 'CHEVROLET', 0.00, 'Activo', '2025-05-17 05:00:00', '2025-05-17 05:00:00'),
(90, '78471', 'FILTRO DE COMBUSTIBLE PARMO 90T', 'CONSUMO', 'FILTRO DE COMBUSTIBLE PARMO 90T', 'CHEVROLET', 0.00, 'Activo', '2025-05-18 05:00:00', '2025-05-18 05:00:00'),
(91, '76035', 'FILTRO DE ACEITE CHEVROLET', 'CONSUMO', 'FILTRO DE ACEITE CHEVROLET', 'CHEVROLET', 0.00, 'Activo', '2025-05-19 05:00:00', '2025-05-19 05:00:00'),
(92, '78701', 'FILTRO DE COMBUSTIBLE PARMO A24304D', 'CONSUMO', 'FILTRO DE COMBUSTIBLE PARMO A24304D', 'IVECO', 0.00, 'Activo', '2025-05-20 05:00:00', '2025-05-20 05:00:00'),
(93, '78528', 'FILTRO DE AIRE AP NPR', 'CONSUMO', 'FILTRO DE AIRE AP NPR', 'IVECO', 0.00, 'Activo', '2025-05-21 05:00:00', '2025-05-21 05:00:00'),
(94, '78495', 'FILTRO DE COMBUSTIBLE P346', 'CONSUMO', 'FILTRO DE COMBUSTIBLE P346', 'CHEVROLET', 0.00, 'Activo', '2025-05-22 05:00:00', '2025-05-22 05:00:00'),
(95, '78494', 'FILTRO DE ACEITE PARMO 7041', 'CONSUMO', 'FILTRO DE ACEITE PARMO 7041', 'CHEVROLET', 0.00, 'Activo', '2025-05-23 05:00:00', '2025-05-23 05:00:00'),
(96, '78501', 'FILTRO DE ACEITE PARMO A2863', 'CONSUMO', 'FILTRO DE ACEITE PARMO A2863', 'CHEVROLET', 0.00, 'Activo', '2025-05-24 05:00:00', '2025-05-24 05:00:00'),
(97, '78690', 'FILTRO DE AIRE AP28775 NPR', 'CONSUMO', 'FILTRO DE AIRE AP28775 NPR', 'CHEVROLET', 0.00, 'Activo', '2025-05-25 05:00:00', '2025-05-25 05:00:00'),
(98, '78504', 'FILTRO DE COMBUSTIBLE PLANTA PARMO A4053', 'CONSUMO', 'FILTRO DE COMBUSTIBLE PLANTA PARMO A4053', 'CHEVROLET', 0.00, 'Activo', '2025-05-26 05:00:00', '2025-05-26 05:00:00'),
(99, '78505', 'FILTRO DE AIRE PLANTA DODGE', 'CONSUMO', 'FILTRO DE AIRE PLANTA DODGE', 'CHEVROLET', 0.00, 'Activo', '2025-05-27 05:00:00', '2025-05-27 05:00:00'),
(100, '78489', 'FILTRO DE ACEITE PARMO A223', 'CONSUMO', 'FILTRO DE ACEITE PARMO A223', 'TOYOTA', 0.00, 'Activo', '2025-05-28 05:00:00', '2025-05-28 05:00:00'),
(101, '78473', 'FILTRO DE ACEITE TOYOTA ', 'CONSUMO', 'FILTRO DE ACEITE TOYOTA ', 'TOYOTA', 0.00, 'Activo', '2025-05-29 05:00:00', '2025-05-29 05:00:00'),
(102, '78474', 'FILTRO DE COMBUSTIBLE TOYOTA 2330', 'CONSUMO', 'FILTRO DE COMBUSTIBLE TOYOTA 2330', 'TOYOTA', 0.00, 'Activo', '2025-05-30 05:00:00', '2025-05-30 05:00:00'),
(103, '78507', 'FILTRO DE ACITE AP1305 FORD', 'CONSUMO', 'FILTRO DE ACITE AP1305 FORD', 'FORD SCAPE', 0.00, 'Activo', '2025-05-31 05:00:00', '2025-05-31 05:00:00'),
(104, '78506', 'FILTRO DE ACEITE PARMO A329', 'CONSUMO', 'FILTRO DE ACEITE PARMO A329', 'FORD SCAPE', 0.00, 'Activo', '2025-06-01 05:00:00', '2025-06-01 05:00:00'),
(105, '78708', 'KIT DE FILTROS', 'CONSUMO', 'KIT DE FILTROS', 'IVECO DAILY', 0.00, 'Activo', '2025-06-02 05:00:00', '2025-06-02 05:00:00'),
(106, '78714', 'MANGUERA FILTRO', 'REPUESTO', 'MANGUERA FILTRO', 'IVECO DAILY', 0.00, 'Activo', '2025-06-03 05:00:00', '2025-06-03 05:00:00'),
(107, '78477', 'FILTRO SECADOR AA', 'CONSUMO', 'FILTRO SECADOR AA', 'TOYOTA', 0.00, 'Activo', '2025-06-04 05:00:00', '2025-06-04 05:00:00'),
(108, '78470', 'FILTRO DE ACEITE NISSAN', 'CONSUMO', 'FILTRO DE ACEITE NISSAN', 'RENAULT', 0.00, 'Activo', '2025-06-05 05:00:00', '2025-06-05 05:00:00'),
(109, '78475', 'FILTRO DE AIRE FA', 'CONSUMO', 'FILTRO DE AIRE FA', 'RENAULT', 0.00, 'Activo', '2025-06-06 05:00:00', '2025-06-06 05:00:00'),
(110, '76256', 'FILTRO AA RENAULT', 'CONSUMO', 'FILTRO AA RENAULT', 'RENAULT MASTER', 0.00, 'Activo', '2025-06-07 05:00:00', '2025-06-07 05:00:00'),
(111, '78478', 'FILTRO DE COMBUSTIBLE UNIVERSAL', 'CONSUMO', 'FILTRO DE COMBUSTIBLE UNIVERSAL', 'IVECO DAILY', 0.00, 'Activo', '2025-06-08 05:00:00', '2025-06-08 05:00:00'),
(112, '78480', 'FILTRO DE ACEITE PARMO 14616', 'CONSUMO', 'FILTRO DE ACEITE PARMO 14616', 'TOYOTA HYLUX', 0.00, 'Activo', '2025-06-09 05:00:00', '2025-06-09 05:00:00'),
(113, '75257', 'FILTRO AIRE TOYOTA PRADO', 'CONSUMO', 'FILTRO AIRE TOYOTA PRADO', 'TOYOTA HYLUX', 0.00, 'Activo', '2025-06-10 05:00:00', '2025-06-10 05:00:00'),
(114, '75802', 'FILTRO DE AIRE MAZDA', 'CONSUMO', 'FILTRO DE AIRE MAZDA', 'CHEVROLET N300', 0.00, 'Activo', '2025-06-11 05:00:00', '2025-06-11 05:00:00'),
(115, '76196', 'FILTRO DE ACEITE PARMO A20', 'CONSUMO', 'FILTRO DE ACEITE PARMO A20', 'NISSAN URBAN', 0.00, 'Activo', '2025-06-12 05:00:00', '2025-06-12 05:00:00'),
(116, '76199', 'FILTRO COMBUSTIBLE A5368 NISSAN URVAN', 'CONSUMO', 'FILTRO COMBUSTIBLE A5368', 'NISSAN URVAN', 0.00, 'Activo', '2025-06-13 05:00:00', '2025-06-20 14:34:09'),
(117, '75255', 'FILTRO DE COMBUSTLE TOYOTA', 'CONSUMO', 'FILTRO DE COMBUSTLE TOYOTA', 'TOYOTA FORTUNER', 0.00, 'Activo', '2025-06-14 05:00:00', '2025-06-14 05:00:00'),
(118, '752591', 'FILTRO DE AIRE ACONDICIONO', 'CONSUMO', 'FILTRO DE AIRE ACONDICIONO', 'TOYOTA FORTUNER', 0.00, 'Activo', '2025-06-15 05:00:00', '2025-06-15 05:00:00'),
(119, '76201', 'MT1 FILTRO ACEITE ORIGINAL TOYOTA', 'CONSUMO', 'MT1 FILTRO ACEITE ORIGINAL TOYOTA', 'TOYOTA FORTUNER', 0.00, 'Activo', '2025-06-16 05:00:00', '2025-06-16 05:00:00'),
(120, '75321', 'FILTRO DE AIRE HYUNDAI', 'CONSUMO', 'FILTRO DE AIRE HYUNDAI', 'HYUNDAI ATOS', 0.00, 'Activo', '2025-06-17 05:00:00', '2025-06-17 05:00:00'),
(121, '76197', 'FILTRO DE AIRE 28113 22301 HYUNDAI', 'CONSUMO', 'FILTRO DE AIRE 28113 22301 HYUNDAI', 'HYUNDAI ATOS', 0.00, 'Activo', '2025-06-18 05:00:00', '2025-06-18 05:00:00'),
(122, '75256', 'FILTRO DE AIRE TOYOTA', 'CONSUMO', 'FILTRO DE AIRE TOYOTA', 'TOYOTA FORTUNER', 0.00, 'Activo', '2025-06-19 05:00:00', '2025-06-19 05:00:00'),
(123, '13054', 'MECANICA CAMBIO EMBRAGUE DISCOS DE CLUTCH', 'MANO DE OBRA', 'MECANICA CAMBIO EMBRAGUE CENTRO DIAG LA 25', 'CENTRO DIAG LA 25', 0.00, 'Activo', '2025-05-19 16:44:09', '2025-05-19 17:07:38'),
(124, '70319', 'KIT EMBRAGUE ORIGINAL O DISCOS DE CLUTCH Y EMPAQUES', 'REPUESTO', 'KIT EMBRAGUE ORIGINAL O DISCOS DE CLUTCH Y EMPAQUES', 'VALEO', 0.00, 'Activo', '2025-05-19 17:07:01', '2025-05-19 17:07:01'),
(125, '7415', 'CORRECCION FALLA ELECTRICA CAMBIO DE BOMBILLOS FAROLAS STOP DIRECCIONALES', 'MANO DE OBRA', 'CORRECCION FALLA ELECTRICA CAMBIO DE BOMBILLOS FAROLAS STOP DIRECCIONALES', 'CENTRO DIAG LA 25', 0.00, 'Activo', '2025-05-19 17:10:41', '2025-05-19 17:10:41'),
(126, '70239', 'TROMPO REVERSA NHR', 'REPUESTO', 'TROMPO REVERSA NHR', 'NHR', 0.00, 'Activo', '2025-05-19 17:12:46', '2025-05-19 17:12:46'),
(127, '7181', 'FUSIBLE AUTO 15AMP SYSCOM', 'REPUESTO', 'FUSIBLE AUTO 15AMP SYSCOM', 'SYSCOM', 0.00, 'Activo', '2025-05-19 17:16:08', '2025-05-19 17:16:08'),
(128, '1015', 'ACEITE HAVOLINE GEAR OIL 60W90 1/4', 'LUBRICANTE', 'ACEITE HAVOLINE GEAR OIL 60W90 1/4', 'HAVOLINE GEAR', 0.00, 'Activo', '2025-05-19 17:16:57', '2025-05-19 17:16:57'),
(129, '1092', 'GRASA MARFAK HEAVY DUTY 2 LIBRA', 'LUBRICANTE', 'GRASA MARFAK HEAVY DUTY 2 LIBRA', 'DUTY', 0.00, 'Activo', '2025-05-19 17:17:53', '2025-05-19 17:17:53'),
(130, '70110', 'MECANICA CAMBIO CRUCETA DE TRANSMISION O EJES', 'MANO DE OBRA', 'MECANICA CAMBIO CRUCETA DE TRANSMISION O EJES  DIAG  LA 25', 'CENTRO DIAG  LA 25', 0.00, 'Activo', '2025-05-19 17:20:26', '2025-05-19 17:20:26'),
(131, '70212', 'CRUCETA CARDAN', 'REPUESTO', 'CRUCETA CARDAN SPICER', 'SPICER', 0.00, 'Activo', '2025-05-19 17:26:00', '2025-05-19 17:26:00'),
(132, '1022', 'ACEITE HAVOLINE MERCON DEXRON III 1/4', 'LUBRICANTE', 'ACEITE HAVOLINE MERCON DEXRON III 1/4', 'HAVOLINE MERCON', 0.00, 'Activo', '2025-05-19 17:27:25', '2025-05-19 17:27:25'),
(133, '14019', 'LAVADO RASQUETEADO CAMIONETA', 'MANO DE OBRA', 'RASQUETEADO CAMIONETA CENTRO DE DIAG LA 25', 'CENTRO DE DIAG LA 25', 0.00, 'Activo', '2025-05-19 17:35:08', '2025-05-19 17:35:08'),
(134, '14010', 'LAVADO MOTOR', 'MANO DE OBRA', 'LAVADO MOTOR  CENTRO DIAG LA 25', 'CENTRO DIAG LA 25', 0.00, 'Activo', '2025-05-19 17:37:06', '2025-05-19 17:37:06'),
(135, '14049', 'LAVADO MICRO BUS CON SHAMPOO', 'MANO DE OBRA', 'LAVADO MICRO BUS CON SHAMPOO CENTRO DIAG LA 25', 'CENTRO DIAG LA 25', 0.00, 'Activo', '2025-05-19 17:38:45', '2025-05-19 23:32:52'),
(136, '1020', 'ACEITE URSA SUPER PLUS SAE 15W40 GALON', 'LUBRICANTE', 'ACEITE URSA SUPER PLUS SAE 15W40 GALON', 'URSA', 0.00, 'Activo', '2025-05-19 19:02:40', '2025-05-19 19:02:40'),
(137, '1048', 'ACEITE CHEVRON DELO 15W 40 GALON', 'LUBRICANTE', 'ACEITE CHEVRON DELO 15W 40 GALON', 'CHEVRON', 0.00, 'Activo', '2025-05-19 19:05:21', '2025-05-19 19:05:21'),
(138, '15018', 'DESPICHADA, CAMBIO Y/O ROTACION LLANTAS', 'MANO DE OBRA', 'DESPICHADA, CAMBIO Y/O ROTACION LLANTAS', 'CENTRO DIAG LA 25', 0.00, 'Activo', '2025-05-19 19:06:56', '2025-05-19 19:06:56'),
(139, '14020', 'LAVADO CORTESIA', 'MANO DE OBRA', 'LAVADO SENCILLO VEHICULO', 'CENTRO DIAG LA 25', 0.00, 'Activo', '2025-05-19 19:08:29', '2025-05-22 19:16:20'),
(140, '10006', 'ALINEACION  Y  BALANCEOS LLANTAS', 'MANO DE OBRA', 'ALINEACION  Y  BALANCEOS LLANTAS CENTRO DIAG LA 25', 'CENTRO DIAG LA 25', 0.00, 'Activo', '2025-05-19 19:09:52', '2025-05-19 19:09:52'),
(141, '13023', 'MECANICA CAMBIO PASTILLAS Y/O MANTENIMIENTO FRENOS', 'MANO DE OBRA', 'MECANICA CAMBIO PASTILLAS Y/O MANTENIMIENTO FRENOS CENTRO DIAG LA 25', 'CENTRO DIAG LA 25', 0.00, 'Activo', '2025-05-19 19:11:53', '2025-05-19 19:11:53'),
(142, '70024', 'JUEGO PASTILLAS VEHICULO', 'REPUESTO', 'JUEGO PASTILLAS VEHICULO BOSCH', 'BOSCH', 0.00, 'Activo', '2025-05-19 19:15:48', '2025-06-20 17:33:26'),
(143, '7009', 'BOMBILLO H7 12V 100W', 'REPUESTO', 'BOMBILLO H7 12V 100W NARVA', 'NARVA', 0.00, 'Activo', '2025-05-19 19:17:35', '2025-05-19 19:17:35'),
(144, '7053', 'ABRAZADERA PLASTICA', 'CONSUMO', 'ABRAZADERA PLASTICA WURTH', 'WURTH', 0.00, 'Activo', '2025-05-19 19:18:58', '2025-05-19 19:18:58'),
(145, '12001', 'LIMPIEZA Y/O MANTENIMIENTO  PIEZAS', 'MANO DE OBRA', 'LIMPIEZA Y/O MANTENIMIENTO  PIEZAS CENTRO DIAG LA 25', 'CENTRO DIAG LA 25', 0.00, 'Activo', '2025-05-19 19:22:00', '2025-05-19 19:22:00'),
(146, '4118', 'LLANTA MICHELIN 195/80 R15AGILIS', 'REPUESTO', 'LLANTA MICHELIN 195/80 R15AGILIS', 'MICHELIN', 0.00, 'Activo', '2025-05-19 19:23:46', '2025-05-19 19:23:46'),
(147, '6138', 'VALVULA SEMILUJO', 'REPUESTO', 'VALVULA SEMILUJO VALVE KINGDOM', 'VALVE KINGDOM', 0.00, 'Activo', '2025-05-19 19:25:26', '2025-05-19 19:25:26'),
(148, '7150', 'JUEGO DE PLUMILLAS', 'REPUESTO', 'JUEGO DE PLUMILLAS AEROFIT', 'AEROFIT', 0.00, 'Activo', '2025-05-19 19:26:47', '2025-05-19 19:26:47'),
(149, '7215', 'REPARACION Y/O MANTENIMIENTO AIRE ACONDICIONADO', 'MANO DE OBRA', 'REPARACION Y/O MANTENIMIENTO AIRE ACONDICIONADO CENTRO DIAG LA 25', 'CENTRO DIAG LA 25', 0.00, 'Activo', '2025-05-19 19:28:30', '2025-05-19 19:28:30'),
(150, '1107', 'HIDROBLUE 1 GRANEL X LITRO TEXACO LA 25', 'LUBRICANTE', 'HIDROBLUE 1 GRANEL X LITRO TEXACO LA 25', 'TEXACO LA 25', 0.00, 'Activo', '2025-05-19 21:52:46', '2025-05-23 16:55:10'),
(151, '7130', 'POLARIZADO NANOCERAMICO', 'REPUESTO', 'POLARIZADO NANOCERAMICO 3M', '3M', 0.00, 'Activo', '2025-05-19 21:53:39', '2025-05-19 21:53:39'),
(152, '14007', 'LAVADO CAMIONETA O CAMPERO CON SHAMPOO', 'MANO DE OBRA', 'LAVADO CAMIONETA O CAMPERO CON SHAMPOO ESTACION DERVICO LA 25', 'ESTACION DERVICO LA 25', 0.00, 'Activo', '2025-05-19 23:34:09', '2025-05-19 23:34:09'),
(153, '1034', 'ACEITE HAVOLINE SYN 5W30 1/4', 'LUBRICANTE', 'ACEITE HAVOLINE SYN 15W30 1/4', 'HAVOLINE SYN', 0.00, 'Activo', '2025-05-19 23:40:11', '2025-05-22 21:13:10'),
(154, '2109', 'FILTRO DE ACEITE PARMO OLP-005', 'CONSUMO', 'FILTRO DE ACEITE PARMO OLP-005', 'PARMO', 0.00, 'Activo', '2025-05-19 23:42:30', '2025-06-20 14:31:17'),
(155, '15003', 'PARCHE EN FRIO AUTOMOVIL', 'REPUESTO', 'PARCHE EN FRIO AUTOMOVIL  ESTACION LA 25', 'ESTACION LA 25', 0.00, 'Activo', '2025-05-19 23:43:36', '2025-05-21 17:13:01'),
(156, '70175', 'BOMBILLO ALOGENO H4 12V', 'REPUESTO', 'BOMBILLO ALOGENO H4 12V NARVA', 'NARVA', 0.00, 'Activo', '2025-05-19 23:44:23', '2025-05-19 23:44:23'),
(157, '13055', 'MECANICA CAMBIO REPARACION BRAZOS,DEPOSITO LIMPIPARA,BAJAR Y MONTAR REPARAR RADIADOR', 'MANO DE OBRA', 'MECANICA CAMBIO REPARACION BRAZOS,DEPOSITO LIMPIPARA,BAJAR Y MONTAR REPARAR RADIADOR', 'ESTACION LA 25', 0.00, 'Activo', '2025-05-20 02:18:27', '2025-05-20 02:18:27'),
(158, '72214', 'CORREGIR REPARAR CAMBER DELANTERO', 'MANO DE OBRA', 'CORREGIR REPARAR CAMBER DELANTERO ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-20 02:19:34', '2025-05-20 02:19:34'),
(159, '3397', 'LLANTA CHAOYANG 165/70 R13', 'REPUESTO', 'LLANTA CHAOYANG 165/70 R13', 'CHAOYANG', 0.00, 'Activo', '2025-05-20 02:22:19', '2025-05-20 02:22:19'),
(160, '6076', 'VALVULAS SELLOMATIC', 'REPUESTO', 'VALVULAS SELLOMATIC RPC', 'RPC', 0.00, 'Activo', '2025-05-20 02:23:57', '2025-05-20 02:23:57'),
(161, '70082', 'BRAZO AXIAL RIDEX', 'REPUESTO', 'BRAZO AXIAL RIDEX', 'RIDEX', 0.00, 'Activo', '2025-05-20 02:25:44', '2025-05-20 02:25:44'),
(162, '70140', 'SONDEO Y/O REPARACION Y CAMBIO TANQUE RADIADOR', 'MANO DE OBRA', 'SONDEO Y/O REPARACION Y CAMBIO TANQUE RADIADOR ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-20 02:27:22', '2025-05-20 02:27:22'),
(163, '6202', 'REFRIGERANTE VERDE HAVOLINE GALON', 'CONSUMO', 'REFRIGERANTE VERDE HAVOLINE\r\nGALON', 'HAVOLINE', 0.00, 'Activo', '2025-05-20 02:28:06', '2025-05-20 02:28:06'),
(164, '7118', 'DEPOSITO PLUMILLAS  ATOS', 'REPUESTO', 'DEPOSITO PLUMILLAS  ATOS HYUNDAI GENUINE PARTS', 'HYUNDAI GENUINE PARTS', 0.00, 'Activo', '2025-05-20 02:34:25', '2025-05-20 02:34:25'),
(165, '6064', 'LIMPIAPARABRISAS', 'CONSUMO', 'LIMPIAPARABRISAS HYUNDAI GENUINE PARTS', 'HYUNDAI GENUINE PARTS', 0.00, 'Activo', '2025-05-20 02:35:07', '2025-05-20 02:35:07'),
(166, '7102', 'REPARACION ARREGLO EXOSTO', 'MANO DE OBRA', 'ARREGLO EXOSTO ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-20 03:11:35', '2025-05-20 03:11:35'),
(167, '7318', 'SERVICIO SELLADO  E IMPERMEABILIZACION', 'MANO DE OBRA', 'SERVICIO SELLADO  E IMPERMEABILIZACION ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-20 03:13:31', '2025-05-20 03:13:31'),
(168, '2266', 'FILTRO COMBUSTIBLE TOYOTA ORIGINAL', 'CONSUMO', 'FILTRO COMBUSTIBLE TOYOTA ORIGINAL PANZER', 'PANZER', 0.00, 'Activo', '2025-05-20 17:11:24', '2025-05-20 17:11:24'),
(169, '2165', 'FILTRO ACEITE NISSAN-RENAULT OLP 052', 'CONSUMO', 'FILTRO ACEITE NISSAN-RENAULT OLP 052', 'OLP 052', 0.00, 'Activo', '2025-05-20 17:13:13', '2025-05-20 17:13:13'),
(170, '2047', 'FILTRO AIRE MAZDA ALLEGRO AIP-520', 'CONSUMO', 'FILTRO AIRE MAZDA ALLEGRO AIP-520 PREMIUM', 'PREMIUM', 0.00, 'Activo', '2025-05-20 17:15:36', '2025-05-20 17:15:36'),
(171, '2662', 'FILTRO AIRE AIP558 TOYOTA', 'CONSUMO', 'FILTRO AIRE AIP558 TOYOTA PRIMIUM FILTER', 'PRIMIUM FILTER', 0.00, 'Activo', '2025-05-20 17:20:14', '2025-05-20 17:20:14'),
(172, '2243', 'FILTRO AIRE A TOYOTA', 'CONSUMO', 'FILTRO AIRE A TOYOTA FILTER PREMIUM', 'FILTER PREMIUM', 0.00, 'Activo', '2025-05-20 17:25:35', '2025-05-20 17:25:35'),
(173, '7319', 'EMPAQUETADURA SINFIN Y CUERPO CAJA', 'REPUESTO', 'EMPAQUETADURA SINFIN Y CUERPO CAJA PSK', 'PSK', 0.00, 'Activo', '2025-05-20 17:27:19', '2025-05-20 17:27:19'),
(174, '6065', 'LUBRICANTE SM', 'LUBRICANTE', 'LUBRICANTE SM VALVOLINE', 'VALVOLINE', 0.00, 'Activo', '2025-05-20 17:30:09', '2025-05-20 17:30:09'),
(175, '6091', 'SILICONA ULTRA GREY', 'CONSUMO', 'SILICONA ULTRA GREY', 'ULTRA GREY', 0.00, 'Activo', '2025-05-20 17:42:41', '2025-05-20 17:42:41'),
(176, '1099', 'DESEGRASANTE MOTOR', 'LUBRICANTE', 'DESEGRASANTE MOTOR ATAS DIMER', 'ATAS DIMER', 0.00, 'Activo', '2025-05-20 17:43:50', '2025-05-23 16:59:39'),
(177, '9054', 'BATERIA BYG N40', 'REPUESTO', 'BATERIA BYG N40 HANKOOK', 'HANKOOK', 0.00, 'Activo', '2025-05-20 17:45:33', '2025-05-20 17:45:33'),
(178, '70121', 'EMPAQUETADURA BOMBA DE DIRECCION HIDRAULICA', 'REPUESTO', 'EMPAQUETADURA BOMBA DE\r\nDIRECCION HIDRAULICA HITACHI', 'HITACHI', 0.00, 'Activo', '2025-05-20 17:46:47', '2025-05-20 17:46:47'),
(179, '1014', 'ACEITE HAVOLINE SAE 20W 50 GALON', 'LUBRICANTE', 'ACEITE HAVOLINE SAE 20W 50 GALON', 'HAVOLINE', 0.00, 'Activo', '2025-05-20 20:40:36', '2025-05-20 20:40:36'),
(180, '1019', 'ACEITE URSA SUPER PLUS SAE 15W40 1/4', 'LUBRICANTE', 'ACEITE URSA SUPER PLUS SAE 15W40 1/4', 'SUPER PLUS SAE', 0.00, 'Activo', '2025-05-20 20:43:01', '2025-05-20 20:43:01'),
(181, '1007', 'ACEITE HAVOLINE PREMIUM SAE 10W30 1/4', 'LUBRICANTE', 'ACEITE HAVOLINE PREMIUM SAE 10W30 1/4', 'PREMIUM SAE', 0.00, 'Activo', '2025-05-20 20:44:12', '2025-05-20 20:44:12'),
(182, '1093', 'GRASA MARFAK MULTIPURPOSE 2R', 'LUBRICANTE', 'GRASA MARFAK MULTIPURPOSE 2R', 'MARFAK', 0.00, 'Activo', '2025-05-20 20:45:10', '2025-05-20 20:45:10'),
(183, '1049', 'ACEITE DELO 15W40 1/4', 'LUBRICANTE', 'ACEITE DELO 15W40 1/4', 'DELO', 0.00, 'Activo', '2025-05-20 20:46:08', '2025-05-20 20:46:08'),
(184, '12002', 'ACPM PURGAR FILTRO', 'CONSUMO', 'ACPM PURGAR FILTRO  MOVIL', 'MOVIL', 0.00, 'Activo', '2025-05-20 20:47:18', '2025-05-23 16:59:14'),
(185, '14006', 'LAVADO CAMION PEQUEYO CON SHAMPOO', 'MANO DE OBRA', 'LAVADO CAMION PEQUEYO CON SHAMPOO ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-21 17:10:48', '2025-05-21 17:10:48'),
(186, '7352', 'ASEGURAR EMBLEMAS, ESPEJOS Y/O ACCESORIOS', 'MANO DE OBRA', 'ASEGURAR EMBLEMAS, ESPEJOS Y/O ACCESORIOS ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-21 17:14:35', '2025-05-21 17:14:35'),
(187, '13058', 'MECANICA BAJAR,  MONTAR  Y/O REPARAR  CAJA', 'MANO DE OBRA', 'MECANICA BAJAR,  MONTAR  Y/O REPARAR  CAJA ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-21 17:16:35', '2025-05-21 17:16:35'),
(188, '701101', 'MANO DE OBRA', 'MANO DE OBRA', 'MANO DE OBRA ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-21 17:20:05', '2025-05-21 17:20:05'),
(189, '7317', 'BAJAR, MONTAR Y/O REPARAR BOMBA', 'MANO DE OBRA', 'BAJAR, MONTAR Y/O REPARAR BOMBA ESTACION DE SERVICIO  LA 25', 'ESTACION DE SERVICIO  LA 25', 0.00, 'Activo', '2025-05-21 17:24:55', '2025-05-21 17:24:55'),
(190, '7111', 'RECARGA EXTINTOR SM', 'CONSUMO', 'RECARGA EXTINTOR SM ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-21 17:28:14', '2025-05-21 17:28:14'),
(191, '1004', 'ACEITE HAVOLINE CLASSIC SAE 40 1/4', 'LUBRICANTE', 'ACEITE HAVOLINE CLASSIC SAE 40 1/4', 'HAVOLINE', 0.00, 'Activo', '2025-05-22 18:35:02', '2025-05-22 18:38:16'),
(192, '9015', 'BATERIA VARTA REF 4DV31400', 'REPUESTO', 'BATERIA VARTA REF 4DV31400', 'VARTA', 0.00, 'Activo', '2025-05-22 18:37:11', '2025-05-22 18:37:11'),
(193, '13028', 'MECANICA BAJAR Y MONTAR ALTERNADOR', 'MANO DE OBRA', 'MECANICA BAJAR Y MONTAR ALTERNADOR ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-22 18:51:49', '2025-05-22 18:51:49'),
(194, '7425', 'SOPORTE MOTOR SM', 'REPUESTO', 'SOPORTE MOTOR SM LEMFORDER', 'LEMFORDER', 0.00, 'Activo', '2025-05-22 18:55:40', '2025-05-22 18:55:40'),
(195, '70040', 'POLEA UNIDIRECCIONAL RENAULT SM', 'REPUESTO', 'POLEA UNIDIRECCIONAL RENAULT SM KRUGELAGER', 'KRUGELAGER', 0.00, 'Activo', '2025-05-22 19:00:42', '2025-05-22 19:00:42'),
(196, '7605', 'RECTIFICAR COLECTORAL ALT', 'MANO DE OBRA', 'RECTIFICAR COLECTORAL ALT ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-22 19:08:49', '2025-05-22 19:08:49'),
(197, '70244', 'JGO RODAMIETOS', 'REPUESTO', 'JGO RODAMIETOS TIMKEN', 'TIMKEN', 0.00, 'Activo', '2025-05-22 19:12:01', '2025-05-22 19:12:01'),
(198, '70078', 'JGO ESCOBILLAS SM', 'REPUESTO', 'JGO ESCOBILLAS SM VALEO', 'VALEO', 0.00, 'Activo', '2025-05-22 19:15:18', '2025-05-22 19:15:18'),
(199, '2415', 'FILTRO ACEITE RENAULT KOLEOS OLP-093', 'CONSUMO', 'FILTRO ACEITE RENAULT KOLEOS OLP-093 V', 'MASTER IV', 0.00, 'Activo', '2025-05-22 19:20:53', '2025-06-20 14:31:48'),
(200, '2403', 'FILTRO AIRE RENAULT', 'CONSUMO', 'FILTRO AIRE RENAULT BOSCH', 'BOSCH', 0.00, 'Activo', '2025-05-22 19:27:28', '2025-06-20 14:31:34'),
(201, '2416', 'FILTRO COMBUSTIBLE RENAULT', 'CONSUMO', 'FILTRO COMBUSTIBLE RENAULT BOSCH', 'BOSCH', 0.00, 'Activo', '2025-05-22 19:28:24', '2025-06-20 14:32:06'),
(202, '70158', 'FUSIBLE 10AMP', 'REPUESTO', 'FUSIBLE 10AMP MOREDAY', 'MOREDAY', 0.00, 'Activo', '2025-05-22 19:30:58', '2025-05-22 19:30:58'),
(203, '7236', 'MANTENIMIENTO/REPARACION DE AIRE ACONDICIONADO', 'MANO DE OBRA', 'MANTENIMIENTO/REPARACION DE AIRE ACONDICIONADO', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-23 12:18:28', '2025-05-23 12:18:28'),
(204, '7040', 'REPARACION ACLARA OLLA', 'MANO DE OBRA', 'REPARACION ACLARA OLLA ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-23 12:19:36', '2025-05-23 12:19:36'),
(205, '70086', 'REPARACION BRAZO PLUMILLA', 'MANO DE OBRA', 'REPARACION BRAZO PLUMILLA ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-23 12:40:48', '2025-05-23 12:40:48'),
(206, '2522', 'FILTRO DE AIRE SUZUKI SWIT', 'CONSUMO', 'FILTRO DE AIRE SUZUKI SWIT  ACDELCO', 'ACDELCO', 0.00, 'Activo', '2025-06-20 14:30:16', '2025-06-20 14:32:22'),
(207, '2428', 'FILTRO COMBUSTIBLE NISSAN', 'CONSUMO', 'FILTRO COMBUSTIBLE NISSAN LUBERFINER', 'LUBERFINER', 0.00, 'Activo', '2025-06-20 14:38:14', '2025-06-20 14:38:14'),
(208, '70048', 'CABLE #2', 'REPUESTO', 'CABLE #2 THHN/THWN-2 600V CT ROHS', 'THHN/THWN-2 600V CT ROHS', 0.00, 'Activo', '2025-06-20 14:44:01', '2025-06-20 14:44:01'),
(209, '6025', 'TERMINALES 100 AMP  M8 M12 M23 Connectors', 'REPUESTO', 'TERMINALES 100 AMP Finecables Circular Connectors - M8 M12 M23 Connectors', 'M8 M12 M23 Connectors', 0.00, 'Activo', '2025-06-20 15:08:45', '2025-06-20 15:08:45'),
(210, '70015', 'CUCHILLA BATERIA', 'REPUESTO', 'CUCHILLA BATERIA SCHUMACHER', 'SCHUMACHER', 0.00, 'Activo', '2025-06-20 15:10:49', '2025-06-20 15:10:49'),
(211, '2672', 'FILTRO DE AIRE NISSAN URVAN DIESEL', 'CONSUMO', 'FILTRO DE AIRE NISSAN URVAN DIESEL BOSCH', 'BOSCH', 0.00, 'Activo', '2025-06-20 16:32:28', '2025-06-20 16:32:28'),
(212, '2369', 'FILTRO AA SUZUKI', 'CONSUMO', 'FILTRO AA SUZUKI BOSCH', 'BOSCH', 0.00, 'Activo', '2025-06-20 17:00:12', '2025-06-20 17:00:12'),
(213, '7261', 'PORTA FUSIBLE SM', 'REPUESTO', 'PORTA FUSIBLE SM', 'SM', 0.00, 'Activo', '2025-06-20 18:32:11', '2025-06-20 18:32:11'),
(214, '6075', 'BOMBILLO 12V', 'REPUESTO', 'BOMBILLO 12V NARVA', 'NARVA', 0.00, 'Activo', '2025-06-20 18:41:41', '2025-06-20 18:41:41'),
(215, '7010', 'BOMBILLO NARVA 12V55W', 'REPUESTO', 'BOMBILLO NARVA 12V55W NARVA', 'NARVA', 0.00, 'Activo', '2025-06-20 18:44:58', '2025-06-20 18:44:58'),
(216, '70196', 'TORNILLO SM', 'REPUESTO', 'TORNILLO SM', 'SM', 0.00, 'Activo', '2025-06-20 18:47:47', '2025-06-20 18:47:47'),
(217, '7230', 'BOMBA CLUTCH PRINCIPAL', 'REPUESTO', 'BOMBA CLUTCH PRINCIPAL RENAULT', 'RENAULT', 0.00, 'Activo', '2025-06-20 18:50:12', '2025-06-20 18:50:12'),
(219, '4147', 'MICHELIN 215/75 R16AGILIS', 'REPUESTO', 'MICHELIN 215/75 R16AGILIS', 'MICHELIN', 0.00, 'Activo', '2025-06-20 19:29:32', '2025-06-20 19:29:32'),
(220, '13005', 'MECANICA CAMBIO BOMBA CLUTCH', 'MANO DE OBRA', 'MECANICA CAMBIO BOMBA CLUTCH', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-06-20 19:51:02', '2025-06-20 19:51:02'),
(221, '13014', 'MECANICA REVISION SISTEMA ELECTRICO', 'MANO DE OBRA', 'MECANICA REVISION SISTEMA ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-06-20 19:52:10', '2025-06-20 19:52:36'),
(222, '70334', 'ARREGLO RADIO, ACCESORIOS', 'MANO DE OBRA', 'ESTACION DE SERVICIO LA 25 ARREGLO RADIO, ACCESORIOS', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-06-20 19:55:21', '2025-06-20 19:55:21'),
(223, '70129', 'MANTENIMIENTO DE CHAPA', 'MANO DE OBRA', 'MANTENIMIENTO DE CHAPA ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-06-20 19:58:27', '2025-06-20 19:58:27'),
(224, '14040', 'LAVADO Y RASQUETEADO', 'MANO DE OBRA', 'LAVADO Y RASQUETEADO ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-06-20 20:00:19', '2025-06-20 20:00:19'),
(225, '13008', 'MECANICA ARREGLO PUNTE SOPORTE', 'MANO DE OBRA', 'MECANICA ARREGLO PUNTE SOPORTE  ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-06-20 20:01:44', '2025-06-20 20:01:44'),
(226, '13024', 'MECANICA BAJAR Y MONTAR RADIADOR', 'MANO DE OBRA', 'MECANICA BAJAR Y MONTAR RADIADOR ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-06-20 20:03:19', '2025-06-20 20:03:19'),
(227, '7194', 'ENDEREZAR Y REPARA RADIADOR', 'MANO DE OBRA', 'ENDEREZAR Y REPARA RADIADOR ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-06-20 20:04:23', '2025-06-20 20:04:23'),
(228, '7197', 'REPARAR Y ENDEREZAR CONDENSADOR A.A', 'MANO DE OBRA', 'REPARAR Y ENDEREZAR CONDENSADOR A.A ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-06-20 20:05:12', '2025-06-20 20:05:12'),
(229, '70059', 'RECARGAR AIRE AA', 'MANO DE OBRA', 'RECARGAR AIRE AA ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-06-20 20:06:42', '2025-06-20 20:06:42'),
(230, '15011', 'MONTAJE LLANTA BLINDADA', 'MANO DE OBRA', 'MONTAJE LLANTA BLINDADA ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-06-20 20:08:08', '2025-06-20 20:08:08'),
(231, '13018', 'MECANICA AJUSTE TREN DELANTERO', 'MANO DE OBRA', 'MECANICA AJUSTE TREN DELANTERO ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-06-20 20:10:04', '2025-06-20 20:10:04');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `jobs`
--

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(1, 'default', '{\"uuid\":\"07d6dfd9-580c-4046-975f-c9e322801f37\",\"displayName\":\"App\\\\Jobs\\\\SendProcedureReminderEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":\"30,60,120\",\"timeout\":60,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendProcedureReminderEmail\",\"command\":\"O:35:\\\"App\\\\Jobs\\\\SendProcedureReminderEmail\\\":3:{s:9:\\\"procedure\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:26:\\\"App\\\\Models\\\\EventoVehicular\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:4:\\\"user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:5;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"reminderType\\\";s:8:\\\"same_day\\\";}\"}}', 0, NULL, 1751386260, 1751386260),
(2, 'default', '{\"uuid\":\"9452e462-a40a-4d20-b324-dd0035000f73\",\"displayName\":\"App\\\\Jobs\\\\SendProcedureReminderEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":\"30,60,120\",\"timeout\":60,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendProcedureReminderEmail\",\"command\":\"O:35:\\\"App\\\\Jobs\\\\SendProcedureReminderEmail\\\":3:{s:9:\\\"procedure\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:26:\\\"App\\\\Models\\\\EventoVehicular\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:4:\\\"user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:9;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"reminderType\\\";s:8:\\\"same_day\\\";}\"}}', 0, NULL, 1751386260, 1751386260),
(3, 'default', '{\"uuid\":\"1038ded5-0ec7-4dfe-acb3-a5dcabdb60b0\",\"displayName\":\"App\\\\Jobs\\\\SendProcedureReminderEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":\"30,60,120\",\"timeout\":60,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendProcedureReminderEmail\",\"command\":\"O:35:\\\"App\\\\Jobs\\\\SendProcedureReminderEmail\\\":3:{s:9:\\\"procedure\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:26:\\\"App\\\\Models\\\\EventoVehicular\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:4:\\\"user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:11;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"reminderType\\\";s:8:\\\"same_day\\\";}\"}}', 0, NULL, 1751386260, 1751386260),
(4, 'default', '{\"uuid\":\"2bbd84fb-2c64-486a-8410-1a14a034ab9a\",\"displayName\":\"App\\\\Jobs\\\\SendProcedureReminderEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":\"30,60,120\",\"timeout\":60,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendProcedureReminderEmail\",\"command\":\"O:35:\\\"App\\\\Jobs\\\\SendProcedureReminderEmail\\\":3:{s:9:\\\"procedure\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:26:\\\"App\\\\Models\\\\EventoVehicular\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:4:\\\"user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:12;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"reminderType\\\";s:8:\\\"same_day\\\";}\"}}', 0, NULL, 1751386260, 1751386260),
(5, 'default', '{\"uuid\":\"f52a48a2-e6c9-4515-9c82-e7e80bacd078\",\"displayName\":\"App\\\\Jobs\\\\SendProcedureReminderEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":\"30,60,120\",\"timeout\":60,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendProcedureReminderEmail\",\"command\":\"O:35:\\\"App\\\\Jobs\\\\SendProcedureReminderEmail\\\":3:{s:9:\\\"procedure\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:26:\\\"App\\\\Models\\\\EventoVehicular\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:4:\\\"user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:13;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"reminderType\\\";s:8:\\\"same_day\\\";}\"}}', 0, NULL, 1751386260, 1751386260);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_04_14_211327_create_user_logins_table', 1),
(5, '2025_04_15_144300_create_vehiculos_table', 2),
(6, '2025_04_15_150007_add_identification_number_to_users_table', 3),
(7, '2025_04_15_152103_update_users_table_name_fields', 4),
(8, '2025_04_15_170125_create_insumos_table', 5),
(9, '2025_04_15_172518_create_roles_table', 6),
(10, '2025_04_15_172538_add_role_id_to_users_table', 6),
(11, '2025_04_15_173356_add_estado_to_users_table', 7),
(13, '2023_05_15_000000_create_encabezado_factura_table', 9),
(14, '2025_04_16_180105_add_contacto_to_users_table', 10),
(15, '2025_04_15_201746_create_activity_logs_table', 11),
(16, '2025_04_16_194233_remove_name_from_users_table', 12),
(17, '2025_04_21_192314_create_deta_factura_table', 13),
(18, '2025_04_22_202950_modify_vehiculoshuv_table', 14),
(19, '2025_04_23_204302_create_centros_costos_table', 15),
(20, '2025_04_23_212227_add_additional_fields_to_vehiculoshuv_table', 15),
(21, '2025_04_25_201501_add_iva_to_deta_factura_table', 15),
(22, '2025_05_10_000000_add_pdf_to_encabezado_factura_table', 15),
(23, '2025_05_19_000000_change_details_column_type_in_activity_logs', 16),
(24, '2025_05_19_000001_change_cantidad_column_type_in_deta_factura', 17),
(25, '2025_05_20_204341_create_documentos_table', 18),
(26, '2025_06_20_000000_add_subtotal_to_deta_factura_table', 19),
(27, '2025_06_25_000001_enhance_activity_logs_table', 20),
(28, '2025_06_25_000002_create_user_sessions_table', 21),
(29, '2025_06_25_000003_create_security_events_table', 21),
(30, '2025_06_25_171005_add_session_indexes_to_user_sessions_table', 22),
(32, '2025_06_27_000000_create_procedimientosv_table', 23),
(33, '2025_06_27_143339_create_email_reminders_table', 23),
(34, '2025_06_27_160735_create_procedimientosv_table', 23),
(35, '2025_07_01_072034_create_procedimientos_v_table', 24),
(36, '2025_07_01_110254_create_procedure_email_logs_table', 25);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(6, 'ONI 996', '2025-07-03 13:54:00', 'CARACARAC sooooooo', '2025-07-01 18:54:30', '2025-07-02 17:40:12'),
(7, 'OYL 604', '2025-07-02 13:09:00', 'Verificación final - 2025-07-02 12:11:17 veri su madre', '2025-07-02 13:18:34', '2025-07-02 17:42:55');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `procedure_email_logs`
--

CREATE TABLE `procedure_email_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `procedure_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `reminder_type` enum('2_days_before','1_day_before','same_day','1_day_after') NOT NULL,
  `procedure_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `sent_at` timestamp NULL DEFAULT NULL,
  `status` enum('sent','failed','queued') NOT NULL DEFAULT 'queued',
  `error_message` text DEFAULT NULL,
  `placa_vehiculo` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id`, `nombre`, `descripcion`, `created_at`, `updated_at`) VALUES
(1, 'Administrador', 'Control total sobre el sistema', '2025-04-15 22:26:46', '2025-04-15 22:26:46'),
(2, 'Operador', 'Gestión de operaciones diarias', '2025-04-15 22:26:46', '2025-04-15 22:26:46'),
(3, 'Proveedor', 'Acceso limitado a funciones específicas de proveedores', '2025-04-15 22:26:46', '2025-04-15 22:26:46');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `security_events`
--

CREATE TABLE `security_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event_type` varchar(255) NOT NULL,
  `severity` varchar(255) NOT NULL,
  `ip_address` varchar(255) NOT NULL,
  `user_agent` text NOT NULL,
  `session_id` varchar(255) DEFAULT NULL,
  `event_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`event_data`)),
  `description` text NOT NULL,
  `resolved` tinyint(1) NOT NULL DEFAULT 0,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `resolved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `resolution_notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('5eB0RjsTym7D4FpZcpRW9eTpESq2h8XB5xsJYoTz', 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiRk16YWdjRkxHUVdWYlppdGZGMkdFN05EeEJnanFFcTNaN0lMSTZydyI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjQxOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvZXZlbnRvcy12ZWhpY3VsYXJlcyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjU7fQ==', 1751478175);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `apellido1` varchar(255) DEFAULT NULL,
  `apellido2` varchar(255) DEFAULT NULL,
  `role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `estado` enum('Activo','Inactivo') NOT NULL DEFAULT 'Activo',
  `identification_number` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `contacto` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `nombre`, `apellido1`, `apellido2`, `role_id`, `estado`, `identification_number`, `email`, `contacto`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(5, 'Carlos Jairton', 'Valderrama', 'Orobios', 1, 'Activo', '98529331', 'carjavalosistem@gmail.com', '31231233', NULL, '$2y$12$PHvDv8ibdQlWAMb7gyDXD.fJjCvsWwDcCGy9P1MrX95O19YaXFwKO', NULL, NULL, '2025-04-16 21:11:33'),
(8, 'ESTACION', 'DE SERVICIO', 'LA 25', 3, 'Activo', '16715284-2', 'estaciondeserviciola25@gmail.com', '3147965989', NULL, '$2y$12$xxV2P.lnifG4xCbLxHUzi.uykurr4LxcxN3YMEXA3s37Qf0WBIvg6', NULL, '2025-05-19 22:51:02', '2025-06-26 00:22:31'),
(9, 'Armando', 'Bermudez', 'Paez', 2, 'Activo', '12345876', 'abermudezpaez@gmail.com', '300000003', NULL, '$2y$12$aDHSlXdVP2xu6A5Zw1f/IeQTB0Uhm3Tv6KpJ9ic.U.UTC6KTIZnwK', NULL, '2025-06-25 14:24:45', '2025-06-25 17:43:49'),
(10, 'Cristian', 'Salamanca', 'Robles', 3, 'Activo', NULL, 'cristian@gmail.com', '300000003', NULL, '$2y$12$0XVE/ekT.Rldp6d3artRNuAigc/SEBcmtR6hRS.OyzHcijmNQI8V2', NULL, '2025-06-25 16:14:46', '2025-06-27 20:57:11'),
(11, 'Harold', 'Perlaza', NULL, 2, 'Activo', '12345678', 'hperlaza.huv@gmail.com', '3154499307', NULL, '$2y$12$/GyrgN1ulzc1NzUNdN74p.1nl/bFsVTWfoxKLX8E69y7Pw68CNzQa', NULL, '2025-06-25 01:13:56', '2025-06-25 01:14:31'),
(12, 'Rafael', 'Manquillo', 'Perez', 2, 'Activo', '12345687', 'subgerenciaadministrativa@correohuv.gov.co', '300000006', NULL, '$2y$12$sO9uHgxebuY2DHaB4jCUq.BgB0dTlE0xGHXeJ2P5eZS9lZREHp7/6', NULL, '2025-06-25 01:17:54', '2025-06-26 01:35:36'),
(13, 'Diego Mauricio', 'Peña', NULL, 1, 'Activo', '123456987654', 'gestiondeinformacion@correohuv.gov.co', '300000008', NULL, '$2y$12$wSrjWHikUXYXLl5qKQLSSuiJGLOaGO9K.7HozqViPyOxMjpw7k5Ni', NULL, '2025-06-26 00:45:46', '2025-06-26 01:35:05');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `user_logins`
--

CREATE TABLE `user_logins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `login_time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `user_logins`
--

INSERT INTO `user_logins` (`id`, `user_id`, `login_time`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES
(9, 5, '2025-04-16 21:11:00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', '2025-04-16 21:11:00', '2025-04-16 21:11:00'),
(10, 5, '2025-04-21 17:58:07', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', '2025-04-21 17:58:07', '2025-04-21 17:58:07'),
(12, 5, '2025-04-21 19:39:34', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', '2025-04-21 19:39:34', '2025-04-21 19:39:34'),
(14, 5, '2025-04-21 19:41:21', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', '2025-04-21 19:41:21', '2025-04-21 19:41:21'),
(15, 5, '2025-04-22 00:44:56', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', '2025-04-22 00:44:56', '2025-04-22 00:44:56'),
(17, 5, '2025-04-22 01:37:26', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', '2025-04-22 01:37:26', '2025-04-22 01:37:26'),
(18, 5, '2025-04-22 02:20:08', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', '2025-04-22 02:20:08', '2025-04-22 02:20:08'),
(19, 5, '2025-04-23 01:12:21', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', '2025-04-23 01:12:21', '2025-04-23 01:12:21'),
(20, 5, '2025-04-23 17:06:43', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', '2025-04-23 17:06:43', '2025-04-23 17:06:43'),
(21, 5, '2025-05-17 00:04:30', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-17 00:04:30', '2025-05-17 00:04:30'),
(22, 5, '2025-05-17 00:08:37', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-17 00:08:37', '2025-05-17 00:08:37'),
(23, 5, '2025-05-19 16:36:46', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-19 16:36:46', '2025-05-19 16:36:46'),
(24, 5, '2025-05-20 17:03:02', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-20 17:03:02', '2025-05-20 17:03:02'),
(25, 5, '2025-05-20 23:44:01', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-20 23:44:01', '2025-05-20 23:44:01'),
(26, 5, '2025-05-21 00:19:13', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-21 00:19:13', '2025-05-21 00:19:13'),
(27, 5, '2025-05-21 00:42:23', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-21 00:42:23', '2025-05-21 00:42:23'),
(28, 5, '2025-05-21 17:00:04', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-21 17:00:04', '2025-05-21 17:00:04'),
(29, 5, '2025-05-21 16:02:30', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-21 16:02:30', '2025-05-21 16:02:30'),
(30, 5, '2025-05-22 13:28:12', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-22 13:28:12', '2025-05-22 13:28:12'),
(31, 5, '2025-05-22 16:24:37', '192.168.2.227', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', '2025-05-22 16:24:37', '2025-05-22 16:24:37'),
(33, 5, '2025-05-22 20:25:14', '192.168.2.236', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-22 20:25:14', '2025-05-22 20:25:14'),
(34, 5, '2025-05-23 12:07:06', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-23 12:07:06', '2025-05-23 12:07:06'),
(35, 5, '2025-05-23 17:07:16', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:138.0) Gecko/20100101 Firefox/138.0', '2025-05-23 17:07:16', '2025-05-23 17:07:16'),
(36, 5, '2025-05-24 20:23:40', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-24 20:23:40', '2025-05-24 20:23:40'),
(37, 5, '2025-05-26 00:02:51', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-26 00:02:51', '2025-05-26 00:02:51'),
(38, 5, '2025-05-29 12:36:12', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:139.0) Gecko/20100101 Firefox/139.0', '2025-05-29 12:36:12', '2025-05-29 12:36:12'),
(39, 5, '2025-05-29 16:52:33', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-29 16:52:33', '2025-05-29 16:52:33'),
(40, 5, '2025-05-29 16:55:01', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-29 16:55:01', '2025-05-29 16:55:01'),
(41, 5, '2025-05-29 19:51:49', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-29 19:51:49', '2025-05-29 19:51:49'),
(42, 5, '2025-05-30 12:23:25', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-30 12:23:25', '2025-05-30 12:23:25'),
(43, 5, '2025-05-30 19:06:07', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-30 19:06:07', '2025-05-30 19:06:07'),
(44, 5, '2025-05-30 21:10:55', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-30 21:10:55', '2025-05-30 21:10:55'),
(45, 5, '2025-05-31 02:50:34', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', '2025-05-31 02:50:34', '2025-05-31 02:50:34'),
(46, 5, '2025-06-05 17:58:46', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-05 17:58:46', '2025-06-05 17:58:46'),
(47, 5, '2025-06-13 15:34:12', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-13 15:34:12', '2025-06-13 15:34:12'),
(48, 5, '2025-06-13 18:49:59', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-13 18:49:59', '2025-06-13 18:49:59'),
(49, 5, '2025-06-13 19:25:40', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-13 19:25:40', '2025-06-13 19:25:40'),
(50, 5, '2025-06-13 20:16:11', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-13 20:16:11', '2025-06-13 20:16:11'),
(51, 5, '2025-06-17 20:15:38', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-17 20:15:38', '2025-06-17 20:15:38'),
(52, 5, '2025-06-20 12:24:52', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-20 12:24:52', '2025-06-20 12:24:52'),
(53, 5, '2025-06-24 13:53:24', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-24 13:53:24', '2025-06-24 13:53:24'),
(54, 5, '2025-06-24 22:02:52', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-24 22:02:52', '2025-06-24 22:02:52'),
(55, 5, '2025-06-25 13:39:07', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-25 13:39:07', '2025-06-25 13:39:07'),
(56, 5, '2025-06-25 13:43:39', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-25 13:43:39', '2025-06-25 13:43:39'),
(57, 5, '2025-06-25 14:20:29', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-25 14:20:29', '2025-06-25 14:20:29'),
(58, 5, '2025-06-25 16:47:35', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-25 16:47:35', '2025-06-25 16:47:35'),
(59, 10, '2025-06-25 16:48:46', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-25 16:48:46', '2025-06-25 16:48:46'),
(60, 5, '2025-06-25 16:59:02', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-25 16:59:02', '2025-06-25 16:59:02'),
(61, 5, '2025-06-25 17:43:29', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-25 17:43:29', '2025-06-25 17:43:29'),
(62, 9, '2025-06-25 17:44:07', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-25 17:44:07', '2025-06-25 17:44:07'),
(63, 5, '2025-06-26 11:22:28', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-26 11:22:28', '2025-06-26 11:22:28'),
(64, 5, '2025-06-27 12:08:45', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-27 12:08:45', '2025-06-27 12:08:45'),
(65, 5, '2025-06-27 19:09:57', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-27 19:09:57', '2025-06-27 19:09:57'),
(66, 10, '2025-06-27 20:57:52', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-27 20:57:52', '2025-06-27 20:57:52'),
(67, 5, '2025-06-27 21:03:24', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-06-27 21:03:24', '2025-06-27 21:03:24'),
(68, 5, '2025-07-01 12:13:37', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-07-01 12:13:37', '2025-07-01 12:13:37'),
(69, 5, '2025-07-01 13:30:41', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-07-01 13:30:41', '2025-07-01 13:30:41'),
(70, 5, '2025-07-01 19:09:23', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:140.0) Gecko/20100101 Firefox/140.0', '2025-07-01 19:09:23', '2025-07-01 19:09:23'),
(71, 5, '2025-07-01 22:12:23', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-07-01 22:12:23', '2025-07-01 22:12:23'),
(72, 5, '2025-07-02 12:09:37', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-07-02 12:09:37', '2025-07-02 12:09:37'),
(73, 5, '2025-07-02 12:24:21', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-07-02 12:24:21', '2025-07-02 12:24:21'),
(74, 5, '2025-07-02 17:39:38', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-07-02 17:39:38', '2025-07-02 17:39:38');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `user_sessions`
--

CREATE TABLE `user_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `session_id` varchar(255) NOT NULL,
  `ip_address` varchar(255) NOT NULL,
  `user_agent` text NOT NULL,
  `device_type` varchar(255) DEFAULT NULL,
  `browser` varchar(255) DEFAULT NULL,
  `platform` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `login_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_activity` timestamp NOT NULL DEFAULT current_timestamp(),
  `logout_at` timestamp NULL DEFAULT NULL,
  `duration_seconds` int(11) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `forced_logout` tinyint(1) NOT NULL DEFAULT 0,
  `logout_reason` varchar(255) DEFAULT NULL,
  `activity_summary` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`activity_summary`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `user_sessions`
--

INSERT INTO `user_sessions` (`id`, `user_id`, `session_id`, `ip_address`, `user_agent`, `device_type`, `browser`, `platform`, `location`, `login_at`, `last_activity`, `logout_at`, `duration_seconds`, `is_active`, `forced_logout`, `logout_reason`, `activity_summary`, `created_at`, `updated_at`) VALUES
(1, 5, 'U7C4huxIDGAWFHjX1ocm8nZdOJ0DKuos0zaHIGlG', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, '2025-06-25 22:01:37', '2025-06-25 22:01:37', '2025-06-26 11:22:28', -48051, 0, 0, 'timeout', NULL, '2025-06-25 22:01:37', '2025-06-26 11:22:28'),
(3, 5, '5UFP3qM7jZbDg8v8ZHPqPx2CcXNrClDUDKdPi9G2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, '2025-06-26 11:22:28', '2025-06-26 11:22:28', '2025-06-27 21:03:24', -121257, 0, 0, 'timeout', NULL, '2025-06-26 11:22:28', '2025-06-27 21:03:24'),
(4, 5, 'dlZQpidxIgSEylDuOFvtbvAzs0gvtndhsGbumWIM', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, '2025-06-27 21:03:24', '2025-06-27 21:03:24', '2025-07-01 12:13:36', -313813, 0, 0, 'timeout', NULL, '2025-06-27 21:03:24', '2025-07-01 12:13:36'),
(5, 5, 'YYtnVIDOnjjRNOOlDsZZW7HHSs2FnuEu6hJF5ohv', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, '2025-07-01 12:13:36', '2025-07-01 12:13:37', '2025-07-01 19:09:23', -24948, 0, 0, 'timeout', NULL, '2025-07-01 12:13:36', '2025-07-01 19:09:23'),
(6, 5, '4IxBVl9ipYwvCFSOYJdKr91HiSGtLoC1wOd0hLT3', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, '2025-07-01 13:30:41', '2025-07-01 13:30:41', '2025-07-01 19:09:23', -20323, 0, 0, 'timeout', NULL, '2025-07-01 13:30:41', '2025-07-01 19:09:23'),
(7, 5, 'stqXhiND1rFmrW7a22PHKGmMizS2vnogwpd9OwVP', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:140.0) Gecko/20100101 Firefox/140.0', 'desktop', 'Firefox 140.0', 'Windows 10.0', NULL, '2025-07-01 19:09:23', '2025-07-01 19:09:23', '2025-07-01 22:11:55', -10952, 0, 0, 'manual', NULL, '2025-07-01 19:09:23', '2025-07-01 22:11:55'),
(8, 5, 'UybYLqLmkT9jIUyn1MqGkLqXKmMakOonaeAqFfyg', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, '2025-07-01 22:12:23', '2025-07-01 22:12:23', '2025-07-01 22:22:01', -578, 0, 0, 'manual', NULL, '2025-07-01 22:12:23', '2025-07-01 22:22:01'),
(9, 5, 'ie7k5ir9edqmOpFQx6GuiM7bJ22d4WEWhTYC0KT8', '127.0.0.1', 'Symfony', 'desktop', ' ', ' ', NULL, '2025-07-01 22:18:07', '2025-07-01 22:18:07', '2025-07-01 22:22:01', -234, 0, 0, 'manual', NULL, '2025-07-01 22:18:07', '2025-07-01 22:22:01'),
(10, 5, 'ukhN1VMzH6oQJvQVfP1qiLgSBBypwAmmz7v6Az5v', '127.0.0.1', 'Symfony', 'desktop', ' ', ' ', NULL, '2025-07-01 22:20:02', '2025-07-01 22:20:02', '2025-07-02 12:09:37', -49776, 0, 0, 'timeout', NULL, '2025-07-01 22:20:02', '2025-07-02 12:09:37'),
(11, 5, 'MsT9U796Iu630cf5gx7Zb1DFflwi8xaf5Hey9CGe', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, '2025-07-02 12:09:37', '2025-07-02 12:09:37', '2025-07-02 12:24:01', -864, 0, 0, 'manual', NULL, '2025-07-02 12:09:37', '2025-07-02 12:24:01'),
(12, 5, 'jABQGwnMUlSzXM7l77ZXMj8M0LzGRf8GmtQdnxq3', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, '2025-07-02 12:24:21', '2025-07-02 12:24:21', '2025-07-02 17:09:36', -17115, 0, 0, 'timeout', NULL, '2025-07-02 12:24:21', '2025-07-02 17:09:36'),
(13, 5, 'x10taHR6xpHiZEMO4jo6uS3BMamLPSPUwnbe7qwI', '127.0.0.1', 'Symfony', 'desktop', ' ', ' ', NULL, '2025-07-02 17:09:36', '2025-07-02 17:09:36', NULL, NULL, 1, 0, NULL, NULL, '2025-07-02 17:09:36', '2025-07-02 17:09:36'),
(14, 5, 'uZxNRR7J578aC7080bdbTxKlgNgyuXKwcyQJLn5J', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, '2025-07-02 17:39:38', '2025-07-02 17:39:38', NULL, NULL, 1, 0, NULL, NULL, '2025-07-02 17:39:38', '2025-07-02 17:39:38');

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
(31, 'PLANTA', 'PLANTA', '2018', 'Activo', 'FIJO', '2030-12-31', '2025-12-31', '1202', 'Diesel', '2025-05-22 18:42:20', '2025-05-22 18:42:20');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_user_id_foreign` (`user_id`),
  ADD KEY `activity_logs_user_id_created_at_index` (`user_id`,`created_at`),
  ADD KEY `activity_logs_action_type_created_at_index` (`action_type`,`created_at`),
  ADD KEY `activity_logs_entity_type_created_at_index` (`entity_type`,`created_at`),
  ADD KEY `activity_logs_ip_address_created_at_index` (`ip_address`,`created_at`),
  ADD KEY `activity_logs_session_id_created_at_index` (`session_id`,`created_at`),
  ADD KEY `activity_logs_is_suspicious_index` (`is_suspicious`),
  ADD KEY `activity_logs_status_index` (`status`);

--
-- Indices de la tabla `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indices de la tabla `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indices de la tabla `deta_factura`
--
ALTER TABLE `deta_factura`
  ADD PRIMARY KEY (`id`),
  ADD KEY `deta_factura_cod_factura_foreign` (`cod_factura`),
  ADD KEY `deta_factura_cod_insumo_foreign` (`cod_insumo`),
  ADD KEY `deta_factura_placa_vehiculo_foreign` (`placa_vehiculo`);

--
-- Indices de la tabla `documentos`
--
ALTER TABLE `documentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `documentos_user_id_foreign` (`user_id`);

--
-- Indices de la tabla `email_reminders`
--
ALTER TABLE `email_reminders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_reminder` (`evento_vehicular_id`,`user_id`,`reminder_type`),
  ADD KEY `email_reminders_unique_idx` (`evento_vehicular_id`,`user_id`,`reminder_type`),
  ADD KEY `email_reminders_sent_at_index` (`sent_at`),
  ADD KEY `email_reminders_status_index` (`status`),
  ADD KEY `email_reminders_user_id_foreign` (`user_id`);

--
-- Indices de la tabla `encabezado_factura`
--
ALTER TABLE `encabezado_factura`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `encabezado_factura_codigo_factura_unique` (`codigo_factura`);

--
-- Indices de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indices de la tabla `insumos`
--
ALTER TABLE `insumos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `insumos_codigo_unique` (`codigo`);

--
-- Indices de la tabla `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indices de la tabla `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indices de la tabla `procedimientos_v`
--
ALTER TABLE `procedimientos_v`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_placa` (`placa_vehiculo`),
  ADD KEY `idx_fecha` (`fechahora_procedimiento`);

--
-- Indices de la tabla `procedure_email_logs`
--
ALTER TABLE `procedure_email_logs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_procedure_user_reminder` (`procedure_id`,`user_id`,`reminder_type`),
  ADD KEY `procedure_user_reminder_idx` (`procedure_id`,`user_id`,`reminder_type`),
  ADD KEY `procedure_email_logs_procedure_date_index` (`procedure_date`),
  ADD KEY `procedure_email_logs_sent_at_index` (`sent_at`),
  ADD KEY `procedure_email_logs_status_index` (`status`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_nombre_unique` (`nombre`);

--
-- Indices de la tabla `security_events`
--
ALTER TABLE `security_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `security_events_resolved_by_foreign` (`resolved_by`),
  ADD KEY `security_events_event_type_created_at_index` (`event_type`,`created_at`),
  ADD KEY `security_events_severity_resolved_index` (`severity`,`resolved`),
  ADD KEY `security_events_user_id_created_at_index` (`user_id`,`created_at`),
  ADD KEY `security_events_ip_address_created_at_index` (`ip_address`,`created_at`),
  ADD KEY `security_events_resolved_index` (`resolved`);

--
-- Indices de la tabla `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_identification_number_unique` (`identification_number`),
  ADD KEY `users_role_id_foreign` (`role_id`);

--
-- Indices de la tabla `user_logins`
--
ALTER TABLE `user_logins`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_logins_user_id_foreign` (`user_id`);

--
-- Indices de la tabla `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_sessions_session_id_unique` (`session_id`),
  ADD KEY `user_sessions_user_id_is_active_index` (`user_id`,`is_active`),
  ADD KEY `user_sessions_session_id_index` (`session_id`),
  ADD KEY `user_sessions_ip_address_login_at_index` (`ip_address`,`login_at`),
  ADD KEY `user_sessions_last_activity_index` (`last_activity`),
  ADD KEY `user_sessions_is_active_index` (`is_active`),
  ADD KEY `idx_user_active_sessions` (`user_id`,`is_active`,`last_activity`),
  ADD KEY `idx_ip_login_time` (`ip_address`,`login_at`),
  ADD KEY `idx_cleanup_sessions` (`created_at`,`is_active`);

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
-- AUTO_INCREMENT de la tabla `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=726;

--
-- AUTO_INCREMENT de la tabla `deta_factura`
--
ALTER TABLE `deta_factura`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=199;

--
-- AUTO_INCREMENT de la tabla `documentos`
--
ALTER TABLE `documentos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `email_reminders`
--
ALTER TABLE `email_reminders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `encabezado_factura`
--
ALTER TABLE `encabezado_factura`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `insumos`
--
ALTER TABLE `insumos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=232;

--
-- AUTO_INCREMENT de la tabla `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `procedimientos_v`
--
ALTER TABLE `procedimientos_v`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `procedure_email_logs`
--
ALTER TABLE `procedure_email_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `security_events`
--
ALTER TABLE `security_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `user_logins`
--
ALTER TABLE `user_logins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT de la tabla `user_sessions`
--
ALTER TABLE `user_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `vehiculoshuv`
--
ALTER TABLE `vehiculoshuv`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `deta_factura`
--
ALTER TABLE `deta_factura`
  ADD CONSTRAINT `deta_factura_cod_factura_foreign` FOREIGN KEY (`cod_factura`) REFERENCES `encabezado_factura` (`codigo_factura`) ON DELETE CASCADE,
  ADD CONSTRAINT `deta_factura_cod_insumo_foreign` FOREIGN KEY (`cod_insumo`) REFERENCES `insumos` (`codigo`),
  ADD CONSTRAINT `deta_factura_placa_vehiculo_foreign` FOREIGN KEY (`placa_vehiculo`) REFERENCES `vehiculoshuv` (`placa`);

--
-- Filtros para la tabla `documentos`
--
ALTER TABLE `documentos`
  ADD CONSTRAINT `documentos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `email_reminders`
--
ALTER TABLE `email_reminders`
  ADD CONSTRAINT `email_reminders_evento_vehicular_id_foreign` FOREIGN KEY (`evento_vehicular_id`) REFERENCES `procedimientosv` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `email_reminders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `security_events`
--
ALTER TABLE `security_events`
  ADD CONSTRAINT `security_events_resolved_by_foreign` FOREIGN KEY (`resolved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `security_events_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `user_logins`
--
ALTER TABLE `user_logins`
  ADD CONSTRAINT `user_logins_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD CONSTRAINT `user_sessions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
