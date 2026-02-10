-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 08-09-2025 a las 22:51:02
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
(1014, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Io9t0hW6EF3lpzMpaepEXgaOlCObNUajQ704kmya', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-08-25 13:56:28', '2025-08-25 13:56:28', '2025-08-25 13:56:28'),
(1015, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Io9t0hW6EF3lpzMpaepEXgaOlCObNUajQ704kmya', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-08-25 13:56:28', '2025-08-25 13:56:28', '2025-08-25 13:56:28'),
(1016, 5, 'Administrador', 'delete', 'users', 16, 'Eliminación de usuario:   (Email: admin@huv.gov.co)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'qlHpH0laincwWQyAhpvapXiFC52q2u0KrnCGawb5', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Usuarios', NULL, 0, NULL, '2025-08-25 14:00:10', '2025-08-25 14:00:10', '2025-08-25 14:00:10'),
(1017, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'qlHpH0laincwWQyAhpvapXiFC52q2u0KrnCGawb5', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-08-25 14:09:01', '2025-08-25 14:09:01', '2025-08-25 14:09:01'),
(1018, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'qlHpH0laincwWQyAhpvapXiFC52q2u0KrnCGawb5', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-08-25 14:09:01', '2025-08-25 14:09:01', '2025-08-25 14:09:01'),
(1019, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'lDl9sZYhNyEUqizJgM1bQxWG0YZhQjwqS8Vr687Y', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-08-25 14:09:17', '2025-08-25 14:09:17', '2025-08-25 14:09:17'),
(1020, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'lDl9sZYhNyEUqizJgM1bQxWG0YZhQjwqS8Vr687Y', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-08-25 14:09:17', '2025-08-25 14:09:17', '2025-08-25 14:09:17'),
(1021, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Y88zAkUi7KuzDBa1ONk9zUOwyY3PrPtEwY4KKWHD', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-08-25 19:05:48', '2025-08-25 19:05:48', '2025-08-25 19:05:48'),
(1022, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Y88zAkUi7KuzDBa1ONk9zUOwyY3PrPtEwY4KKWHD', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-08-25 19:05:48', '2025-08-25 19:05:48', '2025-08-25 19:05:48'),
(1023, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'OOYRg4FhJjiSSu2SbF5n7F0obbp9AGi8C0stg0Xh', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-25 19:05:57', '2025-08-25 19:05:57', '2025-08-25 19:05:57'),
(1024, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'OOYRg4FhJjiSSu2SbF5n7F0obbp9AGi8C0stg0Xh', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-25 19:06:23', '2025-08-25 19:06:23', '2025-08-25 19:06:23'),
(1025, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'OOYRg4FhJjiSSu2SbF5n7F0obbp9AGi8C0stg0Xh', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-08-25 19:06:50', '2025-08-25 19:06:50', '2025-08-25 19:06:50'),
(1026, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'OOYRg4FhJjiSSu2SbF5n7F0obbp9AGi8C0stg0Xh', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-08-25 19:06:50', '2025-08-25 19:06:50', '2025-08-25 19:06:50'),
(1027, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'lqng1E2YLKHva1eOyqzLAjOBTaW7X5G0kLivlf7U', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-08-25 19:30:59', '2025-08-25 19:30:59', '2025-08-25 19:30:59'),
(1028, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'lqng1E2YLKHva1eOyqzLAjOBTaW7X5G0kLivlf7U', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-08-25 19:30:59', '2025-08-25 19:30:59', '2025-08-25 19:30:59'),
(1029, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-25 19:33:33', '2025-08-25 19:33:33', '2025-08-25 19:33:33'),
(1030, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-25 19:33:48', '2025-08-25 19:33:48', '2025-08-25 19:33:48'),
(1031, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-25 19:35:11', '2025-08-25 19:35:11', '2025-08-25 19:35:11'),
(1032, 5, 'Administrador', 'update', 'facturas', 40, 'Factura FMCR7003 actualizada: Fecha: 2025-07-18 → 2025-06-30', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 19:58:07', '2025-08-25 19:58:07', '2025-08-25 19:58:07'),
(1033, 5, 'Administrador', 'update', 'facturas', 42, 'Factura FMCR7001 actualizada: Fecha: 2025-07-18 → 2025-06-30', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 19:58:54', '2025-08-25 19:58:54', '2025-08-25 19:58:54'),
(1034, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-25 19:59:12', '2025-08-25 19:59:12', '2025-08-25 19:59:12'),
(1035, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-25 19:59:44', '2025-08-25 19:59:44', '2025-08-25 19:59:44'),
(1036, 5, 'Administrador', 'create', 'insumos', 252, 'Creación de insumo: SOPORTE TRASERO SUPERIOR ESCAPE (Código: 70041)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-25 20:34:52', '2025-08-25 20:34:52', '2025-08-25 20:34:52'),
(1037, 5, 'Administrador', 'create', 'insumos', 253, 'Creación de insumo: HAVOLINE EXTENDED LIFE ANTIFREEZE (Código: 6173)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-25 20:35:43', '2025-08-25 20:35:43', '2025-08-25 20:35:43'),
(1038, 5, 'Administrador', 'create', 'facturas', 46, 'Factura creada: FMCR7272 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $375.800,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 20:38:38', '2025-08-25 20:38:38', '2025-08-25 20:38:38'),
(1039, 5, 'Administrador', 'create', 'detalles_factura', 244, 'Detalle añadido a factura FMCR7272 - Insumo: SOPORTE TRASERO SUPERIOR ESCAPE - Vehículo: ONK 140', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 20:38:38', '2025-08-25 20:38:38', '2025-08-25 20:38:38'),
(1040, 5, 'Administrador', 'create', 'detalles_factura', 245, 'Detalle añadido a factura FMCR7272 - Insumo: HAVOLINE EXTENDED LIFE ANTIFREEZE - Vehículo: ONK 140', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 20:38:38', '2025-08-25 20:38:38', '2025-08-25 20:38:38'),
(1041, 5, 'Administrador', 'details', 'facturas', 46, 'Detalles de factura FMCR7272: Insumo: SOPORTE TRASERO SUPERIOR ESCAPE - Vehículo: ONK 140 - Cantidad: 1.000 - Total: $280.000,00 | Insumo: HAVOLINE EXTENDED LIFE ANTIFREEZE - Vehículo: ONK 140 - Cantidad: 2.00 - Total: $95.800,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 20:38:38', '2025-08-25 20:38:38', '2025-08-25 20:38:38'),
(1042, 5, 'Administrador', 'create', 'insumos', 254, 'Creación de insumo: MECANICA CAMBIO SOPORTES (Código: 13052)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-25 20:43:34', '2025-08-25 20:43:34', '2025-08-25 20:43:34'),
(1043, 5, 'Administrador', 'create', 'facturas', 47, 'Factura creada: FMCR7271 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $238.000,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 20:46:39', '2025-08-25 20:46:39', '2025-08-25 20:46:39'),
(1044, 5, 'Administrador', 'create', 'detalles_factura', 246, 'Detalle añadido a factura FMCR7271 - Insumo: MECANICA CAMBIO SOPORTES - Vehículo: ONK 140', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 20:46:39', '2025-08-25 20:46:39', '2025-08-25 20:46:39'),
(1045, 5, 'Administrador', 'create', 'detalles_factura', 247, 'Detalle añadido a factura FMCR7271 - Insumo: LAVADO CORTESIA - Vehículo: ONK 140', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 20:46:39', '2025-08-25 20:46:39', '2025-08-25 20:46:39'),
(1046, 5, 'Administrador', 'details', 'facturas', 47, 'Detalles de factura FMCR7271: Insumo: MECANICA CAMBIO SOPORTES - Vehículo: ONK 140 - Cantidad: 1.000 - Total: $238.000,00 | Insumo: LAVADO CORTESIA - Vehículo: ONK 140 - Cantidad: 1.000 - Total: $0,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 20:46:39', '2025-08-25 20:46:39', '2025-08-25 20:46:39'),
(1047, 5, 'Administrador', 'create', 'facturas', 48, 'Factura creada: FMCR7270 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $250.900,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 20:50:16', '2025-08-25 20:50:16', '2025-08-25 20:50:16'),
(1048, 5, 'Administrador', 'create', 'detalles_factura', 248, 'Detalle añadido a factura FMCR7270 - Insumo: ACEITE CHEVRON DELO 15W 40 GALON - Vehículo: ONK 140', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 20:50:16', '2025-08-25 20:50:16', '2025-08-25 20:50:16'),
(1049, 5, 'Administrador', 'create', 'detalles_factura', 249, 'Detalle añadido a factura FMCR7270 - Insumo: REFRIGERANTE VERDE HAVOLINE GALON - Vehículo: ONK 140', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 20:50:16', '2025-08-25 20:50:16', '2025-08-25 20:50:16'),
(1050, 5, 'Administrador', 'details', 'facturas', 48, 'Detalles de factura FMCR7270: Insumo: ACEITE CHEVRON DELO 15W 40 GALON - Vehículo: ONK 140 - Cantidad: 1.000 - Total: $172.000,00 | Insumo: REFRIGERANTE VERDE HAVOLINE GALON - Vehículo: ONK 140 - Cantidad: 1.000 - Total: $78.900,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 20:50:16', '2025-08-25 20:50:16', '2025-08-25 20:50:16'),
(1051, 5, 'Administrador', 'update', 'facturas', 47, 'Documento PDF de la factura FMCR7271 actualizado', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 20:50:48', '2025-08-25 20:50:48', '2025-08-25 20:50:48'),
(1052, 5, 'Administrador', 'update', 'facturas', 47, 'Factura FMCR7271 actualizada: Documento PDF actualizado', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-25 20:50:48', '2025-08-25 20:50:48', '2025-08-25 20:50:48'),
(1053, 5, 'Administrador', 'create', 'insumos', 255, 'Creación de insumo: FILTRO DE ACEITE CHEVROLET OLP-100 (Código: 2679)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'JZPAUr94r58cHDUt1jnEdGFk6UwFRvWG5OttbPod', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-25 20:56:13', '2025-08-25 20:56:13', '2025-08-25 20:56:13'),
(1054, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'e21RRxyrcEaSwoOnF2OdNWpMXqbD1BgoyaEzF7Mb', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-08-26 11:17:01', '2025-08-26 11:17:01', '2025-08-26 11:17:01'),
(1055, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'e21RRxyrcEaSwoOnF2OdNWpMXqbD1BgoyaEzF7Mb', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-08-26 11:17:01', '2025-08-26 11:17:01', '2025-08-26 11:17:01'),
(1056, 5, 'Administrador', 'create', 'insumos', 256, 'Creación de insumo: FILTRO AIRE AP28775 NPR (Código: 2712)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-26 11:18:11', '2025-08-26 11:18:11', '2025-08-26 11:18:11'),
(1057, 5, 'Administrador', 'update', 'insumos', 239, 'Actualización de insumo: FILTRO AIRE TOYOTA PRADO AP 3134 (Código: 2168)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-26 11:18:59', '2025-08-26 11:18:59', '2025-08-26 11:18:59'),
(1058, 5, 'Administrador', 'update', 'insumos', 256, 'Actualización de insumo: FILTRO AIRE AP28775 NPR (Código: 2712)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-26 11:19:20', '2025-08-26 11:19:20', '2025-08-26 11:19:20'),
(1059, 5, 'Administrador', 'create', 'insumos', 257, 'Creación de insumo: FILTRO COMBUSTIBLE PARMO AK 570D (Código: 2345)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-26 12:14:29', '2025-08-26 12:14:29', '2025-08-26 12:14:29'),
(1060, 5, 'Administrador', 'create', 'facturas', 49, 'Factura creada: FMCR7269 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $638.200,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:19:16', '2025-08-26 12:19:16', '2025-08-26 12:19:16'),
(1061, 5, 'Administrador', 'create', 'detalles_factura', 250, 'Detalle añadido a factura FMCR7269 - Insumo: ACEITE CHEVRON DELO 15W 40 GALON - Vehículo: OKZ 025', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:19:16', '2025-08-26 12:19:16', '2025-08-26 12:19:16'),
(1062, 5, 'Administrador', 'create', 'detalles_factura', 251, 'Detalle añadido a factura FMCR7269 - Insumo: FILTRO DE ACEITE CHEVROLET OLP-100 - Vehículo: OKZ 025', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:19:16', '2025-08-26 12:19:16', '2025-08-26 12:19:16'),
(1063, 5, 'Administrador', 'create', 'detalles_factura', 252, 'Detalle añadido a factura FMCR7269 - Insumo: FILTRO AIRE AP28775 NPR - Vehículo: OKZ 025', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:19:16', '2025-08-26 12:19:16', '2025-08-26 12:19:16'),
(1064, 5, 'Administrador', 'create', 'detalles_factura', 253, 'Detalle añadido a factura FMCR7269 - Insumo: FILTRO COMBUSTIBLE PARMO AK 570D - Vehículo: OKZ 025', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:19:16', '2025-08-26 12:19:16', '2025-08-26 12:19:16'),
(1065, 5, 'Administrador', 'create', 'detalles_factura', 254, 'Detalle añadido a factura FMCR7269 - Insumo: ACEITE DELO 15W40 1/4 - Vehículo: OKZ 025', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:19:16', '2025-08-26 12:19:16', '2025-08-26 12:19:16'),
(1066, 5, 'Administrador', 'create', 'detalles_factura', 255, 'Detalle añadido a factura FMCR7269 - Insumo: ACEITE HAVOLINE CLASSIC SAE 40 1/4 - Vehículo: OKZ 025', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:19:16', '2025-08-26 12:19:16', '2025-08-26 12:19:16'),
(1067, 5, 'Administrador', 'details', 'facturas', 49, 'Detalles de factura FMCR7269: Insumo: ACEITE CHEVRON DELO 15W 40 GALON - Vehículo: OKZ 025 - Cantidad: 2.00 - Total: $344.000,00 | Insumo: FILTRO DE ACEITE CHEVROLET OLP-100 - Vehículo: OKZ 025 - Cantidad: 1.00 - Total: $40.900,00 | Insumo: FILTRO AIRE AP28775 NPR - Vehículo: OKZ 025 - Cantidad: 1.000 - Total: $86.900,00 | Insumo: FILTRO COMBUSTIBLE PARMO AK 570D - Vehículo: OKZ 025 - Cantidad: 1.000 - Total: $46.900,00 | Insumo: ACEITE DELO 15W40 1/4 - Vehículo: OKZ 025 - Cantidad: 2.00 - Total: $86.000,00 | ... y 1 detalles más.', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:19:16', '2025-08-26 12:19:16', '2025-08-26 12:19:16'),
(1068, 5, 'Administrador', 'create', 'facturas', 50, 'Factura creada: FMCR7273 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $499.800,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:27:34', '2025-08-26 12:27:34', '2025-08-26 12:27:34'),
(1069, 5, 'Administrador', 'create', 'detalles_factura', 256, 'Detalle añadido a factura FMCR7273 - Insumo: POLARIZADO NANOCERAMICO - Vehículo: OJZ 729', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:27:34', '2025-08-26 12:27:34', '2025-08-26 12:27:34'),
(1070, 5, 'Administrador', 'details', 'facturas', 50, 'Detalles de factura FMCR7273: Insumo: POLARIZADO NANOCERAMICO - Vehículo: OJZ 729 - Cantidad: 1.000 - Total: $499.800,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:27:34', '2025-08-26 12:27:34', '2025-08-26 12:27:34'),
(1071, 5, 'Administrador', 'create', 'insumos', 258, 'Creación de insumo: FILTRO ACEITE IVECO AD232SP (Código: 2163)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-26 12:29:30', '2025-08-26 12:29:30', '2025-08-26 12:29:30'),
(1072, 5, 'Administrador', 'create', 'insumos', 259, 'Creación de insumo: FILTRO AIRE 2.005 AP8280 (Código: 2042)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-26 12:30:33', '2025-08-26 12:30:33', '2025-08-26 12:30:33'),
(1073, 5, 'Administrador', 'create', 'insumos', 260, 'Creación de insumo: FILTRO COMBUSTIBLE IVECO FLP393 (Código: 2267)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-26 12:31:19', '2025-08-26 12:31:19', '2025-08-26 12:31:19'),
(1074, 5, 'Administrador', 'create', 'facturas', 51, 'Factura creada: FMCR7265 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $555.900,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:37:23', '2025-08-26 12:37:23', '2025-08-26 12:37:23'),
(1075, 5, 'Administrador', 'create', 'detalles_factura', 257, 'Detalle añadido a factura FMCR7265 - Insumo: ACEITE URSA SUPER PLUS SAE 15W40 GALON - Vehículo: ONK 063', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:37:23', '2025-08-26 12:37:23', '2025-08-26 12:37:23'),
(1076, 5, 'Administrador', 'create', 'detalles_factura', 258, 'Detalle añadido a factura FMCR7265 - Insumo: FILTRO ACEITE IVECO AD232SP - Vehículo: ONK 063', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:37:23', '2025-08-26 12:37:23', '2025-08-26 12:37:23'),
(1077, 5, 'Administrador', 'create', 'detalles_factura', 259, 'Detalle añadido a factura FMCR7265 - Insumo: FILTRO AIRE 2.005 AP8280 - Vehículo: ONK 063', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:37:23', '2025-08-26 12:37:23', '2025-08-26 12:37:23'),
(1078, 5, 'Administrador', 'create', 'detalles_factura', 260, 'Detalle añadido a factura FMCR7265 - Insumo: FILTRO COMBUSTIBLE IVECO FLP393 - Vehículo: ONK 063', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:37:23', '2025-08-26 12:37:23', '2025-08-26 12:37:23'),
(1079, 5, 'Administrador', 'details', 'facturas', 51, 'Detalles de factura FMCR7265: Insumo: ACEITE URSA SUPER PLUS SAE 15W40 GALON - Vehículo: ONK 063 - Cantidad: 2.00 - Total: $276.000,00 | Insumo: FILTRO ACEITE IVECO AD232SP - Vehículo: ONK 063 - Cantidad: 1.000 - Total: $110.000,00 | Insumo: FILTRO AIRE 2.005 AP8280 - Vehículo: ONK 063 - Cantidad: 1.00 - Total: $120.000,00 | Insumo: FILTRO COMBUSTIBLE IVECO FLP393 - Vehículo: ONK 063 - Cantidad: 1.000 - Total: $49.900,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:37:23', '2025-08-26 12:37:23', '2025-08-26 12:37:23'),
(1080, 5, 'Administrador', 'create', 'facturas', 52, 'Factura creada: FMCR7266 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $28.000,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:41:55', '2025-08-26 12:41:55', '2025-08-26 12:41:55'),
(1081, 5, 'Administrador', 'create', 'detalles_factura', 261, 'Detalle añadido a factura FMCR7266 - Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: OKZ 122', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:41:55', '2025-08-26 12:41:55', '2025-08-26 12:41:55'),
(1082, 5, 'Administrador', 'details', 'facturas', 52, 'Detalles de factura FMCR7266: Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $28.000,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:41:55', '2025-08-26 12:41:55', '2025-08-26 12:41:55'),
(1083, 5, 'Administrador', 'create', 'facturas', 53, 'Factura creada: FMCR7267 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $90.000,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:46:40', '2025-08-26 12:46:40', '2025-08-26 12:46:40'),
(1084, 5, 'Administrador', 'create', 'detalles_factura', 262, 'Detalle añadido a factura FMCR7267 - Insumo: LAVADO MICRO BUS CON SHAMPOO - Vehículo: OJZ 750', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:46:40', '2025-08-26 12:46:40', '2025-08-26 12:46:40'),
(1085, 5, 'Administrador', 'details', 'facturas', 53, 'Detalles de factura FMCR7267: Insumo: LAVADO MICRO BUS CON SHAMPOO - Vehículo: OJZ 750 - Cantidad: 1.000 - Total: $90.000,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:46:40', '2025-08-26 12:46:40', '2025-08-26 12:46:40'),
(1086, 5, 'Administrador', 'update', 'facturas', 50, 'Documento PDF de la factura FMCR7273 actualizado', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:48:43', '2025-08-26 12:48:43', '2025-08-26 12:48:43'),
(1087, 5, 'Administrador', 'update', 'facturas', 50, 'Factura FMCR7273 actualizada: Fecha: 2025-08-26 → 2025-07-31, Documento PDF actualizado', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:48:43', '2025-08-26 12:48:43', '2025-08-26 12:48:43'),
(1088, 5, 'Administrador', 'create', 'insumos', 261, 'Creación de insumo: DUCHA GRAFITADA Y FOSFATADA (Código: 6170)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-26 12:52:02', '2025-08-26 12:52:02', '2025-08-26 12:52:02'),
(1089, 5, 'Administrador', 'create', 'facturas', 54, 'Factura creada: FMCR7274 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $522.300,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:53:36', '2025-08-26 12:53:36', '2025-08-26 12:53:36'),
(1090, 5, 'Administrador', 'create', 'detalles_factura', 263, 'Detalle añadido a factura FMCR7274 - Insumo: POLARIZADO NANOCERAMICO - Vehículo: ONL 340', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:53:36', '2025-08-26 12:53:36', '2025-08-26 12:53:36'),
(1091, 5, 'Administrador', 'create', 'detalles_factura', 264, 'Detalle añadido a factura FMCR7274 - Insumo: DUCHA GRAFITADA Y FOSFATADA - Vehículo: ONL 340', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:53:36', '2025-08-26 12:53:36', '2025-08-26 12:53:36'),
(1092, 5, 'Administrador', 'details', 'facturas', 54, 'Detalles de factura FMCR7274: Insumo: POLARIZADO NANOCERAMICO - Vehículo: ONL 340 - Cantidad: 1.000 - Total: $499.800,00 | Insumo: DUCHA GRAFITADA Y FOSFATADA - Vehículo: ONL 340 - Cantidad: 1.00 - Total: $22.500,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 12:53:36', '2025-08-26 12:53:36', '2025-08-26 12:53:36'),
(1093, 5, 'Administrador', 'create', 'facturas', 55, 'Factura creada: FMCR7275 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $84.500,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:11:07', '2025-08-26 14:11:07', '2025-08-26 14:11:07'),
(1094, 5, 'Administrador', 'create', 'detalles_factura', 265, 'Detalle añadido a factura FMCR7275 - Insumo: LAVADO Y RASQUETEADO - Vehículo: ONL 340', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:11:07', '2025-08-26 14:11:07', '2025-08-26 14:11:07'),
(1095, 5, 'Administrador', 'details', 'facturas', 55, 'Detalles de factura FMCR7275: Insumo: LAVADO Y RASQUETEADO - Vehículo: ONL 340 - Cantidad: 1.000 - Total: $84.500,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:11:07', '2025-08-26 14:11:07', '2025-08-26 14:11:07'),
(1096, 5, 'Administrador', 'create', 'facturas', 56, 'Factura creada: FMCR7276 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $250.700,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:14:46', '2025-08-26 14:14:46', '2025-08-26 14:14:46'),
(1097, 5, 'Administrador', 'create', 'detalles_factura', 266, 'Detalle añadido a factura FMCR7276 - Insumo: ACEITE HAVOLINE SYN 5W30 1/4 - Vehículo: OKZ 123', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:14:46', '2025-08-26 14:14:46', '2025-08-26 14:14:46'),
(1098, 5, 'Administrador', 'create', 'detalles_factura', 267, 'Detalle añadido a factura FMCR7276 - Insumo: FILTRO DE ACEITE PARMO OLP-005 - Vehículo: OKZ 123', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:14:46', '2025-08-26 14:14:46', '2025-08-26 14:14:46'),
(1099, 5, 'Administrador', 'create', 'detalles_factura', 268, 'Detalle añadido a factura FMCR7276 - Insumo: FILTRO DE AIRE SUZUKI SWIT - Vehículo: OKZ 123', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:14:46', '2025-08-26 14:14:46', '2025-08-26 14:14:46'),
(1100, 5, 'Administrador', 'details', 'facturas', 56, 'Detalles de factura FMCR7276: Insumo: ACEITE HAVOLINE SYN 5W30 1/4 - Vehículo: OKZ 123 - Cantidad: 3.00 - Total: $183.000,00 | Insumo: FILTRO DE ACEITE PARMO OLP-005 - Vehículo: OKZ 123 - Cantidad: 1.000 - Total: $26.800,00 | Insumo: FILTRO DE AIRE SUZUKI SWIT - Vehículo: OKZ 123 - Cantidad: 1.000 - Total: $40.900,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:14:46', '2025-08-26 14:14:46', '2025-08-26 14:14:46'),
(1101, 5, 'Administrador', 'update', 'facturas', 56, 'Documento PDF de la factura FMCR7276 actualizado', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:15:51', '2025-08-26 14:15:51', '2025-08-26 14:15:51'),
(1102, 5, 'Administrador', 'update', 'facturas', 56, 'Factura FMCR7276 actualizada: Fecha: 2025-08-26 → 2025-07-31, Documento PDF actualizado', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:15:51', '2025-08-26 14:15:51', '2025-08-26 14:15:51'),
(1103, 5, 'Administrador', 'create', 'facturas', 57, 'Factura creada: FMCR7277 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $28.000,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:21:39', '2025-08-26 14:21:39', '2025-08-26 14:21:39'),
(1104, 5, 'Administrador', 'create', 'detalles_factura', 269, 'Detalle añadido a factura FMCR7277 - Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: OKZ 123', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:21:39', '2025-08-26 14:21:39', '2025-08-26 14:21:39'),
(1105, 5, 'Administrador', 'details', 'facturas', 57, 'Detalles de factura FMCR7277: Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: OKZ 123 - Cantidad: 1.000 - Total: $28.000,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:21:39', '2025-08-26 14:21:39', '2025-08-26 14:21:39'),
(1106, 5, 'Administrador', 'update', 'facturas', 57, 'Documento PDF de la factura FMCR7277 actualizado', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:22:10', '2025-08-26 14:22:10', '2025-08-26 14:22:10'),
(1107, 5, 'Administrador', 'update', 'facturas', 57, 'Factura FMCR7277 actualizada: Fecha: 2025-08-26 → 2025-07-31, Documento PDF actualizado', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:22:10', '2025-08-26 14:22:10', '2025-08-26 14:22:10'),
(1108, 5, 'Administrador', 'create', 'insumos', 262, 'Creación de insumo: HAV PRODSYN 5W30 GF5 SN+ (Código: 1044)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-26 14:25:35', '2025-08-26 14:25:35', '2025-08-26 14:25:35'),
(1109, 5, 'Administrador', 'create', 'insumos', 263, 'Creación de insumo: FILTRO DE ACEITE PARMO A 1402 (Código: 2107)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-26 14:26:17', '2025-08-26 14:26:17', '2025-08-26 14:26:17'),
(1110, 5, 'Administrador', 'create', 'insumos', 264, 'Creación de insumo: FILTRO AIRE NISSAN VERSA (Código: 2229)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-26 14:28:02', '2025-08-26 14:28:02', '2025-08-26 14:28:02'),
(1111, 5, 'Administrador', 'create', 'facturas', 58, 'Factura creada: FMCR7278 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $382.200,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:31:18', '2025-08-26 14:31:18', '2025-08-26 14:31:18');
INSERT INTO `activity_logs` (`id`, `user_id`, `role_name`, `action_type`, `entity_type`, `entity_id`, `details`, `ip_address`, `user_agent`, `session_id`, `device_type`, `browser`, `platform`, `location`, `request_data`, `status`, `duration_ms`, `module`, `sub_action`, `is_suspicious`, `risk_factors`, `action_time`, `created_at`, `updated_at`) VALUES
(1112, 5, 'Administrador', 'create', 'detalles_factura', 270, 'Detalle añadido a factura FMCR7278 - Insumo: HAV PRODSYN 5W30 GF5 SN+ - Vehículo: OJZ 692', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:31:18', '2025-08-26 14:31:18', '2025-08-26 14:31:18'),
(1113, 5, 'Administrador', 'create', 'detalles_factura', 271, 'Detalle añadido a factura FMCR7278 - Insumo: FILTRO DE ACEITE PARMO A 1402 - Vehículo: OJZ 692', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:31:18', '2025-08-26 14:31:18', '2025-08-26 14:31:18'),
(1114, 5, 'Administrador', 'create', 'detalles_factura', 272, 'Detalle añadido a factura FMCR7278 - Insumo: FILTRO AIRE NISSAN VERSA - Vehículo: OJZ 692', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:31:18', '2025-08-26 14:31:18', '2025-08-26 14:31:18'),
(1115, 5, 'Administrador', 'create', 'detalles_factura', 273, 'Detalle añadido a factura FMCR7278 - Insumo: ACEITE HAVOLINE SYN 5W30 1/4 - Vehículo: OJZ 692', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:31:18', '2025-08-26 14:31:18', '2025-08-26 14:31:18'),
(1116, 5, 'Administrador', 'create', 'detalles_factura', 274, 'Detalle añadido a factura FMCR7278 - Insumo: LIMPIAPARABRISAS - Vehículo: OJZ 692', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:31:18', '2025-08-26 14:31:18', '2025-08-26 14:31:18'),
(1117, 5, 'Administrador', 'details', 'facturas', 58, 'Detalles de factura FMCR7278: Insumo: HAV PRODSYN 5W30 GF5 SN+ - Vehículo: OJZ 692 - Cantidad: 1.000 - Total: $244.000,00 | Insumo: FILTRO DE ACEITE PARMO A 1402 - Vehículo: OJZ 692 - Cantidad: 1.000 - Total: $26.800,00 | Insumo: FILTRO AIRE NISSAN VERSA - Vehículo: OJZ 692 - Cantidad: 1.000 - Total: $38.900,00 | Insumo: ACEITE HAVOLINE SYN 5W30 1/4 - Vehículo: OJZ 692 - Cantidad: 1.000 - Total: $61.000,00 | Insumo: LIMPIAPARABRISAS - Vehículo: OJZ 692 - Cantidad: 1.000 - Total: $11.500,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:31:18', '2025-08-26 14:31:18', '2025-08-26 14:31:18'),
(1118, 5, 'Administrador', 'create', 'insumos', 265, 'Creación de insumo: ASPIRADA DE CORTESIA (Código: 14025)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-26 14:33:33', '2025-08-26 14:33:33', '2025-08-26 14:33:33'),
(1119, 5, 'Administrador', 'create', 'facturas', 59, 'Factura creada: FMCR7280 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $66.500,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:36:16', '2025-08-26 14:36:16', '2025-08-26 14:36:16'),
(1120, 5, 'Administrador', 'create', 'detalles_factura', 275, 'Detalle añadido a factura FMCR7280 - Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 031', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:36:16', '2025-08-26 14:36:16', '2025-08-26 14:36:16'),
(1121, 5, 'Administrador', 'create', 'detalles_factura', 276, 'Detalle añadido a factura FMCR7280 - Insumo: ASPIRADA DE CORTESIA - Vehículo: ONL 031', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:36:16', '2025-08-26 14:36:16', '2025-08-26 14:36:16'),
(1122, 5, 'Administrador', 'create', 'detalles_factura', 277, 'Detalle añadido a factura FMCR7280 - Insumo: RECARGA EXTINTOR SM - Vehículo: ONL 031', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:36:16', '2025-08-26 14:36:16', '2025-08-26 14:36:16'),
(1123, 5, 'Administrador', 'details', 'facturas', 59, 'Detalles de factura FMCR7280: Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 031 - Cantidad: 1.000 - Total: $38.500,00 | Insumo: ASPIRADA DE CORTESIA - Vehículo: ONL 031 - Cantidad: 1.000 - Total: $0,00 | Insumo: RECARGA EXTINTOR SM - Vehículo: ONL 031 - Cantidad: 1.000 - Total: $28.000,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:36:16', '2025-08-26 14:36:16', '2025-08-26 14:36:16'),
(1124, 5, 'Administrador', 'update', 'facturas', 59, 'Documento PDF de la factura FMCR7280 actualizado', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:37:03', '2025-08-26 14:37:03', '2025-08-26 14:37:03'),
(1125, 5, 'Administrador', 'update', 'facturas', 59, 'Factura FMCR7280 actualizada: Fecha: 2025-08-26 → 2025-07-31, Documento PDF actualizado', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 14:37:03', '2025-08-26 14:37:03', '2025-08-26 14:37:03'),
(1126, 5, 'Administrador', 'create', 'insumos', 266, 'Creación de insumo: MICHELIN 225/65 R16 AGILIS+3 (Código: 4630)', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-08-26 14:43:50', '2025-08-26 14:43:50', '2025-08-26 14:43:50'),
(1127, 5, 'Administrador', 'create', 'facturas', 60, 'Factura creada: FMCR7281 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $2.311.200,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 16:15:36', '2025-08-26 16:15:36', '2025-08-26 16:15:36'),
(1128, 5, 'Administrador', 'create', 'detalles_factura', 278, 'Detalle añadido a factura FMCR7281 - Insumo: MICHELIN 225/65 R16 AGILIS+3 - Vehículo: ONL 115', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 16:15:36', '2025-08-26 16:15:36', '2025-08-26 16:15:36'),
(1129, 5, 'Administrador', 'create', 'detalles_factura', 279, 'Detalle añadido a factura FMCR7281 - Insumo: ACEITE URSA SUPER PLUS SAE 15W40 GALON - Vehículo: ONL 115', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 16:15:36', '2025-08-26 16:15:36', '2025-08-26 16:15:36'),
(1130, 5, 'Administrador', 'create', 'detalles_factura', 280, 'Detalle añadido a factura FMCR7281 - Insumo: FILTRO ACEITE RENAULT KOLEOS OLP-093 - Vehículo: ONL 115', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 16:15:36', '2025-08-26 16:15:36', '2025-08-26 16:15:36'),
(1131, 5, 'Administrador', 'create', 'detalles_factura', 281, 'Detalle añadido a factura FMCR7281 - Insumo: FILTRO COMBUSTIBLE RENAULT - Vehículo: ONL 115', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 16:15:36', '2025-08-26 16:15:36', '2025-08-26 16:15:36'),
(1132, 5, 'Administrador', 'create', 'detalles_factura', 282, 'Detalle añadido a factura FMCR7281 - Insumo: ACEITE URSA SUPER PLUS SAE 15W40 1/4 - Vehículo: ONL 115', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 16:15:36', '2025-08-26 16:15:36', '2025-08-26 16:15:36'),
(1133, 5, 'Administrador', 'create', 'detalles_factura', 283, 'Detalle añadido a factura FMCR7281 - Insumo: FILTRO AIRE RENAULT - Vehículo: ONL 115', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 16:15:36', '2025-08-26 16:15:36', '2025-08-26 16:15:36'),
(1134, 5, 'Administrador', 'details', 'facturas', 60, 'Detalles de factura FMCR7281: Insumo: MICHELIN 225/65 R16 AGILIS+3 - Vehículo: ONL 115 - Cantidad: 2.00 - Total: $1.797.800,00 | Insumo: ACEITE URSA SUPER PLUS SAE 15W40 GALON - Vehículo: ONL 115 - Cantidad: 2.00 - Total: $276.000,00 | Insumo: FILTRO ACEITE RENAULT KOLEOS OLP-093 - Vehículo: ONL 115 - Cantidad: 1.00 - Total: $56.000,00 | Insumo: FILTRO COMBUSTIBLE RENAULT - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $75.000,00 | Insumo: ACEITE URSA SUPER PLUS SAE 15W40 1/4 - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $36.500,00 | ... y 1 detalles más.', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 16:15:36', '2025-08-26 16:15:36', '2025-08-26 16:15:36'),
(1135, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-26 17:17:11', '2025-08-26 17:17:11', '2025-08-26 17:17:11'),
(1136, 5, 'Administrador', 'create', 'detalles_factura', 284, 'Detalle añadido a factura FMCR7282 - Insumo: ALINEACION  Y  BALANCEOS LLANTAS - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $170,900.00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 17:18:51', '2025-08-26 17:18:51', '2025-08-26 17:18:51'),
(1137, 5, 'Administrador', 'update', 'facturas', 61, 'Actualización del total de factura FMCR7282 - Nuevo total: $203,371.00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 17:18:51', '2025-08-26 17:18:51', '2025-08-26 17:18:51'),
(1138, 5, 'Administrador', 'create', 'detalles_factura', 285, 'Detalle añadido a factura FMCR7282 - Insumo: LAVADO MICRO BUS CON SHAMPOO - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $50,500.00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 17:19:42', '2025-08-26 17:19:42', '2025-08-26 17:19:42'),
(1139, 5, 'Administrador', 'update', 'facturas', 61, 'Actualización del total de factura FMCR7282 - Nuevo total: $263,466.00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 17:19:42', '2025-08-26 17:19:42', '2025-08-26 17:19:42'),
(1140, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-26 17:32:25', '2025-08-26 17:32:25', '2025-08-26 17:32:25'),
(1141, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-26 17:32:44', '2025-08-26 17:32:44', '2025-08-26 17:32:44'),
(1142, 5, 'Administrador', 'export', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los datos del dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-26 17:37:33', '2025-08-26 17:37:33', '2025-08-26 17:37:33'),
(1143, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-26 17:39:41', '2025-08-26 17:39:41', '2025-08-26 17:39:41'),
(1144, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-26 18:04:16', '2025-08-26 18:04:16', '2025-08-26 18:04:16'),
(1145, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-26 18:48:03', '2025-08-26 18:48:03', '2025-08-26 18:48:03'),
(1146, 5, 'Administrador', 'create', 'facturas', 63, 'Factura creada: FMCR7268 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $38.500,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 19:02:41', '2025-08-26 19:02:41', '2025-08-26 19:02:41'),
(1147, 5, 'Administrador', 'create', 'detalles_factura', 286, 'Detalle añadido a factura FMCR7268 - Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 288', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 19:02:41', '2025-08-26 19:02:41', '2025-08-26 19:02:41'),
(1148, 5, 'Administrador', 'create', 'detalles_factura', 287, 'Detalle añadido a factura FMCR7268 - Insumo: ASPIRADA DE CORTESIA - Vehículo: ONL 288', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 19:02:41', '2025-08-26 19:02:41', '2025-08-26 19:02:41'),
(1149, 5, 'Administrador', 'details', 'facturas', 63, 'Detalles de factura FMCR7268: Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 288 - Cantidad: 1.00 - Total: $38.500,00 | Insumo: ASPIRADA DE CORTESIA - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $0,00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-08-26 19:02:41', '2025-08-26 19:02:41', '2025-08-26 19:02:41'),
(1150, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-26 19:07:10', '2025-08-26 19:07:10', '2025-08-26 19:07:10'),
(1151, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-26 19:07:43', '2025-08-26 19:07:43', '2025-08-26 19:07:43'),
(1152, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-26 19:25:38', '2025-08-26 19:25:38', '2025-08-26 19:25:38'),
(1153, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-08-26 19:29:47', '2025-08-26 19:29:47', '2025-08-26 19:29:47'),
(1154, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'xqmQjwVviz8dPzBg0BkncNFsH6uLXAZ6i4VOyQSW', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-08-26 19:29:47', '2025-08-26 19:29:47', '2025-08-26 19:29:47'),
(1155, 12, 'Operador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'oURRbiliAxGgA9XfWaCVuTDFJBYUfUtKoesDu0KZ', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-08-26 22:49:22', '2025-08-26 22:49:22', '2025-08-26 22:49:22'),
(1156, 12, 'Operador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'oURRbiliAxGgA9XfWaCVuTDFJBYUfUtKoesDu0KZ', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-08-26 22:49:22', '2025-08-26 22:49:22', '2025-08-26 22:49:22'),
(1157, 12, 'Operador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-08-27 00:18:07', '2025-08-27 00:18:07', '2025-08-27 00:18:07'),
(1158, 12, 'Operador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-08-27 00:18:09', '2025-08-27 00:18:09', '2025-08-27 00:18:09'),
(1159, 12, 'Operador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-08-27 00:18:11', '2025-08-27 00:18:11', '2025-08-27 00:18:11'),
(1160, 12, 'Operador', 'view', 'eventos_vehiculares', 8, 'Usuario consultó detalles de evento vehicular', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-08-27 00:18:36', '2025-08-27 00:18:36', '2025-08-27 00:18:36'),
(1161, 12, 'Operador', 'view', 'eventos_vehiculares', 21, 'Usuario consultó detalles de evento vehicular', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-08-27 00:21:03', '2025-08-27 00:21:03', '2025-08-27 00:21:03'),
(1162, 12, 'Operador', 'view', 'eventos_vehiculares', 18, 'Usuario consultó detalles de evento vehicular', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-08-27 00:21:43', '2025-08-27 00:21:43', '2025-08-27 00:21:43'),
(1163, 12, 'Operador', 'view', 'eventos_vehiculares', 18, 'Usuario consultó detalles de evento vehicular', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-08-27 00:21:44', '2025-08-27 00:21:44', '2025-08-27 00:21:44'),
(1164, 12, 'Operador', 'view', 'eventos_vehiculares', 18, 'Usuario consultó detalles de evento vehicular', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-08-27 00:21:45', '2025-08-27 00:21:45', '2025-08-27 00:21:45'),
(1165, 12, 'Operador', 'view', 'eventos_vehiculares', 18, 'Usuario consultó detalles de evento vehicular', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'view_details', 0, NULL, '2025-08-27 00:21:45', '2025-08-27 00:21:45', '2025-08-27 00:21:45'),
(1166, 12, 'Operador', 'export', 'consultas', NULL, 'Usuario Rafael Manquillo Perez exportó a CSV los resultados de la consulta de facturas', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Consultas', NULL, 0, NULL, '2025-08-27 00:30:15', '2025-08-27 00:30:15', '2025-08-27 00:30:15'),
(1167, 12, 'Operador', 'view', 'dashboard-consultas', NULL, 'Usuario Rafael Manquillo Perez consultó el dashboard de insumos por vehículo', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-27 00:30:35', '2025-08-27 00:30:35', '2025-08-27 00:30:35'),
(1168, 12, 'Operador', 'view', 'dashboard-consultas', NULL, 'Usuario Rafael Manquillo Perez consultó el dashboard de insumos por vehículo', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-27 00:31:29', '2025-08-27 00:31:29', '2025-08-27 00:31:29'),
(1169, 12, 'Operador', 'view', 'dashboard-consultas', NULL, 'Usuario Rafael Manquillo Perez consultó el dashboard de insumos por vehículo', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-27 00:33:19', '2025-08-27 00:33:19', '2025-08-27 00:33:19'),
(1170, 12, 'Operador', 'view', 'dashboard-consultas', NULL, 'Usuario Rafael Manquillo Perez consultó el dashboard de insumos por vehículo', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-27 00:33:51', '2025-08-27 00:33:51', '2025-08-27 00:33:51'),
(1171, 12, 'Operador', 'view', 'dashboard-consultas', NULL, 'Usuario Rafael Manquillo Perez consultó el dashboard de insumos por vehículo', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-27 00:34:45', '2025-08-27 00:34:45', '2025-08-27 00:34:45'),
(1172, 12, 'Operador', 'view', 'dashboard-consultas', NULL, 'Usuario Rafael Manquillo Perez consultó el dashboard de insumos por vehículo', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'DG4ebWd6pf1zA0N07aEw9BjAYSzNsode5USsC4yD', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-08-27 00:34:45', '2025-08-27 00:34:45', '2025-08-27 00:34:45'),
(1173, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'YQsBgwIA7CZ8tTd6nzbPdE7z3cw4xfWm2rZAG9ub', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-04 15:09:50', '2025-09-04 15:09:50', '2025-09-04 15:09:50'),
(1174, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'YQsBgwIA7CZ8tTd6nzbPdE7z3cw4xfWm2rZAG9ub', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-04 15:09:50', '2025-09-04 15:09:50', '2025-09-04 15:09:50'),
(1175, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '3jkxePx07ev52EPahLV2BD5Z94HYqtyPgLAKdac6', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-09-04 15:12:43', '2025-09-04 15:12:43', '2025-09-04 15:12:43'),
(1176, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '3jkxePx07ev52EPahLV2BD5Z94HYqtyPgLAKdac6', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-09-04 15:12:43', '2025-09-04 15:12:43', '2025-09-04 15:12:43'),
(1177, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'VnyOwfvRF0H9csaEFw57tshI7whJCroxIj5LXbS6', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-04 17:24:00', '2025-09-04 17:24:00', '2025-09-04 17:24:00'),
(1178, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'VnyOwfvRF0H9csaEFw57tshI7whJCroxIj5LXbS6', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-04 17:24:00', '2025-09-04 17:24:00', '2025-09-04 17:24:00'),
(1179, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2k1cy1va3aURZKJvDfiSvzJj537gRvMTayOOdxIh', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-04 17:24:05', '2025-09-04 17:24:05', '2025-09-04 17:24:05'),
(1180, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2k1cy1va3aURZKJvDfiSvzJj537gRvMTayOOdxIh', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-04 17:24:17', '2025-09-04 17:24:17', '2025-09-04 17:24:17'),
(1181, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2k1cy1va3aURZKJvDfiSvzJj537gRvMTayOOdxIh', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-09-04 18:07:37', '2025-09-04 18:07:37', '2025-09-04 18:07:37'),
(1182, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2k1cy1va3aURZKJvDfiSvzJj537gRvMTayOOdxIh', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-09-04 18:07:37', '2025-09-04 18:07:37', '2025-09-04 18:07:37'),
(1183, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'lCp5SJXhkgCRsH4EanmgyBBHdaid1zSlR7mjO7Gv', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-04 19:27:17', '2025-09-04 19:27:17', '2025-09-04 19:27:17'),
(1184, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'lCp5SJXhkgCRsH4EanmgyBBHdaid1zSlR7mjO7Gv', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-04 19:27:17', '2025-09-04 19:27:17', '2025-09-04 19:27:17'),
(1185, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'q6L7EAKOBU8gmYAsUkBTxxb30SUlbSel71zdnzH7', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-04 20:38:17', '2025-09-04 20:38:17', '2025-09-04 20:38:17'),
(1186, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'q6L7EAKOBU8gmYAsUkBTxxb30SUlbSel71zdnzH7', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-04 20:38:17', '2025-09-04 20:38:17', '2025-09-04 20:38:17'),
(1187, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'R4lagUxt9RBceAMwom8evcgGJ2zE6FyNT1KFZ0dx', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-04 20:38:17', '2025-09-04 20:38:17', '2025-09-04 20:38:17'),
(1188, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'R4lagUxt9RBceAMwom8evcgGJ2zE6FyNT1KFZ0dx', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-04 20:38:23', '2025-09-04 20:38:23', '2025-09-04 20:38:23'),
(1189, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'R4lagUxt9RBceAMwom8evcgGJ2zE6FyNT1KFZ0dx', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-04 20:52:14', '2025-09-04 20:52:14', '2025-09-04 20:52:14'),
(1190, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'R4lagUxt9RBceAMwom8evcgGJ2zE6FyNT1KFZ0dx', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-04 20:52:34', '2025-09-04 20:52:34', '2025-09-04 20:52:34'),
(1191, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'R4lagUxt9RBceAMwom8evcgGJ2zE6FyNT1KFZ0dx', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-04 21:26:04', '2025-09-04 21:26:04', '2025-09-04 21:26:04'),
(1192, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'R4lagUxt9RBceAMwom8evcgGJ2zE6FyNT1KFZ0dx', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-04 21:28:11', '2025-09-04 21:28:11', '2025-09-04 21:28:11'),
(1193, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'R4lagUxt9RBceAMwom8evcgGJ2zE6FyNT1KFZ0dx', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-04 21:28:15', '2025-09-04 21:28:15', '2025-09-04 21:28:15'),
(1194, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'R4lagUxt9RBceAMwom8evcgGJ2zE6FyNT1KFZ0dx', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-04 21:28:29', '2025-09-04 21:28:29', '2025-09-04 21:28:29'),
(1195, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'R4lagUxt9RBceAMwom8evcgGJ2zE6FyNT1KFZ0dx', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-04 21:49:47', '2025-09-04 21:49:47', '2025-09-04 21:49:47'),
(1196, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'R4lagUxt9RBceAMwom8evcgGJ2zE6FyNT1KFZ0dx', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-04 21:50:00', '2025-09-04 21:50:00', '2025-09-04 21:50:00'),
(1197, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '3L7uhPDXKLK5DZQZ8K2CuJ6BXPa50kE4BFoxJsQc', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-05 12:05:21', '2025-09-05 12:05:21', '2025-09-05 12:05:21'),
(1198, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '3L7uhPDXKLK5DZQZ8K2CuJ6BXPa50kE4BFoxJsQc', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-05 12:05:21', '2025-09-05 12:05:21', '2025-09-05 12:05:21'),
(1199, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'TsNG10nNszkkHiiK1LPy9LORNLCuwTvoCYXbWI8q', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-05 12:30:45', '2025-09-05 12:30:45', '2025-09-05 12:30:45'),
(1200, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'TsNG10nNszkkHiiK1LPy9LORNLCuwTvoCYXbWI8q', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-05 12:31:00', '2025-09-05 12:31:00', '2025-09-05 12:31:00'),
(1201, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'TsNG10nNszkkHiiK1LPy9LORNLCuwTvoCYXbWI8q', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-05 12:31:24', '2025-09-05 12:31:24', '2025-09-05 12:31:24'),
(1202, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'TsNG10nNszkkHiiK1LPy9LORNLCuwTvoCYXbWI8q', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-05 12:33:17', '2025-09-05 12:33:17', '2025-09-05 12:33:17'),
(1203, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'TsNG10nNszkkHiiK1LPy9LORNLCuwTvoCYXbWI8q', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-05 12:33:31', '2025-09-05 12:33:31', '2025-09-05 12:33:31'),
(1204, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'TsNG10nNszkkHiiK1LPy9LORNLCuwTvoCYXbWI8q', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-05 12:34:47', '2025-09-05 12:34:47', '2025-09-05 12:34:47'),
(1205, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'TsNG10nNszkkHiiK1LPy9LORNLCuwTvoCYXbWI8q', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-05 12:35:02', '2025-09-05 12:35:02', '2025-09-05 12:35:02'),
(1206, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'TsNG10nNszkkHiiK1LPy9LORNLCuwTvoCYXbWI8q', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-05 12:35:35', '2025-09-05 12:35:35', '2025-09-05 12:35:35'),
(1207, 5, NULL, 'failed_login', 'auth', NULL, 'Intento de inicio de sesión fallido para: carjavalosistem@gmail.com', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'pMppjyJhs4633uJvz7uR8BwS9Ycg1O5YAca1HRmQ', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'failed', NULL, 'Autenticación', 'failed_login_attempt', 0, NULL, '2025-09-08 15:09:04', '2025-09-08 15:09:04', '2025-09-08 15:09:04'),
(1208, 5, NULL, 'failed_login', 'auth', NULL, 'Intento de inicio de sesión fallido para: carjavalosistem@gmail.com', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'pMppjyJhs4633uJvz7uR8BwS9Ycg1O5YAca1HRmQ', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'failed', NULL, 'Autenticación', 'failed_login_attempt', 0, NULL, '2025-09-08 15:09:04', '2025-09-08 15:09:04', '2025-09-08 15:09:04'),
(1209, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '7HYyfL8TuHVfqmoEx6YXNDc9K25IbI3UOh1H7pns', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-08 15:09:11', '2025-09-08 15:09:11', '2025-09-08 15:09:11');
INSERT INTO `activity_logs` (`id`, `user_id`, `role_name`, `action_type`, `entity_type`, `entity_id`, `details`, `ip_address`, `user_agent`, `session_id`, `device_type`, `browser`, `platform`, `location`, `request_data`, `status`, `duration_ms`, `module`, `sub_action`, `is_suspicious`, `risk_factors`, `action_time`, `created_at`, `updated_at`) VALUES
(1210, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '7HYyfL8TuHVfqmoEx6YXNDc9K25IbI3UOh1H7pns', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-08 15:09:11', '2025-09-08 15:09:11', '2025-09-08 15:09:11'),
(1211, 5, 'Administrador', 'create', 'carga_combustible', NULL, 'Carga masiva de combustible: 133 registros procesados exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'T9T6scsVZhGg3Fuv5WqVoyXfbCRknVmftQUvbiMS', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Carga_combustible', NULL, 0, NULL, '2025-09-08 15:21:42', '2025-09-08 15:21:42', '2025-09-08 15:21:42'),
(1212, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'T9T6scsVZhGg3Fuv5WqVoyXfbCRknVmftQUvbiMS', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-09-08 15:58:21', '2025-09-08 15:58:21', '2025-09-08 15:58:21'),
(1213, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'T9T6scsVZhGg3Fuv5WqVoyXfbCRknVmftQUvbiMS', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-09-08 15:58:21', '2025-09-08 15:58:21', '2025-09-08 15:58:21'),
(1214, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'sCxDlrK2oBXSZp7zb2JQyvpvFYGWL2zQvvq2kPyk', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-08 15:58:35', '2025-09-08 15:58:35', '2025-09-08 15:58:35'),
(1215, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'sCxDlrK2oBXSZp7zb2JQyvpvFYGWL2zQvvq2kPyk', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-08 15:58:35', '2025-09-08 15:58:35', '2025-09-08 15:58:35'),
(1216, 5, 'Administrador', 'create', 'carga_combustible', NULL, 'Carga masiva de combustible: 123 registros procesados exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Carga_combustible', NULL, 0, NULL, '2025-09-08 19:16:58', '2025-09-08 19:16:58', '2025-09-08 19:16:58'),
(1217, 5, 'Administrador', 'create', 'carga_combustible', NULL, 'Carga masiva de combustible: 133 registros procesados exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Carga_combustible', NULL, 0, NULL, '2025-09-08 19:17:43', '2025-09-08 19:17:43', '2025-09-08 19:17:43'),
(1218, 5, 'Administrador', 'create', 'carga_combustible', NULL, 'Carga masiva de combustible: 148 registros procesados exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Carga_combustible', NULL, 0, NULL, '2025-09-08 19:18:21', '2025-09-08 19:18:21', '2025-09-08 19:18:21'),
(1219, 5, 'Administrador', 'create', 'carga_combustible', NULL, 'Carga masiva de combustible: 130 registros procesados exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Carga_combustible', NULL, 0, NULL, '2025-09-08 20:01:44', '2025-09-08 20:01:44', '2025-09-08 20:01:44'),
(1220, 5, 'Administrador', 'create', 'carga_combustible', NULL, 'Carga masiva de combustible: 148 registros procesados exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Carga_combustible', NULL, 0, NULL, '2025-09-08 20:34:57', '2025-09-08 20:34:57', '2025-09-08 20:34:57'),
(1221, 5, 'Administrador', 'create', 'carga_combustible', NULL, 'Carga masiva de combustible: 133 registros procesados exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Carga_combustible', NULL, 0, NULL, '2025-09-08 20:38:54', '2025-09-08 20:38:54', '2025-09-08 20:38:54'),
(1222, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-08 20:40:11', '2025-09-08 20:40:11', '2025-09-08 20:40:11'),
(1223, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-08 20:41:02', '2025-09-08 20:41:02', '2025-09-08 20:41:02');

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
-- Estructura de tabla para la tabla `cajas`
--

CREATE TABLE `cajas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `estado` enum('activa','inactiva') NOT NULL DEFAULT 'activa',
  `asesor_activo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `session_id` varchar(255) DEFAULT NULL,
  `fecha_asignacion` timestamp NULL DEFAULT NULL,
  `ip_asesor` varchar(45) DEFAULT NULL,
  `ubicacion` varchar(255) DEFAULT NULL,
  `numero_caja` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(8, 'FMCR6635', '13054', 'ONI 917', 1.000, 963900.000, 963900.000, 1190000.000, 226100.000, '2025-05-19 23:03:09', '2025-05-19 23:03:09'),
(9, 'FMCR6635', '70319', 'ONI 917', 1.000, 2073600.000, 2073600.000, 2560000.000, 486400.000, '2025-05-19 23:03:09', '2025-05-19 23:03:09'),
(10, 'FMCR6635', '7415', 'ONI 917', 1.000, 332100.000, 332100.000, 410000.000, 77900.000, '2025-05-19 23:03:09', '2025-05-19 23:03:09'),
(11, 'FMCR6635', '70239', 'ONI 917', 1.000, 178200.000, 178200.000, 220000.000, 41800.000, '2025-05-19 23:03:09', '2025-05-19 23:03:09'),
(12, 'FMCR6635', '7181', 'ONI 917', 2.000, 4050.000, 8100.000, 10000.000, 1900.000, '2025-05-19 23:03:09', '2025-05-19 23:03:09'),
(13, 'FMCR6635', '1015', 'ONI 917', 3.000, 38900.000, 116700.000, 116700.000, 0.000, '2025-05-19 23:03:09', '2025-05-19 23:03:09'),
(14, 'FMCR6635', '1092', 'ONI 917', 1.000, 16000.000, 16000.000, 16000.000, 0.000, '2025-05-19 23:03:09', '2025-05-19 23:03:09'),
(15, 'FMCR6635', '70110', 'ONI 917', 1.000, 134946.000, 134946.000, 166600.000, 31654.000, '2025-05-19 23:03:09', '2025-05-19 23:03:09'),
(16, 'FMCR6635', '70212', 'ONI 917', 1.000, 97200.000, 97200.000, 120000.000, 22800.000, '2025-05-19 23:03:09', '2025-05-19 23:03:09'),
(17, 'FMCR6635', '1022', 'ONI 917', 1.000, 51000.000, 51000.000, 51000.000, 0.000, '2025-05-19 23:03:09', '2025-05-19 23:03:09'),
(18, 'FMCR6635', '14019', 'ONI 917', 1.000, 58320.000, 58320.000, 72000.000, 13680.000, '2025-05-19 23:03:09', '2025-05-19 23:03:09'),
(19, 'FMCR6635', '14010', 'ONI 917', 1.000, 32400.000, 32400.000, 40000.000, 7600.000, '2025-05-19 23:03:09', '2025-05-19 23:03:09'),
(20, 'FMCR6635', '14049', 'ONI 917', 1.000, 40905.000, 40905.000, 50500.000, 9595.000, '2025-05-19 23:03:09', '2025-05-19 23:03:09'),
(21, 'FMCR6637', '1020', 'ONL 340', 2.000, 138000.000, 276000.000, 276000.000, 0.000, '2025-05-20 00:44:12', '2025-05-20 00:44:12'),
(22, 'FMCR6637', '76196', 'ONL 340', 1.000, 27459.000, 27459.000, 33900.000, 6441.000, '2025-05-20 00:44:12', '2025-05-20 00:44:12'),
(23, 'FMCR6637', '76199', 'ONL 340', 1.000, 59130.000, 59130.000, 73000.000, 13870.000, '2025-05-20 00:44:12', '2025-05-20 00:44:12'),
(24, 'FMCR6637', '75321', 'ONL 340', 1.000, 46008.000, 46008.000, 56800.000, 10792.000, '2025-05-20 00:44:12', '2025-05-20 00:44:12'),
(25, 'FMCR6637', '1048', 'ONL 340', 2.000, 172000.000, 344000.000, 344000.000, 0.000, '2025-05-20 00:44:12', '2025-05-20 00:44:12'),
(26, 'FMCR6637', '76196', 'ONL 340', 1.000, 27459.000, 27459.000, 33900.000, 6441.000, '2025-05-20 00:44:12', '2025-05-20 00:44:12'),
(27, 'FMCR6637', '75321', 'ONL 340', 1.000, 46008.000, 46008.000, 56800.000, 10792.000, '2025-05-20 00:44:13', '2025-05-20 00:44:13'),
(28, 'FMCR6637', '76199', 'ONL 340', 1.000, 59130.000, 59130.000, 73000.000, 13870.000, '2025-05-20 00:44:13', '2025-05-20 00:44:13'),
(29, 'FMCR6637', '15018', 'ONL 340', 2.000, 13689.000, 27378.000, 33800.000, 6422.000, '2025-05-20 00:44:13', '2025-05-20 00:44:13'),
(30, 'FMCR6637', '14020', 'ONL 340', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-05-20 00:44:13', '2025-05-20 00:44:13'),
(31, 'FMCR6637', '10006', 'ONL 340', 1.000, 138429.000, 138429.000, 170900.000, 32471.000, '2025-05-20 00:44:13', '2025-05-20 00:44:13'),
(32, 'FMCR6637', '13023', 'ONL 340', 1.000, 115668.000, 115668.000, 142800.000, 27132.000, '2025-05-20 00:44:13', '2025-05-20 00:44:13'),
(33, 'FMCR6637', '13023', 'ONL 340', 1.000, 217890.000, 217890.000, 269000.000, 51110.000, '2025-05-20 00:44:13', '2025-05-20 00:44:13'),
(34, 'FMCR6637', '7009', 'ONL 340', 1.000, 32400.000, 32400.000, 40000.000, 7600.000, '2025-05-20 00:44:13', '2025-05-20 00:44:13'),
(35, 'FMCR6637', '7053', 'ONL 340', 3.000, 2430.000, 7290.000, 9000.000, 1710.000, '2025-05-20 00:44:13', '2025-05-20 00:44:13'),
(36, 'FMCR6637', '12001', 'ONL 340', 1.000, 8100.000, 8100.000, 10000.000, 1900.000, '2025-05-20 00:44:13', '2025-05-20 00:44:13'),
(37, 'FMCR6637', '4118', 'ONL 340', 4.000, 696600.000, 2786400.000, 3440000.000, 653600.000, '2025-05-20 00:44:13', '2025-05-20 00:44:13'),
(38, 'FMCR6637', '6138', 'ONL 340', 4.000, 12555.000, 50220.000, 62000.000, 11780.000, '2025-05-20 00:44:13', '2025-05-20 00:44:13'),
(39, 'FMCR6637', '7150', 'ONL 340', 1.000, 72090.000, 72090.000, 89000.000, 16910.000, '2025-05-20 00:44:13', '2025-05-20 00:44:13'),
(40, 'FMCR6637', '7215', 'ONL 340', 1.000, 291600.000, 291600.000, 360000.000, 68400.000, '2025-05-20 00:44:13', '2025-05-20 00:44:13'),
(41, 'FMCR6632', '7130', 'OJZ 750', 1.000, 891000.000, 891000.000, 1100000.000, 209000.000, '2025-05-20 02:56:56', '2025-05-20 02:56:56'),
(42, 'FMCR6632', '1107', 'OJZ 750', 9.247, 3750.000, 34676.250, 34676.250, 0.000, '2025-05-20 02:56:56', '2025-05-20 02:56:56'),
(43, 'FMCR6631', '14007', 'ONL 288', 1.000, 31185.000, 31185.000, 38500.000, 7315.000, '2025-05-20 04:37:06', '2025-05-20 04:37:06'),
(44, 'FMCR6631', '14007', 'ONL 288', 1.000, 31185.000, 31185.000, 38500.000, 7315.000, '2025-05-20 04:37:06', '2025-05-20 04:37:06'),
(45, 'FMCR6633', '1034', 'OKZ 122', 3.000, 61000.000, 183000.000, 183000.000, 0.000, '2025-05-20 04:47:08', '2025-05-20 04:47:08'),
(46, 'FMCR6633', '2109', 'OKZ 122', 1.000, 21708.000, 21708.000, 26800.000, 5092.000, '2025-05-20 04:47:08', '2025-05-20 04:47:08'),
(47, 'FMCR6633', '15003', 'OKZ 122', 1.000, 22680.000, 22680.000, 28000.000, 5320.000, '2025-05-20 04:47:08', '2025-05-20 04:47:08'),
(48, 'FMCR6633', '70175', 'OKZ 122', 1.000, 29889.000, 29889.000, 36900.000, 7011.000, '2025-05-20 04:47:08', '2025-05-20 04:47:08'),
(49, 'FMCR6630', '15003', 'ONK 140', 1.000, 19058.822, 19058.822, 23529.410, 4470.588, '2025-05-20 05:01:20', '2025-05-20 05:01:20'),
(50, 'FMCR6629', '1034', 'OKZ 123', 3.000, 61000.000, 183000.000, 183000.000, 0.000, '2025-05-20 06:32:52', '2025-05-20 06:32:52'),
(51, 'FMCR6629', '2109', 'OKZ 123', 1.000, 21708.000, 21708.000, 26800.000, 5092.000, '2025-05-20 06:32:52', '2025-05-20 06:32:52'),
(52, 'FMCR6629', '15003', 'OKZ 123', 1.000, 22680.000, 22680.000, 28000.000, 5320.000, '2025-05-20 06:32:52', '2025-05-20 06:32:52'),
(53, 'FMCR6628', '15003', 'OKZ 125', 1.000, 19058.822, 19058.822, 23529.410, 4470.588, '2025-05-20 06:36:26', '2025-05-20 06:36:26'),
(54, 'FMCR6626', '13055', 'ONK 436', 1.000, 191160.000, 191160.000, 236000.000, 44840.000, '2025-05-20 08:04:31', '2025-05-20 08:04:31'),
(55, 'FMCR6626', '72214', 'ONK 436', 1.000, 77112.000, 77112.000, 95200.000, 18088.000, '2025-05-20 08:04:31', '2025-05-20 08:04:31'),
(56, 'FMCR6626', '3397', 'ONK 436', 4.000, 170100.000, 680400.000, 840000.000, 159600.000, '2025-05-20 08:04:31', '2025-05-20 08:04:31'),
(57, 'FMCR6626', '6076', 'ONK 436', 4.000, 12555.000, 50220.000, 62000.000, 11780.000, '2025-05-20 08:04:31', '2025-05-20 08:04:31'),
(58, 'FMCR6626', '70082', 'ONK 436', 2.000, 72900.000, 145800.000, 180000.000, 34200.000, '2025-05-20 08:04:31', '2025-05-20 08:04:31'),
(59, 'FMCR6626', '70140', 'ONK 436', 1.000, 194400.000, 194400.000, 240000.000, 45600.000, '2025-05-20 08:04:31', '2025-05-20 08:04:31'),
(60, 'FMCR6626', '6202', 'ONK 436', 1.000, 63909.000, 63909.000, 78900.000, 14991.000, '2025-05-20 08:04:31', '2025-05-20 08:04:31'),
(61, 'FMCR6626', '7118', 'ONK 436', 1.000, 121500.000, 121500.000, 150000.000, 28500.000, '2025-05-20 08:04:31', '2025-05-20 08:04:31'),
(62, 'FMCR6626', '6064', 'ONK 436', 1.000, 9315.000, 9315.000, 11500.000, 2185.000, '2025-05-20 08:04:31', '2025-05-20 08:04:31'),
(63, 'FMCR6626', '14020', 'ONK 436', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-05-20 08:04:31', '2025-05-20 08:04:31'),
(64, 'FMCR6626', '10006', 'ONK 436', 1.000, 138429.000, 138429.000, 170900.000, 32471.000, '2025-05-20 08:04:31', '2025-05-20 08:04:31'),
(65, 'FMCR6625', '14019', 'ONK 063', 1.000, 58320.000, 58320.000, 72000.000, 13680.000, '2025-05-20 08:15:28', '2025-05-20 08:15:28'),
(66, 'FMCR6625', '7318', 'ONK 063', 1.000, 283500.000, 283500.000, 350000.000, 66500.000, '2025-05-20 08:15:28', '2025-05-20 08:15:28'),
(67, 'FMCR6625', '7102', 'ONK 063', 1.000, 161919.000, 161919.000, 199900.000, 37981.000, '2025-05-20 08:15:28', '2025-05-20 08:15:28'),
(68, 'FMCR6154', '6202', 'ONL 288', 1.000, 62289.000, 62289.000, 76900.000, 14611.000, '2025-05-20 22:47:19', '2025-05-20 22:47:19'),
(69, 'FMCR6154', '78361', 'ONL 288', 1.000, 21708.000, 21708.000, 26800.000, 5092.000, '2025-05-20 22:47:19', '2025-05-20 22:47:19'),
(70, 'FMCR6154', '78699', 'ONL 288', 1.000, 21789.000, 21789.000, 26900.000, 5111.000, '2025-05-20 22:47:20', '2025-05-20 22:47:20'),
(71, 'FMCR6154', '76201', 'ONL 288', 1.000, 34749.000, 34749.000, 42900.000, 8151.000, '2025-05-20 22:47:20', '2025-05-20 22:47:20'),
(72, 'FMCR6154', '76185', 'ONL 288', 1.000, 315900.000, 315900.000, 390000.000, 74100.000, '2025-05-20 22:47:20', '2025-05-20 22:47:20'),
(73, 'FMCR6154', '6064', 'ONL 288', 1.000, 9315.000, 9315.000, 11500.000, 2185.000, '2025-05-20 22:47:20', '2025-05-20 22:47:20'),
(74, 'FMCR6154', '2266', 'ONL 288', 1.000, 42849.000, 42849.000, 52900.000, 10051.000, '2025-05-20 23:13:23', '2025-05-20 23:13:23'),
(75, 'FMCR6154', '2266', 'ONL 288', 1.000, 118989.000, 118989.000, 146900.000, 27911.000, '2025-05-20 23:14:28', '2025-05-20 23:14:28'),
(76, 'FMCR6154', '2165', 'ONL 288', 1.000, 40338.000, 40338.000, 49800.000, 9462.000, '2025-05-20 23:15:04', '2025-05-20 23:15:04'),
(77, 'FMCR6154', '2047', 'ONL 288', 1.000, 22599.000, 22599.000, 27900.000, 5301.000, '2025-05-20 23:15:38', '2025-05-20 23:15:38'),
(78, 'FMCR6154', '2662', 'ONL 288', 1.000, 48519.000, 48519.000, 59900.000, 11381.000, '2025-05-20 23:19:57', '2025-05-21 01:25:37'),
(79, 'FMCR6154', '2243', 'ONL 288', 1.000, 29079.000, 29079.000, 35900.000, 6821.000, '2025-05-20 23:21:17', '2025-05-20 23:21:17'),
(80, 'FMCR6154', '7319', 'ONL 288', 1.000, 745200.000, 745200.000, 920000.000, 174800.000, '2025-05-20 23:21:49', '2025-05-20 23:21:49'),
(81, 'FMCR6154', '6065', 'ONL 288', 1.000, 80000.000, 80000.000, 80000.000, 0.000, '2025-05-20 23:22:18', '2025-05-20 23:22:18'),
(82, 'FMCR6154', '6091', 'ONL 288', 1.000, 40500.000, 40500.000, 50000.000, 9500.000, '2025-05-20 23:23:55', '2025-05-20 23:23:55'),
(83, 'FMCR6154', '1099', 'ONL 288', 1.000, 52000.000, 52000.000, 52000.000, 0.000, '2025-05-20 23:24:28', '2025-05-20 23:24:28'),
(84, 'FMCR6154', '9054', 'ONL 288', 1.000, 388800.000, 388800.000, 480000.000, 91200.000, '2025-05-20 23:24:58', '2025-05-20 23:24:58'),
(85, 'FMCR6154', '76196', 'ONL 288', 1.000, 27459.000, 27459.000, 33900.000, 6441.000, '2025-05-20 23:49:54', '2025-05-20 23:49:54'),
(86, 'FMCR6154', '75321', 'ONL 288', 1.000, 50949.000, 50949.000, 62900.000, 11951.000, '2025-05-21 00:53:12', '2025-05-21 00:53:35'),
(87, 'FMCR6154', '70121', 'ONL 288', 1.000, 255150.000, 255150.000, 315000.000, 59850.000, '2025-05-21 01:28:11', '2025-05-21 01:28:11'),
(88, 'FMCR6155', '1014', 'IHQ 991', 1.000, 134000.000, 134000.000, 134000.000, 0.000, '2025-05-21 01:57:51', '2025-05-21 01:57:51'),
(89, 'FMCR6155', '1020', 'IHQ 991', 1.000, 138000.000, 138000.000, 138000.000, 0.000, '2025-05-21 01:57:51', '2025-05-21 01:57:51'),
(90, 'FMCR6155', '1019', 'IHQ 991', 4.000, 36500.000, 146000.000, 146000.000, 0.000, '2025-05-21 01:57:51', '2025-05-21 01:57:51'),
(91, 'FMCR6155', '1020', 'IHQ 991', 2.000, 138000.000, 276000.000, 276000.000, 0.000, '2025-05-21 01:57:51', '2025-05-21 01:57:51'),
(92, 'FMCR6155', '1007', 'IHQ 991', 4.000, 34500.000, 138000.000, 138000.000, 0.000, '2025-05-21 01:57:51', '2025-05-21 01:57:51'),
(93, 'FMCR6155', '1093', 'IHQ 991', 2.000, 70000.000, 140000.000, 140000.000, 0.000, '2025-05-21 01:57:51', '2025-05-21 01:57:51'),
(94, 'FMCR6155', '1049', 'IHQ 991', 4.000, 43000.000, 172000.000, 172000.000, 0.000, '2025-05-21 01:57:51', '2025-05-21 01:57:51'),
(95, 'FMCR6155', '1022', 'IHQ 991', 2.000, 51000.000, 102000.000, 102000.000, 0.000, '2025-05-21 01:57:51', '2025-05-21 01:57:51'),
(96, 'FMCR6155', '12002', 'IHQ 991', 1.000, 3240.000, 3240.000, 4000.000, 760.000, '2025-05-21 01:57:51', '2025-05-21 01:57:51'),
(97, 'FMCR6155', '1048', 'IHQ 991', 1.000, 172000.000, 172000.000, 172000.000, 0.000, '2025-05-21 01:57:51', '2025-05-21 01:57:51'),
(99, 'FMCR6156', '14006', 'OKZ 122', 1.000, 72495.000, 72495.000, 89500.000, 17005.000, '2025-05-21 23:14:15', '2025-05-21 23:14:15'),
(100, 'FMCR6156', '14049', 'OKZ 122', 1.000, 40905.000, 40905.000, 50500.000, 9595.000, '2025-05-21 23:14:15', '2025-05-21 23:14:15'),
(101, 'FMCR6156', '15003', 'OKZ 122', 1.000, 22680.000, 22680.000, 28000.000, 5320.000, '2025-05-21 23:14:15', '2025-05-21 23:14:15'),
(102, 'FMCR6156', '7352', 'OKZ 122', 1.000, 307800.000, 307800.000, 380000.000, 72200.000, '2025-05-21 23:14:15', '2025-05-21 23:14:15'),
(103, 'FMCR6156', '13023', 'OKZ 122', 1.000, 106029.000, 106029.000, 130900.000, 24871.000, '2025-05-21 23:14:15', '2025-05-21 23:14:15'),
(104, 'FMCR6156', '13058', 'OKZ 122', 1.000, 486000.000, 486000.000, 600000.000, 114000.000, '2025-05-21 23:14:15', '2025-05-21 23:14:15'),
(105, 'FMCR6156', '7215', 'OKZ 122', 1.000, 145800.000, 145800.000, 180000.000, 34200.000, '2025-05-21 23:14:15', '2025-05-21 23:14:15'),
(106, 'FMCR6156', '701101', 'OKZ 122', 1.000, 623700.000, 623700.000, 770000.000, 146300.000, '2025-05-21 23:14:15', '2025-05-21 23:14:15'),
(107, 'FMCR6156', '7317', 'OKZ 122', 1.000, 190350.000, 190350.000, 235000.000, 44650.000, '2025-05-21 23:14:15', '2025-05-21 23:14:15'),
(108, 'FMCR6156', '7111', 'OKZ 122', 1.000, 140454.000, 140454.000, 173400.000, 32946.000, '2025-05-21 23:14:15', '2025-05-21 23:14:15'),
(109, 'FMCR6627', '14007', 'ONL 031', 1.000, 31185.000, 31185.000, 38500.000, 7315.000, '2025-05-22 23:26:51', '2025-05-22 23:26:51'),
(110, 'FMCR6639', '1004', 'PLANTAHO', 1.000, 33500.000, 33500.000, 33500.000, 0.000, '2025-05-22 23:44:15', '2025-05-22 23:44:15'),
(111, 'FMCR6639', '9015', 'PLANTAHO', 2.000, 1296000.000, 2592000.000, 3200000.000, 608000.000, '2025-05-22 23:44:15', '2025-05-22 23:44:15'),
(112, 'FMCR6638', '13028', 'ONL 115', 1.000, 125307.000, 125307.000, 154700.000, 29393.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(113, 'FMCR6638', '7425', 'ONL 115', 1.000, 113400.000, 113400.000, 140000.000, 26600.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(114, 'FMCR6638', '7605', 'ONL 115', 1.000, 32400.000, 32400.000, 40000.000, 7600.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(115, 'FMCR6638', '70244', 'ONL 115', 1.000, 121500.000, 121500.000, 150000.000, 28500.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(116, 'FMCR6638', '70078', 'ONL 115', 1.000, 32400.000, 32400.000, 40000.000, 7600.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(117, 'FMCR6638', '701101', 'ONL 115', 1.000, 97200.000, 97200.000, 120000.000, 22800.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(118, 'FMCR6638', '14020', 'ONL 115', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(119, 'FMCR6638', '1020', 'ONL 115', 2.000, 138000.000, 276000.000, 276000.000, 0.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(120, 'FMCR6638', '2415', 'ONL 115', 1.000, 45360.000, 45360.000, 56000.000, 10640.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(121, 'FMCR6638', '2403', 'ONL 115', 1.000, 56619.000, 56619.000, 69900.000, 13281.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(122, 'FMCR6638', '2416', 'ONL 115', 1.000, 32319.000, 32319.000, 39900.000, 7581.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(123, 'FMCR6638', '15003', 'ONL 115', 1.000, 22680.000, 22680.000, 28000.000, 5320.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(124, 'FMCR6638', '14020', 'ONL 115', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(125, 'FMCR6638', '7150', 'ONL 115', 1.000, 72090.000, 72090.000, 89000.000, 16910.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(126, 'FMCR6638', '70158', 'ONL 115', 1.000, 2430.000, 2430.000, 3000.000, 570.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(127, 'FMCR6638', '70040', 'ONL 115', 1.000, 234900.000, 234900.000, 290000.000, 55100.000, '2025-05-23 00:47:51', '2025-05-23 00:47:51'),
(128, 'FMCR6634', '1034', 'OKZ 126', 3.000, 61000.000, 183000.000, 183000.000, 0.000, '2025-05-23 02:11:12', '2025-05-23 02:11:12'),
(129, 'FMCR6634', '2109', 'OKZ 126', 1.000, 21708.000, 21708.000, 26800.000, 5092.000, '2025-05-23 02:11:12', '2025-05-23 02:11:12'),
(130, 'FMCR6634', '15003', 'OKZ 126', 1.000, 22680.000, 22680.000, 28000.000, 5320.000, '2025-05-23 02:11:12', '2025-05-23 02:11:12'),
(131, 'FMCR6636', '14006', 'IHQ 991', 1.000, 72495.000, 72495.000, 89500.000, 17005.000, '2025-05-23 17:31:59', '2025-05-23 17:31:59'),
(132, 'FMCR6636', '7236', 'IHQ 991', 1.000, 810000.000, 810000.000, 1000000.000, 190000.000, '2025-05-23 17:31:59', '2025-05-23 17:31:59'),
(133, 'FMCR6636', '14006', 'IHQ 991', 1.000, 72495.000, 72495.000, 89500.000, 17005.000, '2025-05-23 17:31:59', '2025-05-23 17:31:59'),
(134, 'FMCR6636', '7040', 'IHQ 991', 1.000, 291600.000, 291600.000, 360000.000, 68400.000, '2025-05-23 17:31:59', '2025-05-23 17:31:59'),
(135, 'FMCR6636', '6064', 'IHQ 991', 1.000, 9315.000, 9315.000, 11500.000, 2185.000, '2025-05-23 17:31:59', '2025-05-23 17:31:59'),
(136, 'FMCR6636', '70086', 'IHQ 991', 1.000, 178200.000, 178200.000, 220000.000, 41800.000, '2025-05-23 17:31:59', '2025-05-23 17:41:42'),
(139, 'FMCR6847', '2522', 'OKZ 122', 1.000, 40900.000, 33129.000, 40900.000, 7771.000, '2025-06-20 21:25:55', '2025-06-20 21:25:55'),
(140, 'FMCR6847', '6202', 'OKZ 122', 1.000, 78900.000, 63909.000, 78900.000, 14991.000, '2025-06-20 21:25:55', '2025-06-20 21:25:55'),
(141, 'FMCR6844', '76196', 'ONL 340', 1.000, 33900.000, 27459.000, 33900.000, 6441.000, '2025-06-20 21:53:21', '2025-06-20 21:53:21'),
(142, 'FMCR6844', '1020', 'ONL 340', 2.000, 172000.000, 344000.000, 344000.000, 0.000, '2025-06-20 21:53:21', '2025-06-20 21:53:21'),
(143, 'FMCR6844', '2672', 'ONL 340', 1.000, 66900.000, 54189.000, 66900.000, 12711.000, '2025-06-20 21:53:21', '2025-06-20 21:53:21'),
(144, 'FMCR6844', '2428', 'ONL 340', 1.000, 73000.000, 59130.000, 73000.000, 13870.000, '2025-06-20 21:53:21', '2025-06-20 21:53:21'),
(145, 'FMCR6844', '74404', 'ONL 340', 1.000, 900000.000, 729000.000, 900000.000, 171000.000, '2025-06-20 21:53:21', '2025-06-20 21:53:21'),
(146, 'FMCR6844', '70048', 'ONL 340', 1.000, 160000.000, 129600.000, 160000.000, 30400.000, '2025-06-20 21:53:21', '2025-06-20 21:53:21'),
(147, 'FMCR6844', '70015', 'ONL 340', 1.000, 75000.000, 60750.000, 75000.000, 14250.000, '2025-06-20 21:53:21', '2025-06-20 21:53:21'),
(148, 'FMCR6844', '6025', 'ONL 340', 3.000, 15000.000, 36450.000, 45000.000, 8550.000, '2025-06-20 21:53:21', '2025-06-20 21:53:21'),
(149, 'FMCR6837', '2522', 'OKZ 123', 1.000, 40900.000, 33129.000, 40900.000, 7771.000, '2025-06-20 22:10:49', '2025-06-20 22:10:49'),
(150, 'FMCR6837', '1034', 'OKZ 123', 3.000, 61000.000, 183000.000, 183000.000, 0.000, '2025-06-20 22:10:49', '2025-06-20 22:10:49'),
(151, 'FMCR6837', '2109', 'OKZ 123', 1.000, 26800.000, 21708.000, 26800.000, 5092.000, '2025-06-20 22:10:49', '2025-06-20 22:10:49'),
(152, 'FMCR6837', '76256', 'OKZ 123', 1.000, 36900.000, 29889.000, 36900.000, 7011.000, '2025-06-20 22:10:49', '2025-06-20 22:10:49'),
(153, 'FMCR6837', '6202', 'OKZ 123', 1.000, 78900.000, 63909.000, 78900.000, 14991.000, '2025-06-20 22:10:49', '2025-06-20 22:10:49'),
(154, 'FMCR6848', '70024', 'ONL 288', 1.000, 390000.000, 315900.000, 390000.000, 74100.000, '2025-06-20 22:41:02', '2025-06-20 22:41:02'),
(155, 'FMCR6848', '64094', 'ONL 288', 1.000, 360000.000, 291600.000, 360000.000, 68400.000, '2025-06-20 22:41:02', '2025-06-20 22:41:02'),
(156, 'FMCR6848', '78533', 'ONL 288', 1.000, 23000.000, 23000.000, 23000.000, 0.000, '2025-06-20 22:41:02', '2025-06-20 22:41:02'),
(157, 'FMCR6845', '15003', 'ONK 436', 1.000, 28000.000, 22680.000, 28000.000, 5320.000, '2025-06-20 22:45:17', '2025-06-20 22:45:17'),
(158, 'FMCR6845', '78699', 'ONK 436', 1.000, 26900.000, 21789.000, 26900.000, 5111.000, '2025-06-20 22:45:18', '2025-06-20 22:45:18'),
(160, 'FMCR6841', '7261', 'ONL 115', 1.000, 30000.000, 24300.000, 30000.000, 5700.000, '2025-06-21 00:03:19', '2025-06-21 00:03:19'),
(161, 'FMCR6841', '7181', 'ONL 115', 3.000, 5000.000, 12150.000, 15000.000, 2850.000, '2025-06-21 00:03:19', '2025-06-21 00:03:19'),
(162, 'FMCR6841', '70158', 'ONL 115', 1.000, 10000.000, 8100.000, 10000.000, 1900.000, '2025-06-21 00:03:19', '2025-06-21 00:03:19'),
(163, 'FMCR6841', '6075', 'ONL 115', 1.000, 11900.000, 9639.000, 11900.000, 2261.000, '2025-06-21 00:03:19', '2025-06-21 00:03:19'),
(164, 'FMCR6841', '7010', 'ONL 115', 1.000, 25000.000, 20250.000, 25000.000, 4750.000, '2025-06-21 00:03:19', '2025-06-21 00:03:19'),
(165, 'FMCR6841', '75163', 'ONL 115', 2.000, 138000.000, 276000.000, 276000.000, 0.000, '2025-06-21 00:03:19', '2025-06-21 00:03:19'),
(166, 'FMCR6841', '2415', 'ONL 115', 1.000, 56000.000, 45360.000, 56000.000, 10640.000, '2025-06-21 00:03:19', '2025-06-21 00:03:19'),
(167, 'FMCR6841', '2403', 'ONL 115', 1.000, 69900.000, 56619.000, 69900.000, 13281.000, '2025-06-21 00:03:19', '2025-06-21 00:03:19'),
(168, 'FMCR6841', '2416', 'ONL 115', 1.000, 39900.000, 32319.000, 39900.000, 7581.000, '2025-06-21 00:03:19', '2025-06-21 00:03:19'),
(169, 'FMCR6841', '1019', 'ONL 115', 1.000, 36500.000, 36500.000, 36500.000, 0.000, '2025-06-21 00:03:19', '2025-06-21 00:03:19'),
(170, 'FMCR6841', '70196', 'ONL 115', 1.000, 15000.000, 12150.000, 15000.000, 2850.000, '2025-06-21 00:03:19', '2025-06-21 00:03:19'),
(171, 'FMCR6841', '7230', 'ONL 115', 1.000, 1100000.000, 891000.000, 1100000.000, 209000.000, '2025-06-21 00:03:19', '2025-06-21 00:03:19'),
(172, 'FMCR6840', '4147', 'OJZ 692', 4.000, 1119000.000, 3625560.000, 4476000.000, 850440.000, '2025-06-21 00:31:03', '2025-06-21 00:31:03'),
(173, 'FMCR6846', '70158', 'ONI 917', 1.000, 20000.000, 16200.000, 20000.000, 3800.000, '2025-06-21 00:39:18', '2025-06-21 00:39:18'),
(174, 'FMCR6842', '15003', 'OKZ 126', 1.000, 28000.000, 22680.000, 28000.000, 5320.000, '2025-06-21 00:44:44', '2025-06-21 00:44:44'),
(175, 'FMCR6842', '1034', 'OKZ 126', 3.000, 61000.000, 183000.000, 183000.000, 0.000, '2025-06-21 00:44:44', '2025-06-21 00:44:44'),
(176, 'FMCR6842', '2109', 'OKZ 126', 1.000, 26800.000, 21708.000, 26800.000, 5092.000, '2025-06-21 00:44:44', '2025-06-21 00:44:44'),
(177, 'FMCR6842', '2522', 'OKZ 126', 1.000, 40900.000, 33129.000, 40900.000, 7771.000, '2025-06-21 00:44:44', '2025-06-21 00:44:44'),
(178, 'FMCR6842', '2369', 'OKZ 126', 1.000, 36900.000, 29889.000, 36900.000, 7011.000, '2025-06-21 00:44:44', '2025-06-21 00:44:44'),
(179, 'FMCR6842', '6064', 'OKZ 126', 1.000, 11500.000, 9315.000, 11500.000, 2185.000, '2025-06-21 00:44:44', '2025-06-21 00:44:44'),
(180, 'FMCR6849', '13018', 'ONL 115', 1.000, 119000.000, 96390.000, 119000.000, 22610.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(181, 'FMCR6849', '13005', 'ONL 115', 1.000, 166600.000, 134946.000, 166600.000, 31654.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(182, 'FMCR6849', '13014', 'ONL 115', 1.000, 166600.000, 134946.000, 166600.000, 31654.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(183, 'FMCR6849', '10006', 'OJZ 692', 1.000, 170900.000, 138429.000, 170900.000, 32471.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(184, 'FMCR6849', '13014', 'ONK 436', 1.000, 166600.000, 134946.000, 166600.000, 31654.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(185, 'FMCR6849', '12001', 'ONI 917', 1.000, 7000.000, 5670.000, 7000.000, 1330.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(186, 'FMCR6849', '70334', 'ONI 917', 1.000, 170000.000, 137700.000, 170000.000, 32300.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(187, 'FMCR6849', '70129', 'ONI 917', 1.000, 142800.000, 115668.000, 142800.000, 27132.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(188, 'FMCR6849', '14040', 'ONI 917', 1.000, 84500.000, 68445.000, 84500.000, 16055.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(189, 'FMCR6849', '13014', 'OKZ 122', 1.000, 119000.000, 96390.000, 119000.000, 22610.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(190, 'FMCR6849', '13008', 'OJZ 729', 1.000, 238000.000, 192780.000, 238000.000, 45220.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(191, 'FMCR6849', '13024', 'OJZ 729', 1.000, 238000.000, 192780.000, 238000.000, 45220.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(192, 'FMCR6849', '7194', 'OJZ 729', 1.000, 535000.000, 433350.000, 535000.000, 101650.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(193, 'FMCR6849', '7197', 'OJZ 729', 1.000, 535000.000, 433350.000, 535000.000, 101650.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(194, 'FMCR6849', '70059', 'OJZ 729', 1.000, 238000.000, 192780.000, 238000.000, 45220.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(195, 'FMCR6849', '14007', 'OJZ 733', 1.000, 38500.000, 31185.000, 38500.000, 7315.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(196, 'FMCR6849', '14007', 'ONL 288', 1.000, 38500.000, 31185.000, 38500.000, 7315.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(197, 'FMCR6849', '15011', 'ONL 288', 1.000, 76800.000, 62208.000, 76800.000, 14592.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(198, 'FMCR6849', '13023', 'ONL 288', 1.000, 166600.000, 134946.000, 166600.000, 31654.000, '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(199, 'FMCR6992', '1107', 'OJZ 750', 8.463, 3750.000, 0.000, 31736.250, 0.000, '2025-07-15 20:16:04', '2025-07-15 20:18:36'),
(200, 'FMCR7005', '9054', 'OKZ 123', 1.000, 380000.000, 0.000, 380000.000, 0.000, '2025-07-18 18:42:33', '2025-07-18 18:42:33'),
(201, 'FMCR7005', '70550', 'OKZ 123', 1.000, 8000.000, 0.000, 8000.000, 0.000, '2025-07-18 18:42:33', '2025-07-18 18:42:33'),
(202, 'FMCR7005', '2369', 'OKZ 123', 1.000, 36900.000, 0.000, 36900.000, 0.000, '2025-07-18 18:42:33', '2025-07-18 18:42:33'),
(203, 'FMCR7004', '7150', 'ONL 288', 2.000, 70000.000, 0.000, 140000.000, 26600.000, '2025-07-18 18:50:09', '2025-07-18 18:56:49'),
(204, 'FMCR7004', '6075', 'ONL 288', 1.000, 55000.000, 0.000, 55000.000, 10450.000, '2025-07-18 18:50:09', '2025-07-18 18:57:51'),
(205, 'FMCR7004', '6064', 'ONL 288', 1.000, 11500.000, 0.000, 11500.000, 2185.000, '2025-07-18 18:50:09', '2025-07-18 18:58:26'),
(206, 'FMCR7003', '9054', 'OKZ 126', 1.000, 380000.000, 0.000, 380000.000, 0.000, '2025-07-18 18:55:45', '2025-07-18 18:55:45'),
(207, 'FMCR7002', '1014', 'ONK 140', 1.000, 134000.000, 0.000, 134000.000, 0.000, '2025-07-18 21:27:02', '2025-07-18 21:27:02'),
(208, 'FMCR7002', '2116', 'ONK 140', 1.000, 30900.000, 0.000, 30900.000, 0.000, '2025-07-18 21:27:02', '2025-07-18 21:27:02'),
(209, 'FMCR7002', '71004', 'ONK 140', 1.000, 180000.000, 0.000, 180000.000, 0.000, '2025-07-18 21:27:02', '2025-07-18 21:27:02'),
(210, 'FMCR7002', '1013', 'ONK 140', 2.000, 34500.000, 0.000, 69000.000, 0.000, '2025-07-18 21:27:02', '2025-07-18 21:27:02'),
(211, 'FMCR7002', '2172', 'ONK 140', 1.000, 76900.000, 0.000, 76900.000, 0.000, '2025-07-18 21:27:02', '2025-07-18 21:27:02'),
(212, 'FMCR7001', '2369', 'OKZ 124', 1.000, 36900.000, 0.000, 36900.000, 0.000, '2025-07-18 21:32:04', '2025-07-18 21:32:04'),
(213, 'FMCR7000', '6061', 'OTM 020', 1.000, 41900.000, 0.000, 41900.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(214, 'FMCR7000', '1014', 'OTM 020', 1.000, 134000.000, 0.000, 134000.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(215, 'FMCR7000', '2114', 'OTM 020', 1.000, 26800.000, 0.000, 26800.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(216, 'FMCR7000', '70550', 'OTM 020', 1.000, 12000.000, 0.000, 12000.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(217, 'FMCR7000', '6075', 'OTM 020', 1.000, 10000.000, 0.000, 10000.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(218, 'FMCR7000', '7126', 'OTM 020', 1.000, 610000.000, 0.000, 610000.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(219, 'FMCR7000', '7117', 'OTM 020', 2.000, 45000.000, 0.000, 90000.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(220, 'FMCR7000', '2168', 'OTM 020', 1.000, 60900.000, 0.000, 60900.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(221, 'FMCR7000', '9055', 'OTM 020', 1.000, 800000.000, 0.000, 800000.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(222, 'FMCR7000', '2810', 'OTM 020', 1.000, 40900.000, 0.000, 40900.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(223, 'FMCR7000', '70018', 'OTM 020', 1.000, 59900.000, 0.000, 59900.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(224, 'FMCR7000', '70132', 'OTM 020', 1.000, 49000.000, 0.000, 49000.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(225, 'FMCR7000', '6200', 'OTM 020', 1.000, 26900.000, 0.000, 26900.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(226, 'FMCR7000', '70155', 'OTM 020', 1.000, 360000.000, 0.000, 360000.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(227, 'FMCR7000', '70130', 'OTM 020', 4.000, 25000.000, 0.000, 100000.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(228, 'FMCR7000', '6064', 'OTM 020', 1.000, 11500.000, 0.000, 11500.000, 0.000, '2025-07-18 23:25:44', '2025-07-18 23:25:44'),
(229, 'FMCR6997', '1034', 'OKZ 122', 3.000, 61000.000, 0.000, 183000.000, 0.000, '2025-07-18 23:36:53', '2025-07-18 23:36:53'),
(230, 'FMCR6997', '2522', 'OKZ 122', 1.000, 40900.000, 0.000, 40900.000, 0.000, '2025-07-18 23:36:53', '2025-07-18 23:36:53'),
(231, 'FMCR6997', '2109', 'OKZ 122', 1.000, 26800.000, 0.000, 26800.000, 0.000, '2025-07-18 23:36:53', '2025-07-18 23:36:53'),
(232, 'FMCR6997', '2369', 'OKZ 122', 1.000, 36900.000, 0.000, 36900.000, 0.000, '2025-07-18 23:36:53', '2025-07-18 23:36:53'),
(233, 'FMCR6995', '10006', 'ONL 288', 1.000, 170900.000, 0.000, 170900.000, 0.000, '2025-07-22 16:31:12', '2025-07-22 16:31:12'),
(234, 'FMCR6995', '14007', 'ONL 288', 1.000, 38500.000, 0.000, 38500.000, 0.000, '2025-07-22 16:31:12', '2025-07-22 16:31:12'),
(235, 'FMCR6995', '15011', 'ONL 288', 1.000, 76800.000, 0.000, 76800.000, 0.000, '2025-07-22 16:31:12', '2025-07-22 16:31:12'),
(236, 'FMCR6995', '13051', 'ONK 140', 1.000, 119000.000, 0.000, 119000.000, 0.000, '2025-07-22 16:31:12', '2025-07-22 16:31:12'),
(237, 'FMCR6995', '14020', 'ONK 140', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-07-22 16:31:12', '2025-07-22 16:31:12'),
(238, 'FMCR6995', '10008', 'OTM 020', 1.000, 238000.000, 0.000, 238000.000, 0.000, '2025-07-22 16:31:12', '2025-07-22 16:31:12'),
(239, 'FMCR6995', '70038', 'OKZ 122', 1.000, 238000.000, 0.000, 238000.000, 0.000, '2025-07-22 16:31:12', '2025-07-22 16:31:12'),
(240, 'FMCR6995', '7318', 'OTM 020', 1.000, 238000.000, 0.000, 238000.000, 0.000, '2025-07-22 16:31:12', '2025-07-22 16:31:12'),
(241, 'FMCR6995', '15018', 'OKZ 122', 1.000, 16900.000, 0.000, 16900.000, 0.000, '2025-07-22 16:31:12', '2025-07-22 16:31:12'),
(242, 'FMCR6995', '13064', 'ONK 140', 1.000, 119000.000, 0.000, 119000.000, 0.000, '2025-07-22 16:31:12', '2025-07-22 16:31:12'),
(243, 'FMCR6995', '15003', 'ONL 288', 1.000, 28000.000, 0.000, 28000.000, 0.000, '2025-07-22 16:31:12', '2025-07-22 16:31:12'),
(244, 'FMCR7272', '70041', 'ONK 140', 1.000, 280000.000, 0.000, 280000.000, 0.000, '2025-08-26 01:38:38', '2025-08-26 01:38:38'),
(245, 'FMCR7272', '6173', 'ONK 140', 2.000, 47900.000, 0.000, 95800.000, 0.000, '2025-08-26 01:38:38', '2025-08-26 01:38:38'),
(246, 'FMCR7271', '13052', 'ONK 140', 1.000, 238000.000, 0.000, 238000.000, 0.000, '2025-08-26 01:46:39', '2025-08-26 01:46:39'),
(247, 'FMCR7271', '14020', 'ONK 140', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-08-26 01:46:39', '2025-08-26 01:46:39'),
(248, 'FMCR7270', '1048', 'ONK 140', 1.000, 172000.000, 0.000, 172000.000, 0.000, '2025-08-26 01:50:16', '2025-08-26 01:50:16'),
(249, 'FMCR7270', '6202', 'ONK 140', 1.000, 78900.000, 0.000, 78900.000, 0.000, '2025-08-26 01:50:16', '2025-08-26 01:50:16'),
(250, 'FMCR7269', '1048', 'OKZ 025', 2.000, 172000.000, 0.000, 344000.000, 0.000, '2025-08-26 17:19:16', '2025-08-26 17:19:16'),
(251, 'FMCR7269', '2679', 'OKZ 025', 1.000, 40900.000, 0.000, 40900.000, 0.000, '2025-08-26 17:19:16', '2025-08-26 17:19:16'),
(252, 'FMCR7269', '2712', 'OKZ 025', 1.000, 86900.000, 0.000, 86900.000, 0.000, '2025-08-26 17:19:16', '2025-08-26 17:19:16'),
(253, 'FMCR7269', '2345', 'OKZ 025', 1.000, 46900.000, 0.000, 46900.000, 0.000, '2025-08-26 17:19:16', '2025-08-26 17:19:16'),
(254, 'FMCR7269', '1049', 'OKZ 025', 2.000, 43000.000, 0.000, 86000.000, 0.000, '2025-08-26 17:19:16', '2025-08-26 17:19:16'),
(255, 'FMCR7269', '1004', 'OKZ 025', 1.000, 33500.000, 0.000, 33500.000, 0.000, '2025-08-26 17:19:16', '2025-08-26 17:19:16'),
(256, 'FMCR7273', '7130', 'OJZ 729', 1.000, 499800.000, 0.000, 499800.000, 0.000, '2025-08-26 17:27:34', '2025-08-26 17:27:34'),
(257, 'FMCR7265', '1020', 'ONK 063', 2.000, 138000.000, 0.000, 276000.000, 0.000, '2025-08-26 17:37:23', '2025-08-26 17:37:23'),
(258, 'FMCR7265', '2163', 'ONK 063', 1.000, 110000.000, 0.000, 110000.000, 0.000, '2025-08-26 17:37:23', '2025-08-26 17:37:23'),
(259, 'FMCR7265', '2042', 'ONK 063', 1.000, 120000.000, 0.000, 120000.000, 0.000, '2025-08-26 17:37:23', '2025-08-26 17:37:23'),
(260, 'FMCR7265', '2267', 'ONK 063', 1.000, 49900.000, 0.000, 49900.000, 0.000, '2025-08-26 17:37:23', '2025-08-26 17:37:23'),
(261, 'FMCR7266', '15003', 'OKZ 122', 1.000, 28000.000, 0.000, 28000.000, 0.000, '2025-08-26 17:41:55', '2025-08-26 17:41:55'),
(262, 'FMCR7267', '14049', 'OJZ 750', 1.000, 90000.000, 0.000, 90000.000, 0.000, '2025-08-26 17:46:40', '2025-08-26 17:46:40'),
(263, 'FMCR7274', '7130', 'ONL 340', 1.000, 499800.000, 0.000, 499800.000, 0.000, '2025-08-26 17:53:36', '2025-08-26 17:53:36'),
(264, 'FMCR7274', '6170', 'ONL 340', 1.000, 22500.000, 0.000, 22500.000, 0.000, '2025-08-26 17:53:36', '2025-08-26 17:53:36'),
(265, 'FMCR7275', '14040', 'ONL 340', 1.000, 84500.000, 0.000, 84500.000, 0.000, '2025-08-26 19:11:07', '2025-08-26 19:11:07'),
(266, 'FMCR7276', '1034', 'OKZ 123', 3.000, 61000.000, 0.000, 183000.000, 0.000, '2025-08-26 19:14:46', '2025-08-26 19:14:46'),
(267, 'FMCR7276', '2109', 'OKZ 123', 1.000, 26800.000, 0.000, 26800.000, 0.000, '2025-08-26 19:14:46', '2025-08-26 19:14:46'),
(268, 'FMCR7276', '2522', 'OKZ 123', 1.000, 40900.000, 0.000, 40900.000, 0.000, '2025-08-26 19:14:46', '2025-08-26 19:14:46'),
(269, 'FMCR7277', '15003', 'OKZ 123', 1.000, 28000.000, 0.000, 28000.000, 0.000, '2025-08-26 19:21:39', '2025-08-26 19:21:39'),
(270, 'FMCR7278', '1044', 'OJZ 692', 1.000, 244000.000, 0.000, 244000.000, 0.000, '2025-08-26 19:31:18', '2025-08-26 19:31:18'),
(271, 'FMCR7278', '2107', 'OJZ 692', 1.000, 26800.000, 0.000, 26800.000, 0.000, '2025-08-26 19:31:18', '2025-08-26 19:31:18'),
(272, 'FMCR7278', '2229', 'OJZ 692', 1.000, 38900.000, 0.000, 38900.000, 0.000, '2025-08-26 19:31:18', '2025-08-26 19:31:18'),
(273, 'FMCR7278', '1034', 'OJZ 692', 1.000, 61000.000, 0.000, 61000.000, 0.000, '2025-08-26 19:31:18', '2025-08-26 19:31:18'),
(274, 'FMCR7278', '6064', 'OJZ 692', 1.000, 11500.000, 0.000, 11500.000, 0.000, '2025-08-26 19:31:18', '2025-08-26 19:31:18'),
(275, 'FMCR7280', '14007', 'ONL 031', 1.000, 38500.000, 0.000, 38500.000, 0.000, '2025-08-26 19:36:16', '2025-08-26 19:36:16'),
(276, 'FMCR7280', '14025', 'ONL 031', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-08-26 19:36:16', '2025-08-26 19:36:16'),
(277, 'FMCR7280', '7111', 'ONL 031', 1.000, 28000.000, 0.000, 28000.000, 0.000, '2025-08-26 19:36:16', '2025-08-26 19:36:16'),
(278, 'FMCR7281', '4630', 'ONL 115', 2.000, 898900.000, 0.000, 1797800.000, 0.000, '2025-08-26 21:15:36', '2025-08-26 21:15:36'),
(279, 'FMCR7281', '1020', 'ONL 115', 2.000, 138000.000, 0.000, 276000.000, 0.000, '2025-08-26 21:15:36', '2025-08-26 21:15:36'),
(280, 'FMCR7281', '2415', 'ONL 115', 1.000, 56000.000, 0.000, 56000.000, 0.000, '2025-08-26 21:15:36', '2025-08-26 21:15:36'),
(281, 'FMCR7281', '2416', 'ONL 115', 1.000, 75000.000, 0.000, 75000.000, 0.000, '2025-08-26 21:15:36', '2025-08-26 21:15:36'),
(282, 'FMCR7281', '1019', 'ONL 115', 1.000, 36500.000, 0.000, 36500.000, 0.000, '2025-08-26 21:15:36', '2025-08-26 21:15:36'),
(283, 'FMCR7281', '2403', 'ONL 115', 1.000, 69900.000, 0.000, 69900.000, 0.000, '2025-08-26 21:15:36', '2025-08-26 21:15:36'),
(284, 'FMCR7282', '10006', 'ONL 115', 1.000, 170900.000, 0.000, 170900.000, 32471.000, '2025-08-26 22:18:51', '2025-08-26 22:18:51'),
(285, 'FMCR7282', '14049', 'ONL 115', 1.000, 50500.000, 0.000, 50500.000, 9595.000, '2025-08-26 22:19:42', '2025-08-26 22:19:42'),
(286, 'FMCR7268', '14007', 'ONL 288', 1.000, 38500.000, 0.000, 38500.000, 0.000, '2025-08-27 00:02:41', '2025-08-27 00:02:41'),
(287, 'FMCR7268', '14025', 'ONL 288', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-08-27 00:02:41', '2025-08-27 00:02:41'),
(288, 'FMCR7464', '7111', 'EXTINTOR', 14.000, 29500.000, 0.000, 413000.000, 0.000, '2025-09-05 18:24:34', '2025-09-05 18:24:34'),
(289, 'FMCR7465', '14007', 'ONL 288', 1.000, 38500.000, 0.000, 38500.000, 0.000, '2025-09-05 18:40:34', '2025-09-05 18:40:34'),
(290, 'FMCR7465', '14025', 'ONL 288', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-09-05 18:40:34', '2025-09-05 18:40:34'),
(291, 'FMCR7466', '1107', 'OJZ 750', 7.031, 3750.000, 0.000, 26366.250, 0.000, '2025-09-05 18:46:04', '2025-09-05 18:58:37'),
(292, 'FMCR7468', '14007', 'ONL 031', 1.000, 38500.000, 0.000, 38500.000, 0.000, '2025-09-05 22:21:35', '2025-09-05 22:21:35'),
(293, 'FMCR7468', '14025', 'ONL 031', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-09-05 22:21:35', '2025-09-05 22:21:35'),
(294, 'FMCR7470', '1034', 'OKZ 126', 3.000, 61000.000, 0.000, 183000.000, 0.000, '2025-09-05 22:28:07', '2025-09-05 22:28:07'),
(295, 'FMCR7470', '2109', 'OKZ 126', 1.000, 26800.000, 0.000, 26800.000, 0.000, '2025-09-05 22:28:07', '2025-09-05 22:28:07'),
(296, 'FMCR7470', '2522', 'OKZ 126', 1.000, 40900.000, 0.000, 40900.000, 0.000, '2025-09-05 22:28:07', '2025-09-05 22:28:07'),
(297, 'FMCR7472', '14020', 'OKZ 126', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-09-05 22:30:40', '2025-09-05 22:30:40'),
(298, 'FMCR7472', '15018', 'OKZ 126', 2.000, 16900.000, 0.000, 33800.000, 0.000, '2025-09-05 22:30:40', '2025-09-05 22:30:40'),
(299, 'FMCR7473', '1034', 'OKZ 122', 3.000, 61000.000, 0.000, 183000.000, 0.000, '2025-09-05 22:34:03', '2025-09-05 22:34:03'),
(300, 'FMCR7473', '2109', 'OKZ 122', 1.000, 26800.000, 0.000, 26800.000, 0.000, '2025-09-05 22:34:03', '2025-09-05 22:34:03'),
(301, 'FMCR7473', '2522', 'OKZ 122', 1.000, 40900.000, 0.000, 40900.000, 0.000, '2025-09-05 22:34:03', '2025-09-05 22:34:03'),
(302, 'FMCR7473', '9054', 'OKZ 122', 1.000, 380000.000, 0.000, 380000.000, 0.000, '2025-09-05 22:34:03', '2025-09-05 22:34:03'),
(303, 'FMCR7473', '6200', 'OKZ 122', 1.000, 26900.000, 0.000, 26900.000, 0.000, '2025-09-05 22:34:03', '2025-09-05 22:34:03'),
(309, 'FMCR7475', '13024', 'ONL 340', 1.000, 119000.000, 0.000, 119000.000, 0.000, '2025-09-05 23:01:20', '2025-09-05 23:01:20'),
(310, 'FMCR7475', '7237', 'ONL 340', 1.000, 510000.000, 0.000, 510000.000, 0.000, '2025-09-05 23:01:20', '2025-09-05 23:01:20'),
(311, 'FMCR7475', '7235', 'ONL 340', 1.000, 952000.000, 0.000, 952000.000, 0.000, '2025-09-05 23:01:20', '2025-09-05 23:01:20'),
(312, 'FMCR7476', '6202', 'ONL 340', 1.000, 78900.000, 0.000, 78900.000, 0.000, '2025-09-05 23:08:54', '2025-09-05 23:08:54'),
(313, 'FMCR7476', '6200', 'ONL 340', 2.000, 26900.000, 0.000, 53800.000, 0.000, '2025-09-05 23:08:54', '2025-09-05 23:08:54'),
(314, 'FMCR7476', '2201', 'ONL 340', 1.000, 36900.000, 0.000, 36900.000, 0.000, '2025-09-05 23:08:54', '2025-09-05 23:08:54'),
(315, 'FMCR7476', '2431', 'ONL 340', 1.000, 180000.000, 0.000, 180000.000, 0.000, '2025-09-05 23:08:54', '2025-09-05 23:08:54'),
(316, 'FMCR7477', '1044', 'OJZ 692', 1.000, 244000.000, 0.000, 244000.000, 0.000, '2025-09-05 23:34:17', '2025-09-05 23:34:17'),
(317, 'FMCR7477', '2107', 'OJZ 692', 1.000, 26800.000, 0.000, 26800.000, 0.000, '2025-09-05 23:34:17', '2025-09-05 23:34:17'),
(318, 'FMCR7477', '2201', 'OJZ 692', 1.000, 36900.000, 0.000, 36900.000, 0.000, '2025-09-05 23:34:17', '2025-09-05 23:34:17'),
(319, 'FMCR7477', '1034', 'OJZ 692', 1.000, 61000.000, 0.000, 61000.000, 0.000, '2025-09-05 23:34:17', '2025-09-05 23:34:17'),
(320, 'FMCR7477', '6064', 'OJZ 692', 1.000, 11500.000, 0.000, 11500.000, 0.000, '2025-09-05 23:34:17', '2025-09-05 23:34:17'),
(321, 'FMCR7477', '6006', 'OJZ 692', 1.000, 16500.000, 0.000, 16500.000, 0.000, '2025-09-05 23:34:17', '2025-09-05 23:34:17'),
(322, 'FMCR7477', '70024', 'OJZ 692', 1.000, 290000.000, 0.000, 290000.000, 0.000, '2025-09-05 23:34:17', '2025-09-05 23:34:17'),
(323, 'FMCR7478', '13023', 'OJZ 692', 1.000, 119000.000, 0.000, 119000.000, 0.000, '2025-09-05 23:37:09', '2025-09-05 23:37:09'),
(324, 'FMCR7478', '14020', 'OJZ 692', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-09-05 23:37:09', '2025-09-05 23:37:09');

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
(6, 'FMCR6635', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 5022800.000, 'facturas/factura_FMCR6635_1748640638.pdf', '2025-05-19 23:03:09', '2025-05-31 02:30:38'),
(8, 'FMCR6637', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 5573900.000, 'facturas/factura_FMCR6637_1748623887.pdf', '2025-05-19 21:08:47', '2025-05-30 21:51:27'),
(10, 'FMCR6632', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 1134676.250, 'facturas/factura_FMCR6632_1747673816.pdf', '2025-05-20 02:56:56', '2025-05-20 04:47:46'),
(11, 'FMCR6631', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 77000.000, 'facturas/factura_FMCR6631_1747679826.pdf', '2025-05-20 04:37:06', '2025-05-20 04:47:58'),
(12, 'FMCR6633', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 274700.000, 'facturas/factura_FMCR6633_1752851307.pdf', '2025-05-20 04:47:08', '2025-07-18 19:08:27'),
(13, 'FMCR6630', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 28000.000, 'facturas/factura_FMCR6630_1747681280.pdf', '2025-05-20 05:01:20', '2025-05-20 05:01:20'),
(14, 'FMCR6629', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 237800.000, 'facturas/factura_FMCR6629_1747686772.pdf', '2025-05-20 06:32:52', '2025-05-20 06:33:20'),
(15, 'FMCR6628', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 28000.000, 'facturas/factura_FMCR6628_1747686986.pdf', '2025-05-20 06:36:26', '2025-05-20 06:36:26'),
(16, 'FMCR6626', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 2064500.000, 'facturas/factura_FMCR6626_1747692271.pdf', '2025-05-20 08:04:31', '2025-05-20 08:04:31'),
(17, 'FMCR6625', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 621900.000, 'facturas/factura_FMCR6625_1747692928.pdf', '2025-05-20 08:15:28', '2025-05-20 08:15:28'),
(18, 'FMCR6154', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 2942100.000, 'facturas/factura_FMCR6154_1747745239.pdf', '2025-05-20 22:47:19', '2025-05-21 01:28:11'),
(19, 'FMCR6155', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 1422000.000, 'facturas/factura_FMCR6155_1747756671.pdf', '2025-05-21 01:57:51', '2025-05-21 01:57:51'),
(20, 'FMCR6156', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 2637300.000, 'facturas/factura_FMCR6156_1747833255.pdf', '2025-05-21 23:14:15', '2025-05-21 23:14:15'),
(21, 'FMCR6627', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 38500.000, 'facturas/factura_FMCR6627_1747938411.pdf', '2025-05-22 23:26:51', '2025-05-22 23:26:51'),
(22, 'FMCR6639', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 3233500.000, 'facturas/factura_FMCR6639_1747939454.pdf', '2025-05-22 23:44:14', '2025-05-22 23:44:14'),
(23, 'FMCR6638', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 1496500.000, 'facturas/factura_FMCR6638_1752851169.pdf', '2025-05-23 00:47:51', '2025-07-18 19:06:09'),
(24, 'FMCR6634', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 237800.000, 'facturas/factura_FMCR6634_1747948272.pdf', '2025-05-23 02:11:12', '2025-05-23 22:20:40'),
(25, 'FMCR6636', 'ESTACION DE SERVICIO LA 25', '2025-04-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 1770500.000, 'facturas/factura_FMCR6636_1748003519.pdf', '2025-05-23 17:31:59', '2025-05-23 22:20:23'),
(27, 'FMCR6847', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 119800.000, 'facturas/factura_FMCR6847_1750436755.pdf', '2025-06-20 21:25:55', '2025-06-20 21:25:55'),
(28, 'FMCR6844', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 1697800.000, 'facturas/factura_FMCR6844_1750438401.pdf', '2025-06-20 21:53:21', '2025-06-20 21:53:21'),
(29, 'FMCR6837', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 366500.000, 'facturas/factura_FMCR6837_1750439449.pdf', '2025-06-20 22:10:49', '2025-06-20 22:10:49'),
(30, 'FMCR6848', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 773000.000, 'facturas/factura_FMCR6848_1750441261.pdf', '2025-06-20 22:41:01', '2025-06-20 22:41:01'),
(31, 'FMCR6845', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 54900.000, 'facturas/factura_FMCR6845_1750441517.pdf', '2025-06-20 22:45:17', '2025-06-20 22:45:17'),
(32, 'FMCR6846', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 20000.000, 'facturas/factura_FMCR6846_1750443679.pdf', '2025-06-20 23:21:19', '2025-06-21 00:39:18'),
(33, 'FMCR6841', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 1685200.000, 'facturas/factura_FMCR6841_1750446199.pdf', '2025-06-21 00:03:19', '2025-06-21 00:03:19'),
(34, 'FMCR6840', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 4476000.000, 'facturas/factura_FMCR6840_1750447863.pdf', '2025-06-21 00:31:03', '2025-06-21 00:31:03'),
(35, 'FMCR6842', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 327100.000, 'facturas/factura_FMCR6842_1750448684.pdf', '2025-06-21 00:44:44', '2025-06-21 00:44:44'),
(36, 'FMCR6849', 'ESTACION DE SERVICIO LA 25', '2025-05-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 3417400.000, 'facturas/factura_FMCR6849_1750452808.pdf', '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(37, 'FMCR6992', 'ESTACION DE SERVICIO LA 25', '2025-06-29', '3147965989', 'Carlos Jairton Valderrama Orobios', 31736.250, 'facturas/factura_FMCR6992_1752596164.pdf', '2025-07-15 20:16:04', '2025-07-22 17:32:13'),
(38, 'FMCR7005', 'ESTACION DE SERVICIO LA 25', '2025-06-29', '3147965989', 'Carlos Jairton Valderrama Orobios', 424900.000, 'facturas/factura_FMCR7005_1752849753.pdf', '2025-07-18 18:42:33', '2025-07-18 18:42:33'),
(39, 'FMCR7004', 'ESTACION DE SERVICIO LA 25', '2025-06-29', '3147965989', 'Carlos Jairton Valderrama Orobios', 206500.000, 'facturas/factura_FMCR7004_1752850209.pdf', '2025-07-18 18:50:09', '2025-07-18 18:58:26'),
(40, 'FMCR7003', 'ESTACION DE SERVICIO LA 25', '2025-06-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 380000.000, 'facturas/factura_FMCR7003_1752850545.pdf', '2025-07-18 18:55:45', '2025-08-26 00:58:07'),
(41, 'FMCR7002', 'ESTACION DE SERVICIO LA 25', '2025-06-29', '3147965989', 'Carlos Jairton Valderrama Orobios', 490800.000, 'facturas/factura_FMCR7002_1752859622.pdf', '2025-07-18 21:27:02', '2025-07-18 21:27:02'),
(42, 'FMCR7001', 'ESTACION DE SERVICIO LA 25', '2025-06-30', '3147965989', 'Carlos Jairton Valderrama Orobios', 36900.000, 'facturas/factura_FMCR7001_1752859924.pdf', '2025-07-18 21:32:04', '2025-08-26 00:58:54'),
(43, 'FMCR7000', 'ESTACION DE SERVICIO LA 25', '2025-06-29', '3147965989', 'Carlos Jairton Valderrama Orobios', 2433800.000, 'facturas/factura_FMCR7000_1752866817.pdf', '2025-07-18 23:25:44', '2025-07-18 23:26:57'),
(44, 'FMCR6997', 'ESTACION DE SERVICIO LA 25', '2025-06-29', '3147965989', 'Carlos Jairton Valderrama Orobios', 287600.000, 'facturas/factura_FMCR6997_1752867413.pdf', '2025-07-18 23:36:53', '2025-07-18 23:36:53'),
(45, 'FMCR6995', 'ESTACION DE SERVICIO LA 25', '2025-06-29', '3147965989', 'Carlos Jairton Valderrama Orobios', 1283100.000, 'facturas/factura_FMCR6995_1753187472.pdf', '2025-07-22 16:31:12', '2025-07-22 16:31:12'),
(46, 'FMCR7272', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 375800.000, 'facturas/factura_FMCR7272_1756157918.pdf', '2025-08-26 01:38:38', '2025-08-26 01:38:38'),
(47, 'FMCR7271', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 238000.000, 'facturas/factura_FMCR7271_1756158648.pdf', '2025-08-26 01:46:39', '2025-08-26 01:50:48'),
(48, 'FMCR7270', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 250900.000, 'facturas/factura_FMCR7270_1756158616.pdf', '2025-08-26 01:50:16', '2025-08-26 01:50:16'),
(49, 'FMCR7269', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 638200.000, 'facturas/factura_FMCR7269_1756214356.pdf', '2025-08-26 17:19:16', '2025-08-26 17:19:16'),
(50, 'FMCR7273', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 499800.000, 'facturas/factura_FMCR7273_1756216123.pdf', '2025-08-26 17:27:34', '2025-08-26 17:48:43'),
(51, 'FMCR7265', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 555900.000, 'facturas/factura_FMCR7265_1756215443.pdf', '2025-08-26 17:37:23', '2025-08-26 17:37:23'),
(52, 'FMCR7266', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 28000.000, 'facturas/factura_FMCR7266_1756215715.pdf', '2025-08-26 17:41:55', '2025-08-26 17:41:55'),
(53, 'FMCR7267', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 90000.000, 'facturas/factura_FMCR7267_1756216000.pdf', '2025-08-26 17:46:40', '2025-08-26 17:46:40'),
(54, 'FMCR7274', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 522300.000, 'facturas/factura_FMCR7274_1756216416.pdf', '2025-08-26 17:53:36', '2025-08-26 17:53:36'),
(55, 'FMCR7275', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 84500.000, 'facturas/factura_FMCR7275_1756221067.pdf', '2025-08-26 19:11:07', '2025-08-26 19:11:07'),
(56, 'FMCR7276', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 250700.000, 'facturas/factura_FMCR7276_1756221351.pdf', '2025-08-26 19:14:46', '2025-08-26 19:15:51'),
(57, 'FMCR7277', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 28000.000, 'facturas/factura_FMCR7277_1756221730.pdf', '2025-08-26 19:21:39', '2025-08-26 19:22:10'),
(58, 'FMCR7278', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 382200.000, 'facturas/factura_FMCR7278_1756222278.pdf', '2025-08-26 19:31:18', '2025-08-26 19:31:18'),
(59, 'FMCR7280', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 66500.000, 'facturas/factura_FMCR7280_1756222623.pdf', '2025-08-26 19:36:16', '2025-08-26 19:37:03'),
(60, 'FMCR7281', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 2311200.000, 'facturas/factura_FMCR7281_1756228536.pdf', '2025-08-26 21:15:36', '2025-08-26 21:15:36'),
(61, 'FMCR7282', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 221400.000, 'facturas/factura_FMCR7282_1756228686.pdf', '2025-08-26 21:18:06', '2025-08-26 22:19:42'),
(63, 'FMCR7268', 'ESTACION DE SERVICIO LA 25', '2025-07-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 38500.000, 'facturas/factura_FMCR7268_1756238561.pdf', '2025-08-27 00:02:41', '2025-08-27 00:02:41'),
(64, 'FMCR7464', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 413000.000, 'facturas/factura_FMCR7464_1757082274.pdf', '2025-09-05 18:24:34', '2025-09-05 18:25:25'),
(65, 'FMCR7465', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 38500.000, 'facturas/factura_FMCR7465_1757083234.pdf', '2025-09-05 18:40:34', '2025-09-05 18:41:21'),
(66, 'FMCR7466', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 26366.250, 'facturas/factura_FMCR7466_1757083564.pdf', '2025-09-05 18:46:04', '2025-09-05 18:56:18'),
(67, 'FMCR7468', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 38500.000, 'facturas/factura_FMCR7468_1757096495.pdf', '2025-09-05 22:21:35', '2025-09-05 22:21:35'),
(68, 'FMCR7470', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 250700.000, 'facturas/factura_FMCR7470_1757096887.pdf', '2025-09-05 22:28:07', '2025-09-05 22:28:07'),
(69, 'FMCR7472', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 33800.000, 'facturas/factura_FMCR7472_1757097040.pdf', '2025-09-05 22:30:40', '2025-09-05 22:30:40'),
(70, 'FMCR7473', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 657600.000, 'facturas/factura_FMCR7473_1757097243.pdf', '2025-09-05 22:34:03', '2025-09-05 22:34:03'),
(72, 'FMCR7475', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 1581000.000, 'facturas/factura_FMCR7475_1757098880.pdf', '2025-09-05 23:01:20', '2025-09-05 23:02:12'),
(73, 'FMCR7476', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 349600.000, 'facturas/factura_FMCR7476_1757099334.pdf', '2025-09-05 23:08:54', '2025-09-05 23:08:54'),
(74, 'FMCR7477', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 686700.000, 'facturas/factura_FMCR7477_1757100857.pdf', '2025-09-05 23:34:17', '2025-09-05 23:34:17'),
(75, 'FMCR7478', 'ESTACION DE SERVICIO LA 25', '2025-08-31', '3147965989', 'Carlos Jairton Valderrama Orobios', 119000.000, 'facturas/factura_FMCR7478_1757101029.pdf', '2025-09-05 23:37:09', '2025-09-05 23:37:09');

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
(67, '7126', 'JUEGO DE EMPAQUES SM', 'REPUESTO', 'JUEGO DE EMPAQUES', 'SM', 0.00, 'Activo', '2025-04-25 05:00:00', '2025-07-18 16:51:36'),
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
(87, '1013', 'ACEITE HAVOLINE 20W50 1/4', 'LUBRICANTE', 'HAVOLINE SAE 20W50 ', 'HAVOLINE', 0.00, 'Activo', '2025-05-15 05:00:00', '2025-05-15 05:00:00'),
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
(100, '2114', 'FILTRO DE ACEITE PARMO A223', 'CONSUMO', 'FILTRO DE ACEITE PARMO A223', 'TOYOTA', 0.00, 'Activo', '2025-05-28 05:00:00', '2025-07-18 16:49:35'),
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
(231, '13018', 'MECANICA AJUSTE TREN DELANTERO', 'MANO DE OBRA', 'MECANICA AJUSTE TREN DELANTERO ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-06-20 20:10:04', '2025-06-20 20:10:04'),
(232, '15101506', 'PLUS', 'COMBUSTIBLE', 'Combustible para los vehículos', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-07-18 12:00:02', '2025-07-18 12:00:02'),
(233, '15101505', 'DIESEL', 'COMBUSTIBLE', 'DIESEL ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-07-18 12:00:58', '2025-07-18 12:00:58'),
(234, '70550', 'BOMBILLO 12V 2 CONTACTOS PQ', 'CONSUMO', 'BOMBILLO 12V 2 CONTACTOS PQ NARVA', 'NARVA', 0.00, 'Activo', '2025-07-18 13:38:03', '2025-07-18 13:38:03'),
(235, '2116', 'FILTRO DE ACEITE PARMO A329', 'CONSUMO', 'FILTRO DE ACEITE PARMO A329 MANN-FILTER', 'MANN-FILTER', 0.00, 'Activo', '2025-07-18 15:06:13', '2025-07-18 15:06:13'),
(236, '2172', 'FILTRO AIRE FORD F150', 'CONSUMO', 'FILTRO AIRE FORD F150 BOSCH', 'BOSCH', 0.00, 'Activo', '2025-07-18 15:23:29', '2025-07-18 15:23:29'),
(237, '71004', 'TERMINAL FORD ESCAPE', 'REPUESTO', 'TERMINAL FORD ESCAPE GABRIEL', 'GABRIEL', 0.00, 'Activo', '2025-07-18 15:38:42', '2025-07-18 15:38:42'),
(238, '7117', 'PLUMILLA SM', 'REPUESTO', 'PLUMILLA SM AEROFIC', 'AEROFIT', 0.00, 'Activo', '2025-07-18 16:53:06', '2025-07-18 16:53:37'),
(239, '2168', 'FILTRO AIRE TOYOTA PRADO AP 3134', 'CONSUMO', 'AEROFT FILTRO AIRE TOYOTA PRADO AP 3134', 'AEROFT', 0.00, 'Activo', '2025-07-18 17:08:35', '2025-08-26 11:18:59'),
(240, '9055', 'BATERIA BYG 241150', 'REPUESTO', 'BATERIA BYG 241150 VARTA', 'VARTA', 0.00, 'Activo', '2025-07-18 17:11:54', '2025-07-18 17:11:54'),
(241, '2810', 'FILTRO COMBUSTIBLE TOYOTA', 'REPUESTO', 'FILTRO COMBUSTIBLE TOYOTA BOSCH', 'BOSCH', 0.00, 'Activo', '2025-07-18 17:14:40', '2025-07-18 17:14:40'),
(242, '70018', 'CORREA SM', 'REPUESTO', 'CORREA SM BOSCH', 'BOSCH', 0.00, 'Activo', '2025-07-18 17:16:42', '2025-07-18 17:16:42'),
(243, '70130', 'BUJIA SM', 'REPUESTO', 'BUJIA SM BOSCH', 'BOSCH', 0.00, 'Activo', '2025-07-18 17:20:18', '2025-07-18 17:20:18'),
(244, '70155', 'CABLES ALTA SM', 'CONSUMO', 'CABLES ALTA SM BOSCH', 'BOSCH', 0.00, 'Activo', '2025-07-18 17:22:07', '2025-07-18 17:22:07'),
(245, '70132', 'BALINERA SM', 'REPUESTO', 'BALINERA SM BOSCH', 'BOSCH', 0.00, 'Activo', '2025-07-18 17:23:01', '2025-07-18 17:23:01'),
(246, '6200', 'REFRIGERANTE HAVOLINE VERDE', 'LUBRICANTE', 'REFRIGERANTE HAVOLINE VERDE HAVOLINE', 'HAVOLINE', 0.00, 'Activo', '2025-07-18 17:24:53', '2025-07-18 17:24:53'),
(247, '6061', 'LIMPIADOR FRENOS', 'CONSUMO', 'LIMPIADOR FRENOS HAVOLINE', 'HAVOLINE', 0.00, 'Activo', '2025-07-18 18:10:23', '2025-07-18 18:10:23'),
(248, '13064', 'MECANICA CAMBIO TERMINAL', 'MANO DE OBRA', 'MECANICA CAMBIO TERMINAL ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-07-18 19:43:40', '2025-07-18 19:43:40'),
(249, '13051', 'CORREGIR ROSCA BUJIA', 'MANO DE OBRA', 'CORREGIR ROSCA BUJIA ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-07-18 19:45:56', '2025-07-18 19:45:56'),
(250, '10008', 'SINCRONIZACION DE MOTOR', 'MANO DE OBRA', 'SINCRONIZACION DE MOTOR SINCRONIZACION DE MOTOR', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-07-18 19:53:01', '2025-07-18 19:53:01'),
(251, '70038', 'ARREGLO DE CREMALLERA', 'MANO DE OBRA', 'ARREGLO DE CREMALLERA ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-07-18 19:54:31', '2025-07-18 19:54:31'),
(252, '70041', 'SOPORTE TRASERO SUPERIOR ESCAPE', 'REPUESTO', 'SOPORTE TRASERO SUPERIOR ESCAPE Emco Parts S.A.S', 'Emco Parts S.A.S', 0.00, 'Activo', '2025-08-25 20:34:52', '2025-08-25 20:34:52'),
(253, '6173', 'HAVOLINE EXTENDED LIFE ANTIFREEZE', 'LUBRICANTE', 'HAVOLINE EXTENDED LIFE ANTIFREEZE', 'HAVOLINE', 0.00, 'Activo', '2025-08-25 20:35:43', '2025-08-25 20:35:43'),
(254, '13052', 'MECANICA CAMBIO SOPORTES', 'MANO DE OBRA', 'MECANICA CAMBIO SOPORTES ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-08-25 20:43:34', '2025-08-25 20:43:34'),
(255, '2679', 'FILTRO DE ACEITE CHEVROLET OLP-100', 'CONSUMO', 'FILTRO DE ACEITE CHEVROLET OLP-100', 'CHEVROLET', 0.00, 'Activo', '2025-08-25 20:56:13', '2025-08-25 20:56:13'),
(256, '2712', 'FILTRO AIRE AP28775 NPR', 'CONSUMO', 'FILTRO AIRE AP28775 NPR PARMO', 'PARMO', 0.00, 'Activo', '2025-08-26 11:18:11', '2025-08-26 11:19:20'),
(257, '2345', 'FILTRO COMBUSTIBLE PARMO AK 570D', 'CONSUMO', 'FILTRO COMBUSTIBLE PARMO AK 570D', 'PARMO', 0.00, 'Activo', '2025-08-26 12:14:29', '2025-08-26 12:14:29'),
(258, '2163', 'FILTRO ACEITE IVECO AD232SP', 'CONSUMO', 'FILTRO ACEITE IVECO AD232SP', 'IVECO', 0.00, 'Activo', '2025-08-26 12:29:30', '2025-08-26 12:29:30'),
(259, '2042', 'FILTRO AIRE 2.005 AP8280', 'CONSUMO', 'FILTRO AIRE 2.005 AP8280 IVECO', 'IVECO', 0.00, 'Activo', '2025-08-26 12:30:33', '2025-08-26 12:30:33'),
(260, '2267', 'FILTRO COMBUSTIBLE IVECO FLP393', 'CONSUMO', 'FILTRO COMBUSTIBLE IVECO FLP393', 'IVECO', 0.00, 'Activo', '2025-08-26 12:31:19', '2025-08-26 12:31:19'),
(261, '6170', 'DUCHA GRAFITADA Y FOSFATADA', 'MANO DE OBRA', 'DUCHA GRAFITADA Y FOSFATADA ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-08-26 12:52:02', '2025-08-26 12:52:02'),
(262, '1044', 'HAV PRODSYN 5W30 GF5 SN+', 'LUBRICANTE', 'HAV PRODSYN 5W30 GF5 SN+ HAVOLINE', 'HAVOLINE', 0.00, 'Activo', '2025-08-26 14:25:34', '2025-08-26 14:25:34'),
(263, '2107', 'FILTRO DE ACEITE PARMO A 1402', 'REPUESTO', 'FILTRO DE ACEITE PARMO A 1402', 'PARMO', 0.00, 'Activo', '2025-08-26 14:26:17', '2025-08-26 14:26:17'),
(264, '2229', 'FILTRO AIRE NISSAN VERSA', 'REPUESTO', 'FILTRO AIRE NISSAN VERSA NISSAN', 'NISSAN', 0.00, 'Activo', '2025-08-26 14:28:02', '2025-08-26 14:28:02'),
(265, '14025', 'ASPIRADA DE CORTESIA', 'MANO DE OBRA', 'ASPIRADA DE CORTESIA ESTACION LA 25', 'ESTACION LA 25', 0.00, 'Activo', '2025-08-26 14:33:33', '2025-08-26 14:33:33'),
(266, '4630', 'MICHELIN 225/65 R16 AGILIS+3', 'REPUESTO', 'MICHELIN 225/65 R16 AGILIS+3', 'MICHELIN', 0.00, 'Activo', '2025-08-26 14:43:02', '2025-08-26 14:43:02'),
(267, '1', 'GASOLINA PLUS', 'Combustible', 'Gasolina Plus para vehículos', 'ESTACION LA 25', 15000.00, 'Activo', '2025-09-04 21:01:45', '2025-09-04 21:01:45'),
(268, '2', 'DIESEL', 'Combustible', 'Diesel para vehículos', 'ESTACION LA 25', 14000.00, 'Activo', '2025-09-04 21:01:45', '2025-09-04 21:01:45'),
(269, '7237', 'MANTENIMIENTO GENERAL Y CAMBIO DE TANQUE SUPERIOR NISSAN URBAN', 'MANO DE OBRA', 'MANTENIMIENTO GENERAL Y CAMBIO DE TANQUE SUPERIOR NISSAN URBAN ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-09-05 22:51:53', '2025-09-05 22:51:53'),
(270, '7235', 'MANTENIMIENTO Y CARGA AIRE ACONDICIONADO-REPACION ELECTRICA COMPRESOR CABLEADO', 'MANO DE OBRA', 'MANTENIMIENTO Y CARGA AIRE ACONDICIONADO-REPACION ELECTRICA COMPRESOR CABLEADO ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-09-05 22:52:53', '2025-09-05 22:52:53'),
(271, '2201', 'FILTRO AA', 'CONSUMO', 'FILTRO AA BOSCH', 'BOSCH', 0.00, 'Activo', '2025-09-05 23:04:13', '2025-09-05 23:05:27'),
(272, '2431', 'FILTRO SECADOR AA', 'CONSUMO', 'FILTRO SECADOR AA BOSCH', 'BOSCH', 0.00, 'Activo', '2025-09-05 23:04:54', '2025-09-05 23:05:40'),
(273, '6006', 'AMBIENTADOR SHICK SIMONIS SPRAY', 'CONSUMO', 'AMBIENTADOR SHICK SIMONIS SPRAY', 'HICK SIMONIS SPRAY', 0.00, 'Activo', '2025-09-05 23:30:50', '2025-09-05 23:30:50');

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
(36, '2025_07_01_110254_create_procedure_email_logs_table', 25),
(37, '2025_06_19_151026_modify_users_table_for_turnero', 26),
(38, '2025_06_19_203203_create_cajas_table', 26),
(39, '2025_06_20_123352_create_servicios_table', 26),
(40, '2025_06_20_192459_create_tv_configs_table', 26),
(41, '2025_06_20_200807_create_multimedia_table', 26),
(42, '2025_06_20_create_user_servicio_table', 26),
(43, '2025_06_24_184553_add_session_tracking_to_users_table', 26),
(44, '2025_06_24_185141_add_session_tracking_to_cajas_table', 26),
(45, '2025_06_24_create_turnos_table', 26),
(46, '2025_06_25_200439_add_duracion_atencion_to_turnos_table', 26),
(47, '2025_06_26_141024_add_estado_asesor_to_users_table', 26),
(48, '2025_06_26_142654_add_session_start_to_users_table', 26),
(49, '2025_07_01_000000_add_duracion_atencion_to_turnos_table', 26),
(50, '2025_07_24_062854_create_turno_historial_table', 26),
(51, '2025_08_14_075100_add_ocultar_turno_to_servicios_table', 27),
(52, '2025_07_09_171723_create_rtm_email_logs_table', 28),
(53, '2025_07_11_074544_create_soat_email_logs_table', 28),
(55, '2025_09_04_081700_change_fecha_to_datetime_in_encabezado_factura_table', 29);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `multimedia`
--

CREATE TABLE `multimedia` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `archivo` varchar(255) NOT NULL,
  `tipo` enum('imagen','video') NOT NULL,
  `extension` varchar(255) NOT NULL,
  `orden` int(11) NOT NULL DEFAULT 0,
  `duracion` int(11) NOT NULL DEFAULT 10,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `tamaño` bigint(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(8, 'IHQ 991', '2026-04-22 00:00:00', 'Vencimiento Soat, Por Favor Renovar Soat Vehiculo IHQ991', '2025-07-03 23:33:04', '2025-07-03 23:33:04'),
(18, 'ONK 063', '2026-02-20 00:00:00', 'Vencimiento Soat, Por Favor Renovar Soat Vehiculo - ONK 063 - IVECO', '2025-07-04 23:07:41', '2025-07-04 23:11:34'),
(19, 'OKZ 025', '2025-11-25 00:00:00', 'Vencimiento Soat, Por Favor Renovar Soat Vehiculo - OKZ 025', '2025-07-05 00:17:41', '2025-07-05 00:17:41'),
(20, 'OKZ 124', '2025-07-16 00:00:00', 'Vencimiento Soat, Por Favor Renovar Soat Vehiculo - OKZ 124', '2025-07-05 00:23:09', '2025-07-05 00:23:09'),
(21, 'IHQ 991', '2025-07-26 00:00:00', 'Vencimiento RTM, Por Favor Renovar Tecnomecanica Vehiculo - IHQ 991 BUS', '2025-07-05 00:32:53', '2025-07-05 00:32:53'),
(22, 'ONK 063', '2025-07-17 00:00:00', 'Vencimiento RTM, Por Favor Renovar Tecnomecanica Vehiculo - ONK 063 - IVECO', '2025-07-05 00:33:58', '2025-07-05 00:33:58'),
(23, 'OKZ 025', '2029-11-22 00:00:00', 'Vencimiento RTM, Por Favor Renovar Tecnomecanica Vehiculo - OKZ 025', '2025-07-05 00:40:18', '2025-07-05 00:40:18'),
(24, 'OKZ 124', '2029-07-13 00:00:00', 'Vencimiento RTM, Por Favor Renovar Tecnomecanica Vehiculo - OKZ 124', '2025-07-05 00:41:26', '2025-07-05 00:41:26');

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
-- Estructura de tabla para la tabla `rtm_email_logs`
--

CREATE TABLE `rtm_email_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `vehiculo_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `reminder_type` enum('day_5','day_4','day_3','day_2','day_1') NOT NULL,
  `rtm_expiration_date` date NOT NULL,
  `sent_at` timestamp NULL DEFAULT NULL,
  `status` enum('sent','failed','queued') NOT NULL DEFAULT 'queued',
  `error_message` text DEFAULT NULL,
  `placa_vehiculo` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

--
-- Volcado de datos para la tabla `security_events`
--

INSERT INTO `security_events` (`id`, `user_id`, `event_type`, `severity`, `ip_address`, `user_agent`, `session_id`, `event_data`, `description`, `resolved`, `resolved_at`, `resolved_by`, `resolution_notes`, `created_at`, `updated_at`) VALUES
(1, 12, 'failed_login', 'medium', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'qlXRunJvLp87vXnDCMl1dn5QVLEQeC6pucQri1pU', '{\"email\":\"subgerenciaadministrativa@correohuv.gov.co\"}', 'Intento de inicio de sesión fallido para: subgerenciaadministrativa@correohuv.gov.co', 0, NULL, NULL, NULL, '2025-07-15 14:54:26', '2025-07-15 14:54:26'),
(2, 12, 'failed_login', 'medium', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'qlXRunJvLp87vXnDCMl1dn5QVLEQeC6pucQri1pU', '{\"email\":\"subgerenciaadministrativa@correohuv.gov.co\"}', 'Intento de inicio de sesión fallido para: subgerenciaadministrativa@correohuv.gov.co', 0, NULL, NULL, NULL, '2025-07-15 14:54:26', '2025-07-15 14:54:26'),
(3, 5, 'failed_login', 'medium', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'pMppjyJhs4633uJvz7uR8BwS9Ycg1O5YAca1HRmQ', '{\"email\":\"carjavalosistem@gmail.com\"}', 'Intento de inicio de sesión fallido para: carjavalosistem@gmail.com', 0, NULL, NULL, NULL, '2025-09-08 15:09:04', '2025-09-08 15:09:04'),
(4, 5, 'failed_login', 'medium', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'pMppjyJhs4633uJvz7uR8BwS9Ycg1O5YAca1HRmQ', '{\"email\":\"carjavalosistem@gmail.com\"}', 'Intento de inicio de sesión fallido para: carjavalosistem@gmail.com', 0, NULL, NULL, NULL, '2025-09-08 15:09:04', '2025-09-08 15:09:04');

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
('WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiR3V4dm9EdVFIQmxJc3Jhc2VSRWlvVUJXekIzS3dlQ01oWExsek15dSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTo1O30=', 1757364587);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `soat_email_logs`
--

CREATE TABLE `soat_email_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `placa_vehiculo` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `soat_vence` date NOT NULL,
  `fecha_envio` date NOT NULL,
  `dias_antes_vencimiento` int(11) NOT NULL,
  `estado_envio` varchar(50) NOT NULL DEFAULT 'enviado',
  `mensaje_error` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nombre_completo` varchar(255) DEFAULT NULL,
  `correo_electronico` varchar(255) DEFAULT NULL,
  `rol` enum('Administrador','Asesor') NOT NULL DEFAULT 'Asesor',
  `cedula` varchar(255) DEFAULT NULL,
  `nombre_usuario` varchar(255) DEFAULT NULL,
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
  `session_id` varchar(255) DEFAULT NULL,
  `session_start` timestamp NULL DEFAULT NULL COMMENT 'Fecha y hora de inicio de la sesión actual',
  `last_activity` timestamp NULL DEFAULT NULL,
  `last_ip` varchar(45) DEFAULT NULL,
  `estado_asesor` enum('disponible','ocupado','descanso') NOT NULL DEFAULT 'disponible' COMMENT 'Estado actual del asesor: disponible, ocupado, en descanso',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `nombre_completo`, `correo_electronico`, `rol`, `cedula`, `nombre_usuario`, `nombre`, `apellido1`, `apellido2`, `role_id`, `estado`, `identification_number`, `email`, `contacto`, `email_verified_at`, `password`, `remember_token`, `session_id`, `session_start`, `last_activity`, `last_ip`, `estado_asesor`, `created_at`, `updated_at`) VALUES
(5, NULL, NULL, 'Asesor', NULL, NULL, 'Carlos Jairton', 'Valderrama', 'Orobios', 1, 'Activo', '98529331', 'carjavalosistem@gmail.com', '31231233', NULL, '$2y$12$PHvDv8ibdQlWAMb7gyDXD.fJjCvsWwDcCGy9P1MrX95O19YaXFwKO', NULL, NULL, NULL, NULL, NULL, 'disponible', NULL, '2025-04-17 01:11:33'),
(8, NULL, NULL, 'Asesor', NULL, NULL, 'ESTACION', 'DE SERVICIO', 'LA 25', 3, 'Activo', '16715284-2', 'estaciondeserviciola25@gmail.com', '3147965989', NULL, '$2y$12$xxV2P.lnifG4xCbLxHUzi.uykurr4LxcxN3YMEXA3s37Qf0WBIvg6', NULL, NULL, NULL, NULL, NULL, 'disponible', '2025-05-20 02:51:02', '2025-06-26 04:22:31'),
(9, NULL, NULL, 'Asesor', NULL, NULL, 'Armando', 'Bermudez', 'Paez', 2, 'Activo', '12345876', 'abermudezpaez@gmail.com', '300000003', NULL, '$2y$12$y.GAht1xRr7XJCpq7.LEPeNsuefHNIJP0LSMzStN2Q.rdlrBv1Mdu', NULL, NULL, NULL, NULL, NULL, 'disponible', '2025-06-25 18:24:45', '2025-07-02 21:49:08'),
(10, NULL, NULL, 'Asesor', NULL, NULL, 'Cristian', 'Salamanca', 'Robles', 3, 'Activo', NULL, 'cristian@gmail.com', '300000003', NULL, '$2y$12$0XVE/ekT.Rldp6d3artRNuAigc/SEBcmtR6hRS.OyzHcijmNQI8V2', NULL, NULL, NULL, NULL, NULL, 'disponible', '2025-06-25 20:14:46', '2025-06-28 00:57:11'),
(11, NULL, NULL, 'Asesor', NULL, NULL, 'Harold', 'Perlaza', NULL, 2, 'Activo', '12345678', 'hperlaza.huv@gmail.com', '3154499307', NULL, '$2y$12$/GyrgN1ulzc1NzUNdN74p.1nl/bFsVTWfoxKLX8E69y7Pw68CNzQa', NULL, NULL, NULL, NULL, NULL, 'disponible', '2025-06-25 05:13:56', '2025-06-25 05:14:31'),
(12, NULL, NULL, 'Asesor', NULL, NULL, 'Rafael', 'Manquillo', 'Perez', 2, 'Activo', '12345687', 'subgerenciaadministrativa@correohuv.gov.co', '300000006', NULL, '$2y$12$sO9uHgxebuY2DHaB4jCUq.BgB0dTlE0xGHXeJ2P5eZS9lZREHp7/6', NULL, NULL, NULL, NULL, NULL, 'disponible', '2025-06-25 05:17:54', '2025-06-26 05:35:36'),
(13, NULL, NULL, 'Asesor', NULL, NULL, 'Diego Mauricio', 'Peña', NULL, 1, 'Activo', '123456987654', 'gestiondeinformacion@correohuv.gov.co', '300000008', NULL, '$2y$12$wSrjWHikUXYXLl5qKQLSSuiJGLOaGO9K.7HozqViPyOxMjpw7k5Ni', NULL, NULL, NULL, NULL, NULL, 'disponible', '2025-06-26 04:45:46', '2025-06-26 05:35:05');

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
(74, 5, '2025-07-02 17:39:38', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-07-02 17:39:38', '2025-07-02 17:39:38'),
(75, 5, '2025-07-02 20:42:20', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', '2025-07-02 20:42:20', '2025-07-02 20:42:20'),
(76, 10, '2025-07-02 21:18:33', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:140.0) Gecko/20100101 Firefox/140.0', '2025-07-02 21:18:33', '2025-07-02 21:18:33'),
(77, 5, '2025-07-03 12:02:14', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:140.0) Gecko/20100101 Firefox/140.0', '2025-07-03 12:02:14', '2025-07-03 12:02:14'),
(78, 5, '2025-07-08 11:24:21', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-08 11:24:21', '2025-07-08 11:24:21'),
(79, 5, '2025-07-08 20:38:13', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-08 20:38:13', '2025-07-08 20:38:13'),
(80, 5, '2025-07-09 16:39:43', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-09 16:39:43', '2025-07-09 16:39:43'),
(81, 5, '2025-07-10 16:29:28', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-10 16:29:28', '2025-07-10 16:29:28'),
(82, 5, '2025-07-10 16:30:20', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-10 16:30:20', '2025-07-10 16:30:20'),
(83, 12, '2025-07-15 14:54:44', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-15 14:54:44', '2025-07-15 14:54:44'),
(84, 5, '2025-07-15 19:07:34', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-15 19:07:34', '2025-07-15 19:07:34'),
(85, 5, '2025-07-16 13:14:39', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-16 13:14:39', '2025-07-16 13:14:39'),
(86, 5, '2025-07-16 14:34:14', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-16 14:34:14', '2025-07-16 14:34:14'),
(87, 5, '2025-07-16 20:04:08', '201.219.246.178', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-16 20:04:08', '2025-07-16 20:04:08'),
(88, 5, '2025-07-16 20:06:03', '201.219.246.178', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-16 20:06:03', '2025-07-16 20:06:03'),
(89, 8, '2025-07-16 20:32:53', '201.219.246.178', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-16 20:32:53', '2025-07-16 20:32:53'),
(90, 5, '2025-07-16 20:38:22', '201.219.246.178', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-16 20:38:22', '2025-07-16 20:38:22'),
(91, 5, '2025-07-18 11:36:59', '190.6.160.83', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-18 11:36:59', '2025-07-18 11:36:59'),
(92, 5, '2025-07-22 11:04:23', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-22 11:04:23', '2025-07-22 11:04:23'),
(93, 5, '2025-07-22 19:47:20', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-22 19:47:20', '2025-07-22 19:47:20'),
(94, 5, '2025-07-29 11:41:20', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-29 11:41:20', '2025-07-29 11:41:20'),
(95, 12, '2025-07-30 14:43:03', '201.219.246.178', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-07-30 14:43:03', '2025-07-30 14:43:03'),
(96, 5, '2025-08-04 12:18:35', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:141.0) Gecko/20100101 Firefox/141.0', '2025-08-04 12:18:35', '2025-08-04 12:18:35'),
(97, 5, '2025-08-06 13:49:04', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:141.0) Gecko/20100101 Firefox/141.0', '2025-08-06 13:49:04', '2025-08-06 13:49:04'),
(98, 5, '2025-08-06 13:52:00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-08-06 13:52:00', '2025-08-06 13:52:00'),
(99, 5, '2025-08-06 13:53:17', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:141.0) Gecko/20100101 Firefox/141.0', '2025-08-06 13:53:17', '2025-08-06 13:53:17'),
(100, 5, '2025-08-06 18:22:00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-08-06 18:22:00', '2025-08-06 18:22:00'),
(101, 5, '2025-08-06 18:35:58', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-08-06 18:35:58', '2025-08-06 18:35:58'),
(102, 5, '2025-08-06 18:39:59', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-08-06 18:39:59', '2025-08-06 18:39:59'),
(103, 5, '2025-08-06 18:42:18', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-08-06 18:42:18', '2025-08-06 18:42:18'),
(104, 5, '2025-08-06 18:43:44', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-08-06 18:43:44', '2025-08-06 18:43:44'),
(105, 5, '2025-08-06 18:57:30', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-08-06 18:57:30', '2025-08-06 18:57:30'),
(106, 5, '2025-08-08 19:51:59', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-08-08 19:51:59', '2025-08-08 19:51:59'),
(107, 5, '2025-08-11 11:17:02', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-08-11 11:17:02', '2025-08-11 11:17:02'),
(108, 5, '2025-08-11 11:21:42', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-08-11 11:21:42', '2025-08-11 11:21:42'),
(109, 5, '2025-08-11 14:08:28', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:141.0) Gecko/20100101 Firefox/141.0', '2025-08-11 14:08:28', '2025-08-11 14:08:28'),
(110, 5, '2025-08-11 14:23:53', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-08-11 14:23:53', '2025-08-11 14:23:53'),
(111, 5, '2025-08-20 13:12:40', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-20 13:12:40', '2025-08-20 13:12:40'),
(112, 5, '2025-08-25 13:56:28', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-25 13:56:28', '2025-08-25 13:56:28'),
(113, 5, '2025-08-25 14:09:17', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-25 14:09:17', '2025-08-25 14:09:17'),
(114, 5, '2025-08-25 19:05:48', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-25 19:05:48', '2025-08-25 19:05:48'),
(115, 5, '2025-08-25 19:30:59', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-25 19:30:59', '2025-08-25 19:30:59'),
(116, 5, '2025-08-26 11:17:01', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-08-26 11:17:01', '2025-08-26 11:17:01'),
(117, 12, '2025-08-26 22:49:22', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', '2025-08-26 22:49:22', '2025-08-26 22:49:22'),
(118, 5, '2025-09-04 15:09:50', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-09-04 15:09:50', '2025-09-04 15:09:50'),
(119, 5, '2025-09-04 17:24:00', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', '2025-09-04 17:24:00', '2025-09-04 17:24:00'),
(120, 5, '2025-09-04 19:27:17', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-09-04 19:27:17', '2025-09-04 19:27:17'),
(121, 5, '2025-09-04 20:38:17', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-09-04 20:38:17', '2025-09-04 20:38:17'),
(122, 5, '2025-09-05 12:05:21', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-09-05 12:05:21', '2025-09-05 12:05:21'),
(123, 5, '2025-09-08 15:09:11', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-09-08 15:09:11', '2025-09-08 15:09:11'),
(124, 5, '2025-09-08 15:58:35', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-09-08 15:58:35', '2025-09-08 15:58:35');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `user_servicio`
--

CREATE TABLE `user_servicio` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `servicio_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(16, 14, 'WgU4sV6dnC5MaNApO0b03kd1KF9aQTaZodkzOgxp', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, '2025-07-02 21:00:42', '2025-07-02 21:00:42', '2025-07-02 21:00:57', -15, 0, 0, 'manual', NULL, '2025-07-02 21:00:42', '2025-07-02 21:00:57'),
(17, 10, 'hWgpRPRHwVKxEHctX3Z2uFOM7Bo1BadHxzAREQ2a', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:140.0) Gecko/20100101 Firefox/140.0', 'desktop', 'Firefox 140.0', 'Windows 10.0', NULL, '2025-07-02 21:18:33', '2025-07-02 21:18:33', '2025-07-02 21:20:24', -111, 0, 0, 'manual', NULL, '2025-07-02 21:18:33', '2025-07-02 21:20:24'),
(18, 15, 'JGbzABkW3q9KysklAoXLIOgQrLKqGqn0vjnY2zr8', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'desktop', 'Chrome 137.0.0.0', 'Windows 10.0', NULL, '2025-07-02 21:19:29', '2025-07-02 21:19:29', '2025-07-02 21:20:05', -36, 0, 0, 'manual', NULL, '2025-07-02 21:19:29', '2025-07-02 21:20:05'),
(31, 8, 'b9DnfhLCt1ugTPqv4FDZbNIgTxjvq1tlDabUpzLP', '201.219.246.178', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, '2025-07-16 20:32:53', '2025-07-16 20:32:53', '2025-07-16 20:37:47', -294, 0, 0, 'manual', NULL, '2025-07-16 20:32:53', '2025-07-16 20:37:47'),
(37, 12, '6mX48CegBFImFY5BlqcPZFlwDi3jm0oyDryRCjLj', '201.219.246.178', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, '2025-07-30 14:43:03', '2025-07-30 14:43:03', '2025-08-26 22:49:22', -2361979, 0, 0, 'timeout', NULL, '2025-07-30 14:43:03', '2025-08-26 22:49:22'),
(49, 5, 'p03EdilEYIEslAK4yp4UJtsEG28pRR52mkiL7CRn', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, '2025-08-11 11:17:01', '2025-08-11 11:17:01', '2025-08-11 11:18:17', -76, 0, 0, 'manual', NULL, '2025-08-11 11:17:01', '2025-08-11 11:18:17'),
(50, 5, 'WERISPTNyzXeB47Ja3xQhDuzSCCKUwNrN7fkPtIr', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, '2025-08-11 11:21:42', '2025-08-11 11:21:42', '2025-08-11 11:37:24', -942, 0, 0, 'manual', NULL, '2025-08-11 11:21:42', '2025-08-11 11:37:24'),
(51, 5, 'aXwmXLnTZRj77wQO71hgAyT7bPwVeJC3m3XSAPlg', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:141.0) Gecko/20100101 Firefox/141.0', 'desktop', 'Firefox 141.0', 'Windows 10.0', NULL, '2025-08-11 14:08:28', '2025-08-11 14:08:28', '2025-08-11 14:08:32', -5, 0, 0, 'manual', NULL, '2025-08-11 14:08:28', '2025-08-11 14:08:32'),
(52, 5, 'TZNMFzr52FL3KQSHzqeJwutk7IjjHJ5sYLt3EqX2', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, '2025-08-11 14:23:53', '2025-08-11 14:23:53', '2025-08-20 13:12:40', -773328, 0, 0, 'timeout', NULL, '2025-08-11 14:23:53', '2025-08-20 13:12:40'),
(53, 5, 'zHEEZ8umvfb3YfmPUQH3PfJUa94yBAhumViaugSM', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, '2025-08-20 13:12:40', '2025-08-20 13:12:40', '2025-08-20 16:08:47', -10568, 0, 0, 'manual', NULL, '2025-08-20 13:12:40', '2025-08-20 16:08:47'),
(54, 5, 'Io9t0hW6EF3lpzMpaepEXgaOlCObNUajQ704kmya', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, '2025-08-25 13:56:28', '2025-08-25 13:56:28', '2025-08-25 14:09:01', -754, 0, 0, 'manual', NULL, '2025-08-25 13:56:28', '2025-08-25 14:09:01'),
(55, 5, 'lDl9sZYhNyEUqizJgM1bQxWG0YZhQjwqS8Vr687Y', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, '2025-08-25 14:09:17', '2025-08-25 14:09:17', '2025-08-25 19:05:48', -17792, 0, 0, 'timeout', NULL, '2025-08-25 14:09:17', '2025-08-25 19:05:48'),
(56, 5, 'Y88zAkUi7KuzDBa1ONk9zUOwyY3PrPtEwY4KKWHD', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, '2025-08-25 19:05:48', '2025-08-25 19:05:48', '2025-08-25 19:06:50', -63, 0, 0, 'manual', NULL, '2025-08-25 19:05:48', '2025-08-25 19:06:50'),
(57, 5, 'lqng1E2YLKHva1eOyqzLAjOBTaW7X5G0kLivlf7U', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, '2025-08-25 19:30:59', '2025-08-25 19:30:59', '2025-08-26 11:17:01', -56762, 0, 0, 'timeout', NULL, '2025-08-25 19:30:59', '2025-08-26 11:17:01'),
(58, 5, 'e21RRxyrcEaSwoOnF2OdNWpMXqbD1BgoyaEzF7Mb', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, '2025-08-26 11:17:01', '2025-08-26 11:17:01', '2025-08-26 19:29:47', -29566, 0, 0, 'manual', NULL, '2025-08-26 11:17:01', '2025-08-26 19:29:47'),
(59, 12, 'oURRbiliAxGgA9XfWaCVuTDFJBYUfUtKoesDu0KZ', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, '2025-08-26 22:49:22', '2025-08-26 22:49:22', NULL, NULL, 1, 0, NULL, NULL, '2025-08-26 22:49:22', '2025-08-26 22:49:22'),
(60, 5, 'YQsBgwIA7CZ8tTd6nzbPdE7z3cw4xfWm2rZAG9ub', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, '2025-09-04 15:09:50', '2025-09-04 15:09:50', '2025-09-04 15:12:43', -174, 0, 0, 'manual', NULL, '2025-09-04 15:09:50', '2025-09-04 15:12:43'),
(61, 5, 'VnyOwfvRF0H9csaEFw57tshI7whJCroxIj5LXbS6', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'desktop', 'Chrome 139.0.0.0', 'Windows 10.0', NULL, '2025-09-04 17:24:00', '2025-09-04 17:24:00', '2025-09-04 18:07:37', -2618, 0, 0, 'manual', NULL, '2025-09-04 17:24:00', '2025-09-04 18:07:37'),
(62, 5, 'lCp5SJXhkgCRsH4EanmgyBBHdaid1zSlR7mjO7Gv', '201.219.246.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '2025-09-04 19:27:17', '2025-09-04 19:27:17', '2025-09-05 12:05:21', -59885, 0, 0, 'timeout', NULL, '2025-09-04 19:27:17', '2025-09-05 12:05:21'),
(63, 5, 'q6L7EAKOBU8gmYAsUkBTxxb30SUlbSel71zdnzH7', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '2025-09-04 20:38:17', '2025-09-04 20:38:17', '2025-09-05 12:05:21', -55625, 0, 0, 'timeout', NULL, '2025-09-04 20:38:17', '2025-09-05 12:05:21'),
(64, 5, '3L7uhPDXKLK5DZQZ8K2CuJ6BXPa50kE4BFoxJsQc', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '2025-09-05 12:05:21', '2025-09-05 12:05:21', '2025-09-08 15:09:11', -270230, 0, 0, 'timeout', NULL, '2025-09-05 12:05:21', '2025-09-08 15:09:11'),
(65, 5, '7HYyfL8TuHVfqmoEx6YXNDc9K25IbI3UOh1H7pns', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '2025-09-08 15:09:11', '2025-09-08 15:09:11', '2025-09-08 15:58:21', -2950, 0, 0, 'manual', NULL, '2025-09-08 15:09:11', '2025-09-08 15:58:21'),
(66, 5, 'sCxDlrK2oBXSZp7zb2JQyvpvFYGWL2zQvvq2kPyk', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '2025-09-08 15:58:35', '2025-09-08 15:58:35', NULL, NULL, 1, 0, NULL, NULL, '2025-09-08 15:58:35', '2025-09-08 15:58:35');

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
(31, 'PLANTAHO', 'PLANTAHO', '2018', 'Activo', 'FIJO', '2030-12-31', '2025-12-31', '1202', 'Diesel', '2025-05-22 18:42:20', '2025-05-22 18:42:20'),
(32, 'EXTINTOR', 'ESTACION DE SERVICIO LA 25', '2025', 'Activo', 'VARIOS', '2026-08-05', '2026-08-05', '1550', 'UREA - Diesel', '2025-09-05 18:20:08', '2025-09-05 18:20:08');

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
-- Indices de la tabla `cajas`
--
ALTER TABLE `cajas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cajas_numero_caja_unique` (`numero_caja`),
  ADD UNIQUE KEY `cajas_nombre_unique` (`nombre`) USING HASH,
  ADD KEY `cajas_asesor_activo_id_foreign` (`asesor_activo_id`);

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
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `multimedia`
--
ALTER TABLE `multimedia`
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
-- Indices de la tabla `rtm_email_logs`
--
ALTER TABLE `rtm_email_logs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_vehiculo_user_reminder` (`vehiculo_id`,`user_id`,`reminder_type`),
  ADD KEY `vehiculo_user_reminder_idx` (`vehiculo_id`,`user_id`,`reminder_type`),
  ADD KEY `rtm_email_logs_rtm_expiration_date_index` (`rtm_expiration_date`),
  ADD KEY `rtm_email_logs_sent_at_index` (`sent_at`),
  ADD KEY `rtm_email_logs_status_index` (`status`);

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
-- Indices de la tabla `soat_email_logs`
--
ALTER TABLE `soat_email_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `soat_email_logs_placa_vehiculo_fecha_envio_index` (`placa_vehiculo`,`fecha_envio`),
  ADD KEY `soat_email_logs_user_id_fecha_envio_index` (`user_id`,`fecha_envio`),
  ADD KEY `soat_email_logs_soat_vence_dias_antes_vencimiento_index` (`soat_vence`,`dias_antes_vencimiento`);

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
-- Indices de la tabla `user_servicio`
--
ALTER TABLE `user_servicio`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_servicio_user_id_servicio_id_unique` (`user_id`,`servicio_id`),
  ADD KEY `user_servicio_user_id_index` (`user_id`),
  ADD KEY `user_servicio_servicio_id_index` (`servicio_id`);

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1224;

--
-- AUTO_INCREMENT de la tabla `cajas`
--
ALTER TABLE `cajas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `deta_factura`
--
ALTER TABLE `deta_factura`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=325;

--
-- AUTO_INCREMENT de la tabla `documentos`
--
ALTER TABLE `documentos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `email_reminders`
--
ALTER TABLE `email_reminders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `encabezado_factura`
--
ALTER TABLE `encabezado_factura`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `insumos`
--
ALTER TABLE `insumos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=274;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT de la tabla `multimedia`
--
ALTER TABLE `multimedia`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `procedimientos_v`
--
ALTER TABLE `procedimientos_v`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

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
-- AUTO_INCREMENT de la tabla `rtm_email_logs`
--
ALTER TABLE `rtm_email_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `security_events`
--
ALTER TABLE `security_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `soat_email_logs`
--
ALTER TABLE `soat_email_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `user_logins`
--
ALTER TABLE `user_logins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=125;

--
-- AUTO_INCREMENT de la tabla `user_servicio`
--
ALTER TABLE `user_servicio`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `user_sessions`
--
ALTER TABLE `user_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT de la tabla `vehiculoshuv`
--
ALTER TABLE `vehiculoshuv`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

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
-- Filtros para la tabla `soat_email_logs`
--
ALTER TABLE `soat_email_logs`
  ADD CONSTRAINT `soat_email_logs_placa_vehiculo_foreign` FOREIGN KEY (`placa_vehiculo`) REFERENCES `vehiculoshuv` (`placa`) ON DELETE CASCADE,
  ADD CONSTRAINT `soat_email_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
