-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 24-10-2025 a las 15:55:41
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
(1223, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-08 20:41:02', '2025-09-08 20:41:02', '2025-09-08 20:41:02'),
(1224, 5, 'Administrador', 'create', 'carga_combustible', NULL, 'Carga masiva de combustible: 133 registros procesados exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Carga_combustible', NULL, 0, NULL, '2025-09-08 20:58:04', '2025-09-08 20:58:04', '2025-09-08 20:58:04'),
(1225, 5, 'Administrador', 'create', 'carga_combustible', NULL, 'Carga masiva de combustible: 123 registros procesados exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Carga_combustible', NULL, 0, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(1226, 5, 'Administrador', 'create', 'carga_combustible', NULL, 'Carga masiva de combustible: 148 registros procesados exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Carga_combustible', NULL, 0, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(1227, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-08 21:11:25', '2025-09-08 21:11:25', '2025-09-08 21:11:25'),
(1228, 5, 'Administrador', 'create', 'carga_combustible', NULL, 'Carga masiva de combustible: 132 registros procesados exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'WD489WwRhKFiF41smeGFtGwNWvYiXYQDCx5aDY97', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Carga_combustible', NULL, 0, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(1229, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'R8hl6yHU5uW7AoTIL24h3A8Vy4zStfplSNSR26HQ', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-09 12:19:41', '2025-09-09 12:19:41', '2025-09-09 12:19:41'),
(1230, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'R8hl6yHU5uW7AoTIL24h3A8Vy4zStfplSNSR26HQ', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-09 12:19:41', '2025-09-09 12:19:41', '2025-09-09 12:19:41'),
(1231, 5, 'Administrador', 'list', 'documentos', NULL, 'Usuario consultó lista de documentos', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'w6E0VsaOUVNckbAy84005cdmObUhIPEzgBSigigL', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '{\"total_documentos\":0}', 'success', NULL, 'Documentos', 'index_view', 0, NULL, '2025-09-09 12:19:58', '2025-09-09 12:19:58', '2025-09-09 12:19:58'),
(1232, 5, 'Administrador', 'upload', 'documentos', 6, 'Documento cargado: rrr', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'w6E0VsaOUVNckbAy84005cdmObUhIPEzgBSigigL', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '{\"filename\":\"EXPORTADO_DATOS_ julio2025.xls\",\"file_type\":\"Excel\",\"file_extension\":\"xls\",\"file_size_kb\":44,\"stored_filename\":\"vTVx1qqW97CpJA4Vxdcg.xls\",\"upload_success\":true}', 'success', NULL, 'Documentos', 'document_upload', 0, NULL, '2025-09-09 12:20:36', '2025-09-09 12:20:36', '2025-09-09 12:20:36'),
(1233, 5, 'Administrador', 'list', 'documentos', NULL, 'Usuario consultó lista de documentos', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'w6E0VsaOUVNckbAy84005cdmObUhIPEzgBSigigL', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '{\"total_documentos\":1}', 'success', NULL, 'Documentos', 'index_view', 0, NULL, '2025-09-09 12:20:36', '2025-09-09 12:20:36', '2025-09-09 12:20:36'),
(1234, 5, 'Administrador', 'delete', 'documentos', 6, 'Documento eliminado: rrr', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'w6E0VsaOUVNckbAy84005cdmObUhIPEzgBSigigL', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Documentos', 'document_delete', 0, NULL, '2025-09-09 12:20:42', '2025-09-09 12:20:42', '2025-09-09 12:20:42'),
(1235, 5, 'Administrador', 'list', 'documentos', NULL, 'Usuario consultó lista de documentos', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'w6E0VsaOUVNckbAy84005cdmObUhIPEzgBSigigL', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '{\"total_documentos\":0}', 'success', NULL, 'Documentos', 'index_view', 0, NULL, '2025-09-09 12:20:42', '2025-09-09 12:20:42', '2025-09-09 12:20:42'),
(1236, 5, 'Administrador', 'list', 'documentos', NULL, 'Usuario consultó lista de documentos', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'w6E0VsaOUVNckbAy84005cdmObUhIPEzgBSigigL', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Documentos', 'index_view', 0, NULL, '2025-09-09 13:08:56', '2025-09-09 13:08:56', '2025-09-09 13:08:56'),
(1237, 5, 'Administrador', 'list', 'documentos', NULL, 'Usuario consultó lista de documentos', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'w6E0VsaOUVNckbAy84005cdmObUhIPEzgBSigigL', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Documentos', 'index_view', 0, NULL, '2025-09-09 13:09:03', '2025-09-09 13:09:03', '2025-09-09 13:09:03'),
(1238, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Symfony', 'rB4tJBxMg1pSn9lV59yMk9fPLr6pxXKb6d3fhfnt', 'desktop', ' ', ' ', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-09 14:03:34', '2025-09-09 14:03:34', '2025-09-09 14:03:34'),
(1239, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Symfony', 'rB4tJBxMg1pSn9lV59yMk9fPLr6pxXKb6d3fhfnt', 'desktop', ' ', ' ', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-09 14:03:34', '2025-09-09 14:03:34', '2025-09-09 14:03:34'),
(1240, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'zolbAD7BP5B2ijkncNMNMKYJfP3PWC0g69hXa6uS', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-09 16:46:47', '2025-09-09 16:46:47', '2025-09-09 16:46:47'),
(1241, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'zolbAD7BP5B2ijkncNMNMKYJfP3PWC0g69hXa6uS', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-09 16:46:47', '2025-09-09 16:46:47', '2025-09-09 16:46:47'),
(1242, 5, 'Administrador', 'list', 'documentos', NULL, 'Usuario consultó lista de documentos', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'O4fxlHzm7xEYEAldC28yRhws0zPvPRLUM1ijBvUs', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '{\"total_documentos\":0}', 'success', NULL, 'Documentos', 'index_view', 0, NULL, '2025-09-09 20:43:08', '2025-09-09 20:43:08', '2025-09-09 20:43:08'),
(1243, 5, 'Administrador', 'upload', 'documentos', 7, 'Documento cargado: FMCR7464', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'O4fxlHzm7xEYEAldC28yRhws0zPvPRLUM1ijBvUs', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '{\"filename\":\"Factura electr\\u00f3nica de venta FMCR7464.pdf\",\"file_type\":\"PDF\",\"file_extension\":\"pdf\",\"file_size_kb\":26,\"stored_filename\":\"OrXoVvDNSmDuNncnME0w.pdf\",\"upload_success\":true}', 'success', NULL, 'Documentos', 'document_upload', 0, NULL, '2025-09-09 20:43:42', '2025-09-09 20:43:42', '2025-09-09 20:43:42'),
(1244, 5, 'Administrador', 'list', 'documentos', NULL, 'Usuario consultó lista de documentos', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'O4fxlHzm7xEYEAldC28yRhws0zPvPRLUM1ijBvUs', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '{\"total_documentos\":1}', 'success', NULL, 'Documentos', 'index_view', 0, NULL, '2025-09-09 20:43:42', '2025-09-09 20:43:42', '2025-09-09 20:43:42'),
(1245, 5, 'Administrador', 'preview', 'documentos', 7, 'Usuario visualizó el documento: FMCR7464', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'O4fxlHzm7xEYEAldC28yRhws0zPvPRLUM1ijBvUs', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Documentos', 'document_preview', 0, NULL, '2025-09-09 20:44:50', '2025-09-09 20:44:50', '2025-09-09 20:44:50'),
(1246, 5, 'Administrador', 'preview', 'documentos', 7, 'Usuario visualizó el documento: FMCR7464', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'O4fxlHzm7xEYEAldC28yRhws0zPvPRLUM1ijBvUs', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Documentos', 'document_preview', 0, NULL, '2025-09-09 20:55:55', '2025-09-09 20:55:55', '2025-09-09 20:55:55'),
(1247, 5, 'Administrador', 'list', 'documentos', NULL, 'Usuario consultó lista de documentos', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'O4fxlHzm7xEYEAldC28yRhws0zPvPRLUM1ijBvUs', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '{\"total_documentos\":1}', 'success', NULL, 'Documentos', 'index_view', 0, NULL, '2025-09-09 20:55:59', '2025-09-09 20:55:59', '2025-09-09 20:55:59'),
(1248, 5, 'Administrador', 'delete', 'documentos', 7, 'Documento eliminado: FMCR7464', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'O4fxlHzm7xEYEAldC28yRhws0zPvPRLUM1ijBvUs', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Documentos', 'document_delete', 0, NULL, '2025-09-09 21:15:36', '2025-09-09 21:15:36', '2025-09-09 21:15:36'),
(1249, 5, 'Administrador', 'list', 'documentos', NULL, 'Usuario consultó lista de documentos', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'O4fxlHzm7xEYEAldC28yRhws0zPvPRLUM1ijBvUs', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '{\"total_documentos\":0}', 'success', NULL, 'Documentos', 'index_view', 0, NULL, '2025-09-09 21:15:36', '2025-09-09 21:15:36', '2025-09-09 21:15:36'),
(1250, 5, 'Administrador', 'upload', 'documentos', 8, 'Documento cargado: FMCR7464', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'O4fxlHzm7xEYEAldC28yRhws0zPvPRLUM1ijBvUs', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '{\"filename\":\"Factura electr\\u00f3nica de venta FMCR7464.pdf\",\"file_type\":\"PDF\",\"file_extension\":\"pdf\",\"file_size_kb\":26,\"stored_filename\":\"FoIWd6uoVxSQQrS8K2a0.pdf\",\"upload_success\":true}', 'success', NULL, 'Documentos', 'document_upload', 0, NULL, '2025-09-09 21:20:18', '2025-09-09 21:20:18', '2025-09-09 21:20:18'),
(1251, 5, 'Administrador', 'list', 'documentos', NULL, 'Usuario consultó lista de documentos', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'O4fxlHzm7xEYEAldC28yRhws0zPvPRLUM1ijBvUs', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '{\"total_documentos\":1}', 'success', NULL, 'Documentos', 'index_view', 0, NULL, '2025-09-09 21:20:18', '2025-09-09 21:20:18', '2025-09-09 21:20:18'),
(1252, 5, 'Administrador', 'upload', 'documentos', 9, 'Documento cargado: FMCR7465', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'O4fxlHzm7xEYEAldC28yRhws0zPvPRLUM1ijBvUs', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '{\"filename\":\"Factura electr\\u00f3nica de venta FMCR7465.pdf\",\"file_type\":\"PDF\",\"file_extension\":\"pdf\",\"file_size_kb\":26,\"stored_filename\":\"1WVYYCkfHcunQ3JzRxmS.pdf\",\"upload_success\":true}', 'success', NULL, 'Documentos', 'document_upload', 0, NULL, '2025-09-09 21:20:38', '2025-09-09 21:20:38', '2025-09-09 21:20:38'),
(1253, 5, 'Administrador', 'list', 'documentos', NULL, 'Usuario consultó lista de documentos', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'O4fxlHzm7xEYEAldC28yRhws0zPvPRLUM1ijBvUs', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '{\"total_documentos\":2}', 'success', NULL, 'Documentos', 'index_view', 0, NULL, '2025-09-09 21:20:38', '2025-09-09 21:20:38', '2025-09-09 21:20:38'),
(1254, 5, 'Administrador', 'preview', 'documentos', 9, 'Usuario visualizó el documento: FMCR7465', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'O4fxlHzm7xEYEAldC28yRhws0zPvPRLUM1ijBvUs', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Documentos', 'document_preview', 0, NULL, '2025-09-09 21:20:51', '2025-09-09 21:20:51', '2025-09-09 21:20:51'),
(1255, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'A8tMkULjyabzYLUKJF27fWX7gxYPrqjo2vbZ7IRd', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-11 13:00:20', '2025-09-11 13:00:20', '2025-09-11 13:00:20'),
(1256, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'A8tMkULjyabzYLUKJF27fWX7gxYPrqjo2vbZ7IRd', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-11 13:00:20', '2025-09-11 13:00:20', '2025-09-11 13:00:20'),
(1257, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'RM3bhrVHc9om1U7arv94LwBGLpoJrcsYwNOjY5re', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-09-11 14:33:37', '2025-09-11 14:33:37', '2025-09-11 14:33:37'),
(1258, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'RM3bhrVHc9om1U7arv94LwBGLpoJrcsYwNOjY5re', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-11 14:34:56', '2025-09-11 14:34:56', '2025-09-11 14:34:56'),
(1259, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'RM3bhrVHc9om1U7arv94LwBGLpoJrcsYwNOjY5re', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-11 14:38:12', '2025-09-11 14:38:12', '2025-09-11 14:38:12'),
(1260, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'RM3bhrVHc9om1U7arv94LwBGLpoJrcsYwNOjY5re', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-11 14:40:44', '2025-09-11 14:40:44', '2025-09-11 14:40:44'),
(1261, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'RM3bhrVHc9om1U7arv94LwBGLpoJrcsYwNOjY5re', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-11 14:41:37', '2025-09-11 14:41:37', '2025-09-11 14:41:37'),
(1262, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'RM3bhrVHc9om1U7arv94LwBGLpoJrcsYwNOjY5re', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-11 14:41:45', '2025-09-11 14:41:45', '2025-09-11 14:41:45'),
(1263, 5, 'Administrador', 'export', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los datos del dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'RM3bhrVHc9om1U7arv94LwBGLpoJrcsYwNOjY5re', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-11 14:56:22', '2025-09-11 14:56:22', '2025-09-11 14:56:22'),
(1264, 5, 'Administrador', 'export', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los datos del dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'RM3bhrVHc9om1U7arv94LwBGLpoJrcsYwNOjY5re', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-09-11 14:56:32', '2025-09-11 14:56:32', '2025-09-11 14:56:32'),
(1265, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'R0VghXR25ySWHVwglEDHhbFHnUgGbxAllzMCDeMJ', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-11 19:38:36', '2025-09-11 19:38:36', '2025-09-11 19:38:36'),
(1266, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'R0VghXR25ySWHVwglEDHhbFHnUgGbxAllzMCDeMJ', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-11 19:38:36', '2025-09-11 19:38:36', '2025-09-11 19:38:36'),
(1267, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'HKqcm3DrlvnHdfBsPDaq5nZPsaHKQhQrXep5GHgn', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-15 19:42:05', '2025-09-15 19:42:05', '2025-09-15 19:42:05'),
(1268, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'HKqcm3DrlvnHdfBsPDaq5nZPsaHKQhQrXep5GHgn', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-15 19:42:05', '2025-09-15 19:42:05', '2025-09-15 19:42:05'),
(1269, 5, 'Administrador', 'list', 'documentos', NULL, 'Usuario consultó lista de documentos', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'h6pSUk2zQo1tEIyYM4vviG8h8fFBRJdW5KRhmVEB', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, '{\"total_documentos\":2}', 'success', NULL, 'Documentos', 'index_view', 0, NULL, '2025-09-15 19:43:57', '2025-09-15 19:43:57', '2025-09-15 19:43:57'),
(1270, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'OIS98DBwTeTgg0JqqFC1RsaUnAXIxA2FYwgh8VRZ', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-16 12:03:16', '2025-09-16 12:03:16', '2025-09-16 12:03:16'),
(1271, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'OIS98DBwTeTgg0JqqFC1RsaUnAXIxA2FYwgh8VRZ', 'desktop', 'Chrome 140.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-09-16 12:03:16', '2025-09-16 12:03:16', '2025-09-16 12:03:16'),
(1272, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'EoPtPKlcoDwLvJDy3CBZqcmGfJcWR8ViGwPz2g8j', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-16 13:35:27', '2025-10-16 13:35:27', '2025-10-16 13:35:27'),
(1273, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'EoPtPKlcoDwLvJDy3CBZqcmGfJcWR8ViGwPz2g8j', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-16 13:35:27', '2025-10-16 13:35:27', '2025-10-16 13:35:27'),
(1274, 5, 'Administrador', 'create', 'facturas', 612, 'Factura creada: FMCR7655 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $28.000,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'VpWF7pcGSXxFIaGYtYV7L6QG8LqiyhpGiXdbg0hj', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-16 13:40:20', '2025-10-16 13:40:20', '2025-10-16 13:40:20'),
(1275, 5, 'Administrador', 'create', 'detalles_factura', 861, 'Detalle añadido a factura FMCR7655 - Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'VpWF7pcGSXxFIaGYtYV7L6QG8LqiyhpGiXdbg0hj', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-16 13:40:20', '2025-10-16 13:40:20', '2025-10-16 13:40:20'),
(1276, 5, 'Administrador', 'details', 'facturas', 612, 'Detalles de factura FMCR7655: Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: OKZ 122 - Cantidad: 1.00 - Total: $28.000,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'VpWF7pcGSXxFIaGYtYV7L6QG8LqiyhpGiXdbg0hj', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-16 13:40:20', '2025-10-16 13:40:20', '2025-10-16 13:40:20'),
(1277, 5, 'Administrador', 'update', 'facturas', 612, 'Factura FMCR7655 actualizada: Fecha: 2025-10-16 → 2025-09-30T08:38', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'VpWF7pcGSXxFIaGYtYV7L6QG8LqiyhpGiXdbg0hj', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-16 13:41:32', '2025-10-16 13:41:32', '2025-10-16 13:41:32'),
(1278, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'VpWF7pcGSXxFIaGYtYV7L6QG8LqiyhpGiXdbg0hj', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-10-16 13:45:47', '2025-10-16 13:45:47', '2025-10-16 13:45:47'),
(1279, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'VpWF7pcGSXxFIaGYtYV7L6QG8LqiyhpGiXdbg0hj', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-10-16 13:46:10', '2025-10-16 13:46:10', '2025-10-16 13:46:10'),
(1280, 5, 'Administrador', 'create', 'facturas', 613, 'Factura creada: FMCR7656 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $31.650,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'VpWF7pcGSXxFIaGYtYV7L6QG8LqiyhpGiXdbg0hj', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-16 14:46:32', '2025-10-16 14:46:32', '2025-10-16 14:46:32'),
(1281, 5, 'Administrador', 'create', 'detalles_factura', 862, 'Detalle añadido a factura FMCR7656 - Insumo: HIDROBLUE 1 GRANEL X LITRO TEXACO LA 25 - Vehículo: OJZ 750', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'VpWF7pcGSXxFIaGYtYV7L6QG8LqiyhpGiXdbg0hj', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-16 14:46:32', '2025-10-16 14:46:32', '2025-10-16 14:46:32'),
(1282, 5, 'Administrador', 'details', 'facturas', 613, 'Detalles de factura FMCR7656: Insumo: HIDROBLUE 1 GRANEL X LITRO TEXACO LA 25 - Vehículo: OJZ 750 - Cantidad: 8.44 - Total: $31.650,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'VpWF7pcGSXxFIaGYtYV7L6QG8LqiyhpGiXdbg0hj', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-16 14:46:32', '2025-10-16 14:46:32', '2025-10-16 14:46:32'),
(1283, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'VpWF7pcGSXxFIaGYtYV7L6QG8LqiyhpGiXdbg0hj', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-10-16 16:38:16', '2025-10-16 16:38:16', '2025-10-16 16:38:16'),
(1284, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'VpWF7pcGSXxFIaGYtYV7L6QG8LqiyhpGiXdbg0hj', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-10-16 16:40:29', '2025-10-16 16:40:29', '2025-10-16 16:40:29'),
(1285, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'VpWF7pcGSXxFIaGYtYV7L6QG8LqiyhpGiXdbg0hj', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-10-16 16:41:12', '2025-10-16 16:41:12', '2025-10-16 16:41:12'),
(1286, 5, 'Administrador', 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'VpWF7pcGSXxFIaGYtYV7L6QG8LqiyhpGiXdbg0hj', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vista-detallada', NULL, 0, NULL, '2025-10-16 16:45:43', '2025-10-16 16:45:43', '2025-10-16 16:45:43'),
(1287, 5, 'Administrador', 'create', 'carga_combustible', NULL, 'Carga masiva de combustible: 150 registros procesados exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'VpWF7pcGSXxFIaGYtYV7L6QG8LqiyhpGiXdbg0hj', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Carga_combustible', NULL, 0, NULL, '2025-10-16 18:18:21', '2025-10-16 18:18:21', '2025-10-16 18:18:21'),
(1288, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'hBe7RlzBTR8yeyDAI933SSDTUgSNZTMFs7eU4ZJ7', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-16 21:17:52', '2025-10-16 21:17:52', '2025-10-16 21:17:52'),
(1289, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'hBe7RlzBTR8yeyDAI933SSDTUgSNZTMFs7eU4ZJ7', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-16 21:17:52', '2025-10-16 21:17:52', '2025-10-16 21:17:52'),
(1290, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'tOQ3gxstVrjaTwZORX9WWa0piC7EBc7KYUKzQ1Ck', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-10-16 21:24:33', '2025-10-16 21:24:33', '2025-10-16 21:24:33'),
(1291, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'tOQ3gxstVrjaTwZORX9WWa0piC7EBc7KYUKzQ1Ck', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-10-16 21:38:47', '2025-10-16 21:38:47', '2025-10-16 21:38:47'),
(1292, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'tOQ3gxstVrjaTwZORX9WWa0piC7EBc7KYUKzQ1Ck', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-10-16 21:38:47', '2025-10-16 21:38:47', '2025-10-16 21:38:47'),
(1293, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'oVT0u9cUNVUwO82VJBbA0znQmWIRZF4G5wyzEKaR', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-17 16:58:27', '2025-10-17 16:58:27', '2025-10-17 16:58:27'),
(1294, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'oVT0u9cUNVUwO82VJBbA0znQmWIRZF4G5wyzEKaR', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-17 16:58:27', '2025-10-17 16:58:27', '2025-10-17 16:58:27'),
(1295, 5, 'Administrador', 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vista-detallada', NULL, 0, NULL, '2025-10-17 18:08:11', '2025-10-17 18:08:11', '2025-10-17 18:08:11'),
(1296, 5, 'Administrador', 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vista-detallada', NULL, 0, NULL, '2025-10-17 18:23:53', '2025-10-17 18:23:53', '2025-10-17 18:23:53'),
(1297, 5, 'Administrador', 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vista-detallada', NULL, 0, NULL, '2025-10-17 18:23:58', '2025-10-17 18:23:58', '2025-10-17 18:23:58'),
(1298, 5, 'Administrador', 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vista-detallada', NULL, 0, NULL, '2025-10-17 18:23:59', '2025-10-17 18:23:59', '2025-10-17 18:23:59'),
(1299, 5, 'Administrador', 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vista-detallada', NULL, 0, NULL, '2025-10-17 18:24:04', '2025-10-17 18:24:04', '2025-10-17 18:24:04'),
(1300, 5, 'Administrador', 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vista-detallada', NULL, 0, NULL, '2025-10-17 18:24:30', '2025-10-17 18:24:30', '2025-10-17 18:24:30'),
(1301, 5, 'Administrador', 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vista-detallada', NULL, 0, NULL, '2025-10-17 18:24:32', '2025-10-17 18:24:32', '2025-10-17 18:24:32'),
(1302, 5, 'Administrador', 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vista-detallada', NULL, 0, NULL, '2025-10-17 18:24:37', '2025-10-17 18:24:37', '2025-10-17 18:24:37'),
(1303, 5, 'Administrador', 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vista-detallada', NULL, 0, NULL, '2025-10-17 18:25:05', '2025-10-17 18:25:05', '2025-10-17 18:25:05'),
(1304, 5, 'Administrador', 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vista-detallada', NULL, 0, NULL, '2025-10-17 18:25:21', '2025-10-17 18:25:21', '2025-10-17 18:25:21'),
(1305, 5, 'Administrador', 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vista-detallada', NULL, 0, NULL, '2025-10-17 18:25:29', '2025-10-17 18:25:29', '2025-10-17 18:25:29'),
(1306, 5, 'Administrador', 'create', 'carga_combustible', NULL, 'Carga masiva de combustible: 150 registros procesados exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Carga_combustible', NULL, 0, NULL, '2025-10-17 19:11:47', '2025-10-17 19:11:47', '2025-10-17 19:11:47'),
(1307, 5, 'Administrador', 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vista-detallada', NULL, 0, NULL, '2025-10-17 19:13:33', '2025-10-17 19:13:33', '2025-10-17 19:13:33'),
(1308, 5, 'Administrador', 'create', 'facturas', 914, 'Factura creada: FMCR7655 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $28.000,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 19:29:18', '2025-10-17 19:29:18', '2025-10-17 19:29:18'),
(1309, 5, 'Administrador', 'create', 'detalles_factura', 1163, 'Detalle añadido a factura FMCR7655 - Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: OKZ 122', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 19:29:18', '2025-10-17 19:29:18', '2025-10-17 19:29:18'),
(1310, 5, 'Administrador', 'details', 'facturas', 914, 'Detalles de factura FMCR7655: Insumo: PARCHE EN FRIO AUTOMOVIL - Vehículo: OKZ 122 - Cantidad: 1.000 - Total: $28.000,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 19:29:18', '2025-10-17 19:29:18', '2025-10-17 19:29:18'),
(1311, 5, 'Administrador', 'create', 'facturas', 915, 'Factura creada: FMCR7656 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $31.650,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 19:56:26', '2025-10-17 19:56:26', '2025-10-17 19:56:26');
INSERT INTO `activity_logs` (`id`, `user_id`, `role_name`, `action_type`, `entity_type`, `entity_id`, `details`, `ip_address`, `user_agent`, `session_id`, `device_type`, `browser`, `platform`, `location`, `request_data`, `status`, `duration_ms`, `module`, `sub_action`, `is_suspicious`, `risk_factors`, `action_time`, `created_at`, `updated_at`) VALUES
(1312, 5, 'Administrador', 'create', 'detalles_factura', 1164, 'Detalle añadido a factura FMCR7656 - Insumo: HIDROBLUE 1 GRANEL X LITRO TEXACO LA 25 - Vehículo: OJZ 750', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 19:56:26', '2025-10-17 19:56:26', '2025-10-17 19:56:26'),
(1313, 5, 'Administrador', 'details', 'facturas', 915, 'Detalles de factura FMCR7656: Insumo: HIDROBLUE 1 GRANEL X LITRO TEXACO LA 25 - Vehículo: OJZ 750 - Cantidad: 8.44 - Total: $31.650,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 19:56:26', '2025-10-17 19:56:26', '2025-10-17 19:56:26'),
(1314, 5, 'Administrador', 'create', 'facturas', 916, 'Factura creada: FMCR7657 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $775.600,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:18:29', '2025-10-17 20:18:29', '2025-10-17 20:18:29'),
(1315, 5, 'Administrador', 'create', 'detalles_factura', 1165, 'Detalle añadido a factura FMCR7657 - Insumo: HAV PRODSYN 5W30 GF5 SN+ - Vehículo: OJZ 692', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:18:29', '2025-10-17 20:18:29', '2025-10-17 20:18:29'),
(1316, 5, 'Administrador', 'create', 'detalles_factura', 1166, 'Detalle añadido a factura FMCR7657 - Insumo: FILTRO AIRE NISSAN VERSA - Vehículo: OJZ 692', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:18:29', '2025-10-17 20:18:29', '2025-10-17 20:18:29'),
(1317, 5, 'Administrador', 'create', 'detalles_factura', 1167, 'Detalle añadido a factura FMCR7657 - Insumo: FILTRO DE ACEITE PARMO A 1402 - Vehículo: OJZ 692', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:18:29', '2025-10-17 20:18:29', '2025-10-17 20:18:29'),
(1318, 5, 'Administrador', 'create', 'detalles_factura', 1168, 'Detalle añadido a factura FMCR7657 - Insumo: FILTRO AA - Vehículo: OJZ 692', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:18:29', '2025-10-17 20:18:29', '2025-10-17 20:18:29'),
(1319, 5, 'Administrador', 'create', 'detalles_factura', 1169, 'Detalle añadido a factura FMCR7657 - Insumo: ACEITE HAVOLINE SYN 5W30 1/4 - Vehículo: OJZ 692', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:18:29', '2025-10-17 20:18:29', '2025-10-17 20:18:29'),
(1320, 5, 'Administrador', 'details', 'facturas', 916, 'Detalles de factura FMCR7657: Insumo: HAV PRODSYN 5W30 GF5 SN+ - Vehículo: OJZ 692 - Cantidad: 2.00 - Total: $488.000,00 | Insumo: FILTRO AIRE NISSAN VERSA - Vehículo: OJZ 692 - Cantidad: 2.00 - Total: $73.800,00 | Insumo: FILTRO DE ACEITE PARMO A 1402 - Vehículo: OJZ 692 - Cantidad: 2.00 - Total: $53.600,00 | Insumo: FILTRO AA - Vehículo: OJZ 692 - Cantidad: 1.000 - Total: $38.200,00 | Insumo: ACEITE HAVOLINE SYN 5W30 1/4 - Vehículo: OJZ 692 - Cantidad: 2.00 - Total: $122.000,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:18:29', '2025-10-17 20:18:29', '2025-10-17 20:18:29'),
(1321, 5, 'Administrador', 'create', 'facturas', 917, 'Factura creada: FMCR7658 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $170.900,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:33:09', '2025-10-17 20:33:09', '2025-10-17 20:33:09'),
(1322, 5, 'Administrador', 'create', 'detalles_factura', 1170, 'Detalle añadido a factura FMCR7658 - Insumo: ALINEACION  Y  BALANCEOS LLANTAS - Vehículo: OJZ 692', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:33:09', '2025-10-17 20:33:09', '2025-10-17 20:33:09'),
(1323, 5, 'Administrador', 'details', 'facturas', 917, 'Detalles de factura FMCR7658: Insumo: ALINEACION  Y  BALANCEOS LLANTAS - Vehículo: OJZ 692 - Cantidad: 1.000 - Total: $170.900,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:33:09', '2025-10-17 20:33:09', '2025-10-17 20:33:09'),
(1324, 5, 'Administrador', 'create', 'facturas', 918, 'Factura creada: FMCR7660 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $38.500,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:35:03', '2025-10-17 20:35:03', '2025-10-17 20:35:03'),
(1325, 5, 'Administrador', 'create', 'detalles_factura', 1171, 'Detalle añadido a factura FMCR7660 - Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 031', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:35:03', '2025-10-17 20:35:03', '2025-10-17 20:35:03'),
(1326, 5, 'Administrador', 'create', 'detalles_factura', 1172, 'Detalle añadido a factura FMCR7660 - Insumo: ASPIRADA DE CORTESIA - Vehículo: ONL 031', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:35:03', '2025-10-17 20:35:03', '2025-10-17 20:35:03'),
(1327, 5, 'Administrador', 'details', 'facturas', 918, 'Detalles de factura FMCR7660: Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 031 - Cantidad: 1.000 - Total: $38.500,00 | Insumo: ASPIRADA DE CORTESIA - Vehículo: ONL 031 - Cantidad: 1.000 - Total: $0,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:35:03', '2025-10-17 20:35:03', '2025-10-17 20:35:03'),
(1328, 5, 'Administrador', 'create', 'facturas', 919, 'Factura creada: FMCR7662 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $287.600,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:50:34', '2025-10-17 20:50:34', '2025-10-17 20:50:34'),
(1329, 5, 'Administrador', 'create', 'detalles_factura', 1173, 'Detalle añadido a factura FMCR7662 - Insumo: ACEITE HAVOLINE SYN 5W30 1/4 - Vehículo: OKZ 125', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:50:34', '2025-10-17 20:50:34', '2025-10-17 20:50:34'),
(1330, 5, 'Administrador', 'create', 'detalles_factura', 1174, 'Detalle añadido a factura FMCR7662 - Insumo: FILTRO DE ACEITE PARMO OLP-005 - Vehículo: OKZ 125', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:50:34', '2025-10-17 20:50:34', '2025-10-17 20:50:34'),
(1331, 5, 'Administrador', 'create', 'detalles_factura', 1175, 'Detalle añadido a factura FMCR7662 - Insumo: FILTRO DE AIRE SUZUKI SWIT - Vehículo: OKZ 125', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:50:34', '2025-10-17 20:50:34', '2025-10-17 20:50:34'),
(1332, 5, 'Administrador', 'create', 'detalles_factura', 1176, 'Detalle añadido a factura FMCR7662 - Insumo: FILTRO AA SUZUKI - Vehículo: OKZ 125', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:50:34', '2025-10-17 20:50:34', '2025-10-17 20:50:34'),
(1333, 5, 'Administrador', 'details', 'facturas', 919, 'Detalles de factura FMCR7662: Insumo: ACEITE HAVOLINE SYN 5W30 1/4 - Vehículo: OKZ 125 - Cantidad: 3.00 - Total: $183.000,00 | Insumo: FILTRO DE ACEITE PARMO OLP-005 - Vehículo: OKZ 125 - Cantidad: 1.00 - Total: $26.800,00 | Insumo: FILTRO DE AIRE SUZUKI SWIT - Vehículo: OKZ 125 - Cantidad: 1.000 - Total: $40.900,00 | Insumo: FILTRO AA SUZUKI - Vehículo: OKZ 125 - Cantidad: 1.000 - Total: $36.900,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 20:50:34', '2025-10-17 20:50:34', '2025-10-17 20:50:34'),
(1334, 5, 'Administrador', 'create', 'insumos', 274, 'Creación de insumo: MECANICA CAMBIO DISCOS FRENOS (Código: 13053)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-10-17 21:01:51', '2025-10-17 21:01:51', '2025-10-17 21:01:51'),
(1335, 5, 'Administrador', 'create', 'facturas', 920, 'Factura creada: FMCR7663 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $307.500,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 21:08:53', '2025-10-17 21:08:53', '2025-10-17 21:08:53'),
(1336, 5, 'Administrador', 'create', 'detalles_factura', 1177, 'Detalle añadido a factura FMCR7663 - Insumo: MECANICA CAMBIO DISCOS FRENOS - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 21:08:53', '2025-10-17 21:08:53', '2025-10-17 21:08:53'),
(1337, 5, 'Administrador', 'create', 'detalles_factura', 1178, 'Detalle añadido a factura FMCR7663 - Insumo: LIMPIEZA Y/O MANTENIMIENTO  PIEZAS - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 21:08:53', '2025-10-17 21:08:53', '2025-10-17 21:08:53'),
(1338, 5, 'Administrador', 'create', 'detalles_factura', 1179, 'Detalle añadido a factura FMCR7663 - Insumo: LAVADO CORTESIA - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 21:08:53', '2025-10-17 21:08:53', '2025-10-17 21:08:53'),
(1339, 5, 'Administrador', 'details', 'facturas', 920, 'Detalles de factura FMCR7663: Insumo: MECANICA CAMBIO DISCOS FRENOS - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $297.500,00 | Insumo: LIMPIEZA Y/O MANTENIMIENTO  PIEZAS - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $10.000,00 | Insumo: LAVADO CORTESIA - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $0,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'BgXbJBV09U9avHO65f5L5AGS66aBeP37GHHjd7mY', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-17 21:08:53', '2025-10-17 21:08:53', '2025-10-17 21:08:53'),
(1340, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'DBUZGL5dZVZ1BeAiuQoL1bENUrsSefz4GONuu3WS', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-20 11:46:24', '2025-10-20 11:46:24', '2025-10-20 11:46:24'),
(1341, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'DBUZGL5dZVZ1BeAiuQoL1bENUrsSefz4GONuu3WS', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-20 11:46:24', '2025-10-20 11:46:24', '2025-10-20 11:46:24'),
(1342, 5, 'Administrador', 'create', 'vehiculoshuv', 33, 'Vehículo creado: TALLERMECANICA TALLERMECANICA 2000', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vehículos', NULL, 0, NULL, '2025-10-20 12:07:55', '2025-10-20 12:07:55', '2025-10-20 12:07:55'),
(1343, 5, 'Administrador', 'create', 'facturas', 921, 'Factura creada: FMCR7661 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $134.000,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:10:44', '2025-10-20 12:10:44', '2025-10-20 12:10:44'),
(1344, 5, 'Administrador', 'create', 'detalles_factura', 1180, 'Detalle añadido a factura FMCR7661 - Insumo: ACEITE HAVOLINE SAE 20W 50 GALON - Vehículo: TALLERMECANICA', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:10:44', '2025-10-20 12:10:44', '2025-10-20 12:10:44'),
(1345, 5, 'Administrador', 'details', 'facturas', 921, 'Detalles de factura FMCR7661: Insumo: ACEITE HAVOLINE SAE 20W 50 GALON - Vehículo: TALLERMECANICA - Cantidad: 1.000 - Total: $134.000,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:10:44', '2025-10-20 12:10:44', '2025-10-20 12:10:44'),
(1346, 5, 'Administrador', 'create', 'insumos', 275, 'Creación de insumo: DISCO FRENO DELANTERO (Código: 700097)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-10-20 12:16:13', '2025-10-20 12:16:13', '2025-10-20 12:16:13'),
(1347, 5, 'Administrador', 'create', 'insumos', 276, 'Creación de insumo: DISCO DE FRENO TRASERO (Código: 70096)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-10-20 12:17:08', '2025-10-20 12:17:08', '2025-10-20 12:17:08'),
(1348, 5, 'Administrador', 'update', 'insumos', 275, 'Actualización de insumo: DISCO FRENO DELANTERO (Código: 70097)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-10-20 12:17:20', '2025-10-20 12:17:20', '2025-10-20 12:17:20'),
(1349, 5, 'Administrador', 'create', 'insumos', 277, 'Creación de insumo: JUEGO DE PASTILLAS DELANTERAS (Código: 70009)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-10-20 12:19:14', '2025-10-20 12:19:14', '2025-10-20 12:19:14'),
(1350, 5, 'Administrador', 'create', 'insumos', 278, 'Creación de insumo: BATERIA VARTA 34STV5 SILVER (Código: 9082)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-10-20 12:23:35', '2025-10-20 12:23:35', '2025-10-20 12:23:35'),
(1351, 5, 'Administrador', 'create', 'facturas', 922, 'Factura creada: FMCR7664 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $2.951.900,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:27:38', '2025-10-20 12:27:38', '2025-10-20 12:27:38'),
(1352, 5, 'Administrador', 'create', 'detalles_factura', 1181, 'Detalle añadido a factura FMCR7664 - Insumo: LIMPIADOR FRENOS - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:27:38', '2025-10-20 12:27:38', '2025-10-20 12:27:38'),
(1353, 5, 'Administrador', 'create', 'detalles_factura', 1182, 'Detalle añadido a factura FMCR7664 - Insumo: DISCO FRENO DELANTERO - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:27:38', '2025-10-20 12:27:38', '2025-10-20 12:27:38'),
(1354, 5, 'Administrador', 'create', 'detalles_factura', 1183, 'Detalle añadido a factura FMCR7664 - Insumo: DISCO DE FRENO TRASERO - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:27:38', '2025-10-20 12:27:38', '2025-10-20 12:27:38'),
(1355, 5, 'Administrador', 'create', 'detalles_factura', 1184, 'Detalle añadido a factura FMCR7664 - Insumo: JUEGO DE PASTILLAS DELANTERAS - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:27:38', '2025-10-20 12:27:38', '2025-10-20 12:27:38'),
(1356, 5, 'Administrador', 'create', 'detalles_factura', 1185, 'Detalle añadido a factura FMCR7664 - Insumo: JUEGO PASTILLAS VEHICULO - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:27:38', '2025-10-20 12:27:38', '2025-10-20 12:27:38'),
(1357, 5, 'Administrador', 'create', 'detalles_factura', 1186, 'Detalle añadido a factura FMCR7664 - Insumo: BATERIA VARTA 34STV5 SILVER - Vehículo: ONL 288', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:27:38', '2025-10-20 12:27:38', '2025-10-20 12:27:38'),
(1358, 5, 'Administrador', 'details', 'facturas', 922, 'Detalles de factura FMCR7664: Insumo: LIMPIADOR FRENOS - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $41.900,00 | Insumo: DISCO FRENO DELANTERO - Vehículo: ONL 288 - Cantidad: 2.00 - Total: $760.000,00 | Insumo: DISCO DE FRENO TRASERO - Vehículo: ONL 288 - Cantidad: 2.00 - Total: $700.000,00 | Insumo: JUEGO DE PASTILLAS DELANTERAS - Vehículo: ONL 288 - Cantidad: 1.00 - Total: $290.000,00 | Insumo: JUEGO PASTILLAS VEHICULO - Vehículo: ONL 288 - Cantidad: 1.000 - Total: $260.000,00 | ... y 1 detalles más.', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:27:38', '2025-10-20 12:27:38', '2025-10-20 12:27:38'),
(1359, 5, 'Administrador', 'create', 'insumos', 279, 'Creación de insumo: DESMONTAJE Y MONTAJE DE TABLERO (Código: 13050)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-10-20 12:32:51', '2025-10-20 12:32:51', '2025-10-20 12:32:51'),
(1360, 5, 'Administrador', 'update', 'insumos', 204, 'Actualización de insumo: REPARACION ACLARA OLLA O BLOWER (Código: 7040)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-10-20 12:35:09', '2025-10-20 12:35:09', '2025-10-20 12:35:09'),
(1361, 5, 'Administrador', 'create', 'facturas', 923, 'Factura creada: FMCR7665 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $1.830.000,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:38:24', '2025-10-20 12:38:24', '2025-10-20 12:38:24'),
(1362, 5, 'Administrador', 'create', 'detalles_factura', 1187, 'Detalle añadido a factura FMCR7665 - Insumo: MANTENIMIENTO/REPARACION DE AIRE ACONDICIONADO - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:38:24', '2025-10-20 12:38:24', '2025-10-20 12:38:24'),
(1363, 5, 'Administrador', 'create', 'detalles_factura', 1188, 'Detalle añadido a factura FMCR7665 - Insumo: REPARACION ACLARA OLLA O BLOWER - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:38:24', '2025-10-20 12:38:24', '2025-10-20 12:38:24'),
(1364, 5, 'Administrador', 'create', 'detalles_factura', 1189, 'Detalle añadido a factura FMCR7665 - Insumo: DESMONTAJE Y MONTAJE DE TABLERO - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:38:24', '2025-10-20 12:38:24', '2025-10-20 12:38:24'),
(1365, 5, 'Administrador', 'create', 'detalles_factura', 1190, 'Detalle añadido a factura FMCR7665 - Insumo: LAVADO CORTESIA - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:38:24', '2025-10-20 12:38:24', '2025-10-20 12:38:24'),
(1366, 5, 'Administrador', 'details', 'facturas', 923, 'Detalles de factura FMCR7665: Insumo: MANTENIMIENTO/REPARACION DE AIRE ACONDICIONADO - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $790.000,00 | Insumo: REPARACION ACLARA OLLA O BLOWER - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $490.000,00 | Insumo: DESMONTAJE Y MONTAJE DE TABLERO - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $550.000,00 | Insumo: LAVADO CORTESIA - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $0,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 12:38:24', '2025-10-20 12:38:24', '2025-10-20 12:38:24'),
(1367, 5, 'Administrador', 'create', 'insumos', 280, 'Creación de insumo: REFRIGERANTE ECOLOGICO (Código: 6203)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-10-20 13:07:38', '2025-10-20 13:07:38', '2025-10-20 13:07:38'),
(1368, 5, 'Administrador', 'create', 'insumos', 281, 'Creación de insumo: FILTRO ANTIPOLEN (Código: 2189)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-10-20 13:08:39', '2025-10-20 13:08:39', '2025-10-20 13:08:39'),
(1369, 5, 'Administrador', 'create', 'insumos', 282, 'Creación de insumo: CLUTCH COMPRESOR (Código: 70251)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-10-20 13:10:28', '2025-10-20 13:10:28', '2025-10-20 13:10:28'),
(1370, 5, 'Administrador', 'create', 'facturas', 924, 'Factura creada: FMCR7666 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $670.000,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:12:45', '2025-10-20 13:12:45', '2025-10-20 13:12:45'),
(1371, 5, 'Administrador', 'create', 'detalles_factura', 1191, 'Detalle añadido a factura FMCR7666 - Insumo: REFRIGERANTE ECOLOGICO - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:12:45', '2025-10-20 13:12:45', '2025-10-20 13:12:45'),
(1372, 5, 'Administrador', 'create', 'detalles_factura', 1192, 'Detalle añadido a factura FMCR7666 - Insumo: FILTRO SECADOR AA - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:12:45', '2025-10-20 13:12:45', '2025-10-20 13:12:45'),
(1373, 5, 'Administrador', 'create', 'detalles_factura', 1193, 'Detalle añadido a factura FMCR7666 - Insumo: FILTRO ANTIPOLEN - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:12:45', '2025-10-20 13:12:45', '2025-10-20 13:12:45'),
(1374, 5, 'Administrador', 'create', 'detalles_factura', 1194, 'Detalle añadido a factura FMCR7666 - Insumo: CLUTCH COMPRESOR - Vehículo: ONL 115', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:12:45', '2025-10-20 13:12:45', '2025-10-20 13:12:45'),
(1375, 5, 'Administrador', 'details', 'facturas', 924, 'Detalles de factura FMCR7666: Insumo: REFRIGERANTE ECOLOGICO - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $220.000,00 | Insumo: FILTRO SECADOR AA - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $190.000,00 | Insumo: FILTRO ANTIPOLEN - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $70.000,00 | Insumo: CLUTCH COMPRESOR - Vehículo: ONL 115 - Cantidad: 1.000 - Total: $190.000,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:12:45', '2025-10-20 13:12:45', '2025-10-20 13:12:45'),
(1376, 5, 'Administrador', 'create', 'insumos', 283, 'Creación de insumo: LIQUIDO FRENOS DOT4 (Código: 6083)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-10-20 13:15:34', '2025-10-20 13:15:34', '2025-10-20 13:15:34'),
(1377, 5, 'Administrador', 'create', 'insumos', 284, 'Creación de insumo: CILINDRO FRENOS (Código: 74453)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-10-20 13:16:28', '2025-10-20 13:16:28', '2025-10-20 13:16:28'),
(1378, 5, 'Administrador', 'create', 'facturas', 925, 'Factura creada: FMCR7667 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $263.000,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:18:52', '2025-10-20 13:18:52', '2025-10-20 13:18:52'),
(1379, 5, 'Administrador', 'create', 'detalles_factura', 1195, 'Detalle añadido a factura FMCR7667 - Insumo: LIQUIDO FRENOS DOT4 - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:18:52', '2025-10-20 13:18:52', '2025-10-20 13:18:52'),
(1380, 5, 'Administrador', 'create', 'detalles_factura', 1196, 'Detalle añadido a factura FMCR7667 - Insumo: CILINDRO FRENOS - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:18:52', '2025-10-20 13:18:52', '2025-10-20 13:18:52'),
(1381, 5, 'Administrador', 'details', 'facturas', 925, 'Detalles de factura FMCR7667: Insumo: LIQUIDO FRENOS DOT4 - Vehículo: ONL 340 - Cantidad: 1.000 - Total: $23.000,00 | Insumo: CILINDRO FRENOS - Vehículo: ONL 340 - Cantidad: 2.00 - Total: $240.000,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:18:52', '2025-10-20 13:18:52', '2025-10-20 13:18:52'),
(1382, 5, 'Administrador', 'create', 'insumos', 285, 'Creación de insumo: MECANICA CAMBIOM DE CILINDROS (Código: 13048)', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Insumos', NULL, 0, NULL, '2025-10-20 13:21:13', '2025-10-20 13:21:13', '2025-10-20 13:21:13'),
(1383, 5, 'Administrador', 'create', 'facturas', 926, 'Factura creada: FMCR7668 - Proveedor: ESTACION DE SERVICIO LA 25 - Total: $205.100,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:23:29', '2025-10-20 13:23:29', '2025-10-20 13:23:29'),
(1384, 5, 'Administrador', 'create', 'detalles_factura', 1197, 'Detalle añadido a factura FMCR7668 - Insumo: MECANICA CAMBIOM DE CILINDROS - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:23:29', '2025-10-20 13:23:29', '2025-10-20 13:23:29'),
(1385, 5, 'Administrador', 'create', 'detalles_factura', 1198, 'Detalle añadido a factura FMCR7668 - Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:23:29', '2025-10-20 13:23:29', '2025-10-20 13:23:29'),
(1386, 5, 'Administrador', 'create', 'detalles_factura', 1199, 'Detalle añadido a factura FMCR7668 - Insumo: ASPIRADA DE CORTESIA - Vehículo: ONL 340', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:23:29', '2025-10-20 13:23:29', '2025-10-20 13:23:29'),
(1387, 5, 'Administrador', 'details', 'facturas', 926, 'Detalles de factura FMCR7668: Insumo: MECANICA CAMBIOM DE CILINDROS - Vehículo: ONL 340 - Cantidad: 1.000 - Total: $166.600,00 | Insumo: LAVADO CAMIONETA O CAMPERO CON SHAMPOO - Vehículo: ONL 340 - Cantidad: 1.000 - Total: $38.500,00 | Insumo: ASPIRADA DE CORTESIA - Vehículo: ONL 340 - Cantidad: 1.000 - Total: $0,00', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '8FV9vJLiJHJoADBXqXVseN3RKmuwMTzsf98TG0Ez', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Facturas', NULL, 0, NULL, '2025-10-20 13:23:29', '2025-10-20 13:23:29', '2025-10-20 13:23:29'),
(1388, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '06LOzOXbg2mExZIzHMM6Cvq6IaHBU45mpwre3z6F', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-20 20:12:23', '2025-10-20 20:12:23', '2025-10-20 20:12:23'),
(1389, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '06LOzOXbg2mExZIzHMM6Cvq6IaHBU45mpwre3z6F', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-20 20:12:23', '2025-10-20 20:12:23', '2025-10-20 20:12:23'),
(1390, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'ZpKVSAHiBp7qp6ZJZqzCo9eIxAQEBSsGyNj5xg7o', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-21 12:21:10', '2025-10-21 12:21:10', '2025-10-21 12:21:10'),
(1391, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'ZpKVSAHiBp7qp6ZJZqzCo9eIxAQEBSsGyNj5xg7o', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-21 12:21:10', '2025-10-21 12:21:10', '2025-10-21 12:21:10'),
(1392, 5, 'Administrador', 'list', 'documentos', NULL, 'Usuario consultó lista de documentos', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'PjTfbMbgxY70rZtQeQVIBe9uvRV9hfarPNqKsfol', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, '{\"total_documentos\":2}', 'success', NULL, 'Documentos', 'index_view', 0, NULL, '2025-10-21 12:30:35', '2025-10-21 12:30:35', '2025-10-21 12:30:35'),
(1393, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'PjTfbMbgxY70rZtQeQVIBe9uvRV9hfarPNqKsfol', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-10-21 12:55:04', '2025-10-21 12:55:04', '2025-10-21 12:55:04'),
(1394, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'PjTfbMbgxY70rZtQeQVIBe9uvRV9hfarPNqKsfol', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-10-21 12:55:04', '2025-10-21 12:55:04', '2025-10-21 12:55:04'),
(1395, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '49tPfVavOA3z42Hz7PQwWM8LaSUStgKQA3RbQt6g', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-21 13:06:34', '2025-10-21 13:06:34', '2025-10-21 13:06:34'),
(1396, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '49tPfVavOA3z42Hz7PQwWM8LaSUStgKQA3RbQt6g', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-21 13:06:34', '2025-10-21 13:06:34', '2025-10-21 13:06:34'),
(1397, 5, 'Administrador', 'create', 'carga_combustible', NULL, 'Carga masiva de combustible: 150 registros procesados exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'ecAfqVuhLdKG9P08y7UU2uKc4l54lBUvxxEoHFE0', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Carga_combustible', NULL, 0, NULL, '2025-10-21 15:23:48', '2025-10-21 15:23:48', '2025-10-21 15:23:48'),
(1398, 5, 'Administrador', 'export', 'vista-detallada', NULL, 'Usuario Carlos Jairton Valderrama Orobios exportó a CSV los detalles de inversión por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'ecAfqVuhLdKG9P08y7UU2uKc4l54lBUvxxEoHFE0', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Vista-detallada', NULL, 0, NULL, '2025-10-21 15:25:20', '2025-10-21 15:25:20', '2025-10-21 15:25:20'),
(1399, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'ecAfqVuhLdKG9P08y7UU2uKc4l54lBUvxxEoHFE0', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-10-21 16:31:18', '2025-10-21 16:31:18', '2025-10-21 16:31:18'),
(1400, 5, 'Administrador', 'view', 'dashboard-consultas', NULL, 'Usuario Carlos Jairton Valderrama Orobios consultó el dashboard de insumos por vehículo', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'ecAfqVuhLdKG9P08y7UU2uKc4l54lBUvxxEoHFE0', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Dashboard-consultas', NULL, 0, NULL, '2025-10-21 16:33:31', '2025-10-21 16:33:31', '2025-10-21 16:33:31'),
(1401, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'ecAfqVuhLdKG9P08y7UU2uKc4l54lBUvxxEoHFE0', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-10-21 19:37:15', '2025-10-21 19:37:15', '2025-10-21 19:37:15'),
(1402, 5, 'Administrador', 'logout', 'auth', NULL, 'Usuario cerró sesión', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'ecAfqVuhLdKG9P08y7UU2uKc4l54lBUvxxEoHFE0', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'manual_logout', 0, NULL, '2025-10-21 19:37:15', '2025-10-21 19:37:15', '2025-10-21 19:37:15'),
(1403, 5, NULL, 'failed_login', 'auth', NULL, 'Intento de inicio de sesión fallido para: carjavalosistem@gmail.com', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'zYD4q5mcKk6uauTnzOFjy2ylasrMfW3zrg0AFuSw', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'failed', NULL, 'Autenticación', 'failed_login_attempt', 0, NULL, '2025-10-21 19:37:42', '2025-10-21 19:37:42', '2025-10-21 19:37:42'),
(1404, 5, NULL, 'failed_login', 'auth', NULL, 'Intento de inicio de sesión fallido para: carjavalosistem@gmail.com', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'zYD4q5mcKk6uauTnzOFjy2ylasrMfW3zrg0AFuSw', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'failed', NULL, 'Autenticación', 'failed_login_attempt', 0, NULL, '2025-10-21 19:37:42', '2025-10-21 19:37:42', '2025-10-21 19:37:42'),
(1405, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'XzuQTaFYquRXsiwdqssjCbwYM0i2Qbe6cCiTYzLr', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-21 19:37:54', '2025-10-21 19:37:54', '2025-10-21 19:37:54'),
(1406, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'XzuQTaFYquRXsiwdqssjCbwYM0i2Qbe6cCiTYzLr', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-21 19:37:54', '2025-10-21 19:37:54', '2025-10-21 19:37:54'),
(1407, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YOAPqQLh4sPT4vSJSuVLqmPKJ8ww0mcGCbc0lF8y', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-22 12:11:23', '2025-10-22 12:11:23', '2025-10-22 12:11:23'),
(1408, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YOAPqQLh4sPT4vSJSuVLqmPKJ8ww0mcGCbc0lF8y', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-22 12:11:23', '2025-10-22 12:11:23', '2025-10-22 12:11:23');
INSERT INTO `activity_logs` (`id`, `user_id`, `role_name`, `action_type`, `entity_type`, `entity_id`, `details`, `ip_address`, `user_agent`, `session_id`, `device_type`, `browser`, `platform`, `location`, `request_data`, `status`, `duration_ms`, `module`, `sub_action`, `is_suspicious`, `risk_factors`, `action_time`, `created_at`, `updated_at`) VALUES
(1409, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '5hmXSihNj1q3tSj5zYw5mcl9ZMSSIUbYGIOrDDjV', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-22 19:55:10', '2025-10-22 19:55:10', '2025-10-22 19:55:10'),
(1410, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '5hmXSihNj1q3tSj5zYw5mcl9ZMSSIUbYGIOrDDjV', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-22 19:55:10', '2025-10-22 19:55:10', '2025-10-22 19:55:10'),
(1411, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'c02jLW5ZtcPeUkSMKNaBZU8rFLUgqGw72LyQLNTU', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-23 12:32:45', '2025-10-23 12:32:45', '2025-10-23 12:32:45'),
(1412, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'c02jLW5ZtcPeUkSMKNaBZU8rFLUgqGw72LyQLNTU', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-23 12:32:45', '2025-10-23 12:32:45', '2025-10-23 12:32:45'),
(1413, 5, 'Administrador', 'list', 'eventos_vehiculares', NULL, 'Usuario consultó lista de eventos vehiculares', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'af6nY2c95Jt7RQjmu0Z5ogKxneXRjkRE3TpWLUjm', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Eventos Vehiculares', 'index_view', 0, NULL, '2025-10-23 14:34:04', '2025-10-23 14:34:04', '2025-10-23 14:34:04'),
(1414, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'cFtFjIBcVWKhda8GXFx5cQTB164439YGQOFWY5XJ', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-23 15:29:08', '2025-10-23 15:29:08', '2025-10-23 15:29:08'),
(1415, 5, 'Administrador', 'login', 'auth', NULL, 'Usuario inició sesión exitosamente', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'cFtFjIBcVWKhda8GXFx5cQTB164439YGQOFWY5XJ', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, NULL, 'success', NULL, 'Autenticación', 'successful_login', 0, NULL, '2025-10-23 15:29:08', '2025-10-23 15:29:08', '2025-10-23 15:29:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel_cache_carjavalosistem@xn--gmail-xra.com|127.0.0.1', 'i:1;', 1757595670),
('laravel_cache_carjavalosistem@xn--gmail-xra.com|127.0.0.1:timer', 'i:1757595670;', 1757595670),
('laravel_cache_carjavalosistesistem@gmail.com|127.0.0.1', 'i:1;', 1760991175),
('laravel_cache_carjavalosistesistem@gmail.com|127.0.0.1:timer', 'i:1760991175;', 1760991175),
('laravel_cache_carjavalosisttem@gmail.com|127.0.0.1', 'i:1;', 1760991194),
('laravel_cache_carjavalosisttem@gmail.com|127.0.0.1:timer', 'i:1760991194;', 1760991194);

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
(324, 'FMCR7478', '14020', 'OJZ 692', 1.000, 0.000, 0.000, 0.000, 0.000, '2025-09-05 23:37:09', '2025-09-05 23:37:09'),
(325, '33910', '2', 'ONL 288', 6281.000, 11.360, 71350.000, 71350.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(326, '289873', '1', 'OKZ 123', 5608.000, 16.420, 92080.000, 92080.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(327, '250451', '1', 'OKZ 122', 3182.000, 16.420, 52250.000, 52250.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(328, '33888', '2', 'ONL 288', 5321.000, 11.360, 60450.000, 60450.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(329, '250435', '1', 'OKZ 126', 5061.000, 16.420, 83100.000, 83100.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(330, '250344', '1', 'OKZ 025', 3408.000, 16.420, 55960.000, 55960.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(331, '289630', '1', 'ONK 063', 3564.000, 16.420, 58520.000, 58520.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(332, '250275', '1', 'OKZ 124', 5429.000, 16.420, 89140.000, 89140.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(333, '33858', '2', 'ONL 288', 11604.000, 11.360, 131820.000, 131820.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(334, '33856', '2', 'OJZ 750', 13454.000, 11.360, 152840.000, 152840.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(335, '250156', '1', 'OKZ 122', 4329.000, 16.420, 71080.000, 71080.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(336, '250071', '1', 'ONK 063', 3687.000, 16.420, 60540.000, 60540.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(337, '249956', '1', 'OKZ 123', 3420.000, 16.420, 56160.000, 56160.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(338, '289033', '1', 'OKZ 126', 4341.000, 16.420, 71280.000, 71280.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(339, '249785', '1', 'OJZ 729', 5077.000, 16.420, 83360.000, 83360.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(340, '249743', '1', 'OTM 020', 15304.000, 16.420, 251290.000, 251290.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(341, '249705', '1', 'ONK 140', 12181.000, 16.420, 200010.000, 200010.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(342, '249663', '1', 'OKZ 125', 5967.000, 16.420, 97980.000, 97980.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(343, '288636', '1', 'OKZ 122', 2429.000, 16.420, 39880.000, 39880.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(344, '249618', '1', 'OKZ 123', 4191.000, 16.420, 68820.000, 68820.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(345, '33785', '2', 'OKZ 025', 8914.000, 11.360, 101260.000, 101260.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(346, '249563', '1', 'OKZ 025', 3368.000, 16.420, 55300.000, 55300.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(347, '33784', '2', 'ONL 340', 8059.000, 11.360, 91550.000, 91550.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(348, '249438', '1', 'OKZ 122', 3421.000, 16.420, 56170.000, 56170.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(349, '249369', '1', 'OKZ 025', 2784.000, 16.420, 45710.000, 45710.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(350, '249277', '1', 'OKZ 123', 6051.000, 16.420, 99360.000, 99360.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(351, '249186', '1', 'OKZ 122', 6000.000, 16.420, 98520.000, 98520.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(352, '249119', '1', 'OKZ 126', 4695.000, 16.420, 77090.000, 77090.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(353, '249073', '1', 'ONL 031', 6904.000, 16.420, 113360.000, 113360.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(354, '33724', '2', 'ONL 340', 9423.000, 11.360, 107050.000, 107050.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(355, '287844', '1', 'OKZ 025', 4358.000, 16.420, 71560.000, 71560.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(356, '248739', '1', 'OKZ 124', 5009.000, 16.420, 82250.000, 82250.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(357, '33710', '2', 'ONL 115', 10896.000, 11.360, 123780.000, 123780.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(358, '248666', '1', 'OKZ 126', 2902.000, 16.420, 47650.000, 47650.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(359, '33706', '2', 'ONL 288', 14670.000, 11.360, 166650.000, 166650.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(360, '248621', '1', 'OKZ 122', 2944.000, 16.420, 48340.000, 48340.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(361, '248598', '1', 'OJZ 729', 10006.000, 16.420, 164300.000, 164300.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(362, '248587', '1', 'OKZ 122', 4417.000, 16.420, 72530.000, 72530.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(363, '33701', '2', 'OJZ 750', 4844.000, 11.360, 55030.000, 55030.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(364, '287563', '1', 'OKZ 025', 3357.000, 16.420, 55120.000, 55120.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(365, '287328', '1', 'OKZ 123', 3907.000, 16.420, 64150.000, 64150.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(366, '248285', '1', 'OKZ 126', 5826.000, 16.420, 95660.000, 95660.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(367, '287059', '1', 'OKZ 122', 5493.000, 16.420, 90200.000, 90200.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(368, '33655', '2', 'OKZ 025', 6268.000, 11.360, 71200.000, 71200.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(369, '286878', '1', 'OKZ 123', 5330.000, 16.420, 87520.000, 87520.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(370, '247893', '1', 'ONL 031', 4965.000, 16.420, 81530.000, 81530.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(371, '247809', '1', 'OTM 020', 6564.000, 16.420, 107780.000, 107780.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(372, '247749', '1', 'OKZ 122', 4749.000, 16.420, 77980.000, 77980.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(373, '247746', '1', 'OKZ 025', 3043.000, 16.420, 49970.000, 49970.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(374, '247640', '1', 'OKZ 126', 3655.000, 16.420, 60020.000, 60020.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(375, '247619', '1', 'OKZ 122', 2893.000, 16.420, 47500.000, 47500.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(376, '33611', '2', 'ONL 340', 8757.000, 11.360, 99480.000, 99480.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(377, '247527', '1', 'OKZ 025', 4740.000, 16.420, 77830.000, 77830.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(378, '33610', '2', 'OKZ 025', 7014.000, 11.360, 79680.000, 79680.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(379, '247491', '1', 'ONK 063', 1252.000, 16.420, 20560.000, 20560.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(380, '33605', '2', 'ONK 063', 2888.000, 11.360, 32810.000, 32810.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(381, '286271', '1', 'OKZ 123', 3972.000, 16.420, 65220.000, 65220.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(382, '286174', '1', 'OKZ 122', 2708.000, 16.420, 44470.000, 44470.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(383, '286157', '1', 'OKZ 126', 3986.000, 16.420, 65450.000, 65450.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(384, '247276', '1', 'OKZ 025', 4487.000, 16.420, 73680.000, 73680.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(385, '247088', '1', 'OKZ 124', 4834.000, 16.420, 79370.000, 79370.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(386, '285868', '1', 'OKZ 123', 5024.000, 16.420, 82490.000, 82490.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(387, '247001', '1', 'OKZ 122', 4970.000, 16.420, 81610.000, 81610.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(388, '246994', '1', 'OJZ 729', 11827.000, 16.420, 194200.000, 194200.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(389, '285748', '1', 'OKZ 025', 4291.000, 16.420, 70460.000, 70460.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(390, '33563', '2', 'ONL 115', 14013.000, 11.360, 159190.000, 159190.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(391, '33548', '2', 'ONK 063', 10218.000, 11.360, 116080.000, 116080.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(392, '246806', '1', 'ONK 063', 5209.000, 16.420, 85530.000, 85530.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(393, '246799', '1', 'OKZ 126', 4215.000, 16.420, 69210.000, 69210.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(394, '246484', '1', 'OKZ 126', 670.000, 16.420, 11000.000, 11000.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(395, '246483', '1', 'OKZ 126', 4043.000, 16.420, 66390.000, 66390.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(396, '285164', '1', 'ONK 140', 15381.000, 16.420, 252560.000, 252560.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(397, '246431', '1', 'OKZ 122', 3533.000, 16.420, 58010.000, 58010.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(398, '246412', '1', 'OKZ 123', 5850.000, 16.420, 96060.000, 96060.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(399, '33500', '2', 'ONL 340', 11761.000, 11.360, 133600.000, 133600.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(400, '284797', '1', 'OKZ 123', 5061.000, 16.420, 83100.000, 83100.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(401, '284780', '1', 'OKZ 122', 3503.000, 16.420, 57520.000, 57520.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(402, '284774', '1', 'OKZ 125', 4915.000, 16.420, 80700.000, 80700.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03');
INSERT INTO `deta_factura` (`id`, `cod_factura`, `cod_insumo`, `placa_vehiculo`, `cantidad`, `valor_unit`, `subtotal`, `total_parcial`, `iva`, `created_at`, `updated_at`) VALUES
(403, '33459', '2', 'OJZ 750', 9847.000, 11.360, 111860.000, 111860.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(404, '284469', '1', 'OKZ 122', 3651.000, 16.420, 59950.000, 59950.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(405, '245739', '1', 'OKZ 122', 2579.000, 16.420, 42350.000, 42350.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(406, '33434', '2', 'ONL 340', 7320.000, 11.360, 83160.000, 83160.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(407, '245691', '1', 'OKZ 126', 6207.000, 16.420, 101920.000, 101920.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(408, '245671', '1', 'OKZ 123', 5704.000, 16.420, 93660.000, 93660.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(409, '245566', '1', 'OKZ 025', 2402.000, 16.420, 39440.000, 39440.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(410, '245357', '1', 'OKZ 122', 2995.000, 16.420, 49180.000, 49180.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(411, '33405', '2', 'ONL 115', 13087.000, 11.360, 148670.000, 148670.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(412, '245314', '1', 'OKZ 123', 6011.000, 16.420, 98700.000, 98700.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(413, '245215', '1', 'OKZ 025', 3985.000, 16.420, 65430.000, 65430.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(414, '33397', '2', 'OKZ 025', 7126.000, 11.360, 80950.000, 80950.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(415, '284014', '1', 'OKZ 124', 5570.000, 16.420, 91460.000, 91460.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(416, '245149', '1', 'ONL 031', 4413.000, 16.420, 72460.000, 72460.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(417, '33384', '2', 'ONL 340', 6613.000, 11.360, 75120.000, 75120.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(418, '283882', '1', 'ONK 140', 6700.000, 16.420, 110010.000, 110010.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(419, '245069', '1', 'ONK 436', 7439.000, 16.420, 122150.000, 122150.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(420, '245041', '1', 'OKZ 122', 4867.000, 16.420, 79920.000, 79920.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(421, '245023', '1', 'OKZ 126', 4850.000, 16.420, 79640.000, 79640.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(422, '283572', '1', 'OKZ 025', 3354.000, 16.420, 55070.000, 55070.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(423, '244719', '1', 'OKZ 122', 5546.000, 16.420, 91070.000, 91070.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(424, '244556', '1', 'OTM 020', 15149.000, 16.420, 248750.000, 248750.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(425, '283309', '1', 'OKZ 123', 5248.000, 16.420, 86170.000, 86170.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(426, '244481', '1', 'OKZ 126', 4953.000, 16.420, 81330.000, 81330.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(427, '244466', '1', 'OJZ 729', 6057.000, 16.420, 99460.000, 99460.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(428, '33296', '2', 'OJZ 750', 14194.000, 11.360, 161240.000, 161240.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(429, '244133', '1', 'OKZ 122', 4634.000, 16.420, 76090.000, 76090.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(430, '244013', '1', 'ONL 031', 7432.000, 16.420, 122030.000, 122030.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(431, '282520', '1', 'OKZ 123', 5654.000, 16.420, 92840.000, 92840.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(432, '243869', '1', 'OKZ 126', 5623.000, 16.420, 92330.000, 92330.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(433, '243828', '1', 'OKZ 122', 4905.000, 16.420, 80540.000, 80540.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(434, '33251', '2', 'ONL 340', 10639.000, 11.360, 120860.000, 120860.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(435, '243681', '1', 'OKZ 122', 3325.000, 16.420, 54600.000, 54600.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(436, '243612', '1', 'OKZ 025', 3223.000, 16.420, 52920.000, 52920.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(437, '282187', '1', 'OKZ 126', 4338.000, 16.420, 71230.000, 71230.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(438, '243462', '1', 'OKZ 123', 5030.000, 16.420, 82590.000, 82590.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(439, '243459', '1', 'OJZ 729', 7454.000, 16.420, 122390.000, 122390.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(440, '33221', '2', 'ONL 115', 12763.000, 11.360, 144990.000, 144990.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(441, '281990', '1', 'OKZ 124', 5059.000, 16.420, 83070.000, 83070.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(442, '33212', '2', 'ONL 288', 17903.000, 11.360, 203380.000, 203380.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(443, '281923', '1', 'OTM 020', 8111.000, 16.420, 133180.000, 133180.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(444, '243222', '1', 'OKZ 025', 3924.000, 16.420, 64430.000, 64430.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(445, '243174', '1', 'OKZ 122', 2703.000, 16.420, 44380.000, 44380.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(446, '243107', '1', 'OKZ 123', 5151.000, 16.420, 84580.000, 84580.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(447, '243035', '1', 'ONK 140', 5940.000, 16.420, 97530.000, 97530.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(448, '33180', '2', 'OJZ 750', 10574.000, 11.360, 120120.000, 120120.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(449, '281669', '1', 'OKZ 125', 4234.000, 16.420, 69520.000, 69520.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(450, '242963', '1', 'OJZ 729', 15775.000, 16.420, 259030.000, 259030.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(451, '242881', '1', 'OKZ 122', 4803.000, 16.420, 78870.000, 78870.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(452, '242856', '1', 'OKZ 126', 5807.000, 16.420, 95350.000, 95350.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(453, '33165', '2', 'ONL 115', 11625.000, 11.360, 132060.000, 132060.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(454, '242595', '1', 'OKZ 123', 5253.000, 16.420, 86250.000, 86250.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(455, '242535', '1', 'OKZ 122', 4942.000, 16.420, 81150.000, 81150.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(456, '33128', '2', 'ONL 340', 7649.000, 11.360, 86890.000, 86890.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(457, '242338', '1', 'OKZ 126', 5280.000, 16.420, 86700.000, 86700.000, 0.000, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(458, '242250', '1', 'OKZ 122', 5048.000, 16.420, 82890.000, 82890.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(459, '242152', '1', 'OKZ 123', 4917.000, 16.420, 80740.000, 80740.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(460, '242040', '1', 'OKZ 126', 4854.000, 16.420, 79700.000, 79700.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(461, '280626', '1', 'OKZ 122', 3172.000, 16.420, 52080.000, 52080.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(462, '242002', '1', 'OKZ 025', 3661.000, 16.420, 60110.000, 60110.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(463, '33097', '2', 'OKZ 025', 14050.000, 11.360, 159610.000, 159610.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(464, '280407', '1', 'OKZ 123', 4966.000, 16.420, 81540.000, 81540.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(465, '280276', '1', 'OKZ 122', 5152.000, 16.420, 84600.000, 84600.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(466, '33078', '2', 'ONL 115', 11554.000, 11.360, 131250.000, 131250.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(467, '241712', '1', 'OKZ 025', 3684.000, 16.420, 60490.000, 60490.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(468, '33074', '2', 'OKZ 025', 8374.000, 11.360, 95130.000, 95130.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(469, '241458', '1', 'OKZ 122', 5049.000, 16.420, 82900.000, 82900.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(470, '241390', '1', 'OKZ 126', 6129.000, 16.420, 100640.000, 100640.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(471, '241268', '1', 'OKZ 123', 4001.000, 16.420, 65700.000, 65700.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(472, '33028', '2', 'ONL 288', 11072.000, 11.360, 125780.000, 125780.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(473, '241158', '1', 'OKZ 123', 3846.000, 16.420, 63150.000, 63150.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(474, '240994', '1', 'ONL 031', 7503.000, 16.420, 123200.000, 123200.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(475, '33010', '2', 'ONL 115', 16860.000, 11.360, 191530.000, 191530.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(476, '240986', '1', 'ONK 140', 11501.000, 16.420, 188850.000, 188850.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(477, '240906', '1', 'OKZ 025', 3343.000, 16.420, 54890.000, 54890.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(478, '279218', '1', 'OJZ 729', 7950.000, 16.420, 130540.000, 130540.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(479, '279208', '1', 'OKZ 126', 6672.000, 16.420, 109550.000, 109550.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(480, '240821', '1', 'OKZ 122', 5502.000, 16.420, 90340.000, 90340.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(481, '279032', '1', 'OKZ 125', 5584.000, 16.420, 91690.000, 91690.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(482, '240534', '1', 'ONK 140', 6143.000, 16.420, 100870.000, 100870.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(483, '240473', '1', 'OKZ 126', 4294.000, 16.420, 70510.000, 70510.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(484, '240450', '1', 'OKZ 122', 4669.000, 16.420, 76660.000, 76660.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(485, '32970', '2', 'ONL 340', 6311.000, 11.360, 71690.000, 71690.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(486, '240397', '1', 'OKZ 124', 6397.000, 16.420, 105040.000, 105040.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(487, '240309', '1', 'OKZ 126', 4985.000, 16.420, 81850.000, 81850.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(488, '240306', '1', 'OKZ 122', 2712.000, 16.420, 44530.000, 44530.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(489, '278534', '1', 'OKZ 122', 4432.000, 16.420, 72770.000, 72770.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(490, '240108', '1', 'OKZ 126', 4601.000, 16.420, 75550.000, 75550.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(491, '240018', '1', 'OJZ 729', 12422.000, 16.420, 203970.000, 203970.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(492, '278251', '1', 'OTM 020', 13960.000, 16.420, 229220.000, 229220.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(493, '32933', '2', 'ONI 876', 11198.000, 11.360, 127210.000, 127210.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(494, '32928', '2', 'ONL 340', 10802.000, 11.360, 122710.000, 122710.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(495, '278111', '1', 'OKZ 126', 6572.000, 16.420, 107910.000, 107910.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(496, '278110', '1', 'OKZ 025', 4381.000, 16.420, 71940.000, 71940.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(497, '239678', '1', 'OKZ 122', 6167.000, 16.420, 101260.000, 101260.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(498, '32909', '2', 'ONL 115', 14456.000, 11.360, 164220.000, 164220.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(499, '239466', '1', 'OKZ 025', 2302.000, 16.420, 37800.000, 37800.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(500, '277736', '1', 'OKZ 123', 3721.000, 16.420, 61100.000, 61100.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(501, '277493', '1', 'ONK 063', 3360.000, 16.420, 55170.000, 55170.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(502, '239228', '1', 'OKZ 122', 3282.000, 16.420, 53890.000, 53890.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(503, '239194', '1', 'OKZ 025', 4060.000, 16.420, 66670.000, 66670.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(504, '32878', '2', 'ONL 288', 11192.000, 11.360, 127140.000, 127140.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(505, '239180', '1', 'ONK 140', 10352.000, 16.420, 169980.000, 169980.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(506, '277418', '1', 'OKZ 123', 3693.000, 16.420, 60640.000, 60640.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(507, '239129', '1', 'OJZ 729', 6449.000, 16.420, 105890.000, 105890.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(508, '238975', '1', 'ONL 031', 4873.000, 16.420, 80010.000, 80010.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(509, '238925', '1', 'OKZ 123', 4474.000, 16.420, 73460.000, 73460.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(510, '277094', '1', 'OKZ 122', 4437.000, 16.420, 72860.000, 72860.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(511, '32845', '2', 'ONK 063', 3632.000, 11.360, 41260.000, 41260.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(512, '277075', '1', 'OKZ 025', 3874.000, 16.420, 63610.000, 63610.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(513, '32844', '2', 'ONK 063', 6872.000, 11.360, 78070.000, 78070.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(514, '32840', '2', 'ONL 115', 7560.000, 11.360, 85880.000, 85880.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(515, '32823', '2', 'ONL 340', 8281.000, 11.360, 94070.000, 94070.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(516, '276800', '1', 'OKZ 123', 3146.000, 16.420, 51660.000, 51660.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(517, '238557', '1', 'OKZ 122', 4655.000, 16.420, 76440.000, 76440.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(518, '238510', '1', 'OKZ 124', 5048.000, 16.420, 82890.000, 82890.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(519, '238463', '1', 'OJZ 729', 9241.000, 16.420, 151740.000, 151740.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(520, '238435', '1', 'OKZ 122', 2480.000, 16.420, 40720.000, 40720.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(521, '238426', '1', 'OKZ 123', 4770.000, 16.420, 78320.000, 78320.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(522, '238174', '1', 'OKZ 025', 4147.000, 16.420, 68090.000, 68090.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(523, '32800', '2', 'OKZ 025', 10484.000, 11.360, 119100.000, 119100.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(524, '276258', '1', 'OKZ 122', 3270.000, 16.420, 53690.000, 53690.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(525, '237992', '1', 'OTM 020', 13402.000, 16.420, 220060.000, 220060.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(526, '32790', '2', 'ONL 115', 10741.000, 11.360, 122020.000, 122020.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(527, '237869', '1', 'OKZ 126', 5665.000, 16.420, 93020.000, 93020.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(528, '237851', '1', 'OKZ 123', 5913.000, 16.420, 97090.000, 97090.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(529, '237827', '1', 'OKZ 122', 2759.000, 16.420, 45300.000, 45300.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(530, '237797', '1', 'OJZ 692', 10260.000, 16.420, 168470.000, 168470.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(531, '32755', '2', 'ONL 288', 9142.000, 11.360, 103850.000, 103850.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(532, '275705', '1', 'OKZ 122', 5230.000, 16.420, 85880.000, 85880.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(533, '32737', '2', 'OKZ 025', 10077.000, 11.360, 114470.000, 114470.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(534, '237564', '1', 'OKZ 025', 2620.000, 16.420, 43020.000, 43020.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(535, '32731', '2', 'ONL 340', 6706.000, 11.360, 76180.000, 76180.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(536, '237523', '1', 'OKZ 126', 3492.000, 16.420, 57340.000, 57340.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(537, '237471', '1', 'OJZ 729', 6093.000, 16.420, 100050.000, 100050.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(538, '32725', '2', 'OJZ 750', 9805.000, 11.360, 111380.000, 111380.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(539, '275281', '1', 'OKZ 122', 5801.000, 16.420, 95250.000, 95250.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(540, '275238', '1', 'OKZ 123', 3007.000, 16.420, 49370.000, 49370.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(541, '237090', '1', 'OKZ 126', 3283.000, 16.420, 53910.000, 53910.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(542, '32687', '2', 'ONL 115', 9615.000, 11.360, 109230.000, 109230.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(543, '32685', '2', 'ONL 115', 2603.000, 11.360, 29570.000, 29570.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(544, '32674', '2', 'ONL 340', 6949.000, 11.360, 78940.000, 78940.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(545, '236886', '1', 'OKZ 125', 5933.000, 16.420, 97420.000, 97420.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(546, '274636', '1', 'OKZ 122', 5512.000, 16.420, 90510.000, 90510.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(547, '274633', '1', 'OKZ 126', 4272.000, 16.420, 70150.000, 70150.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(548, '236764', '1', 'OKZ 123', 5021.000, 16.420, 82440.000, 82440.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(549, '236665', '1', 'OKZ 123', 5574.000, 16.420, 91530.000, 91530.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(550, '236657', '1', 'OKZ 025', 2647.000, 16.420, 43460.000, 43460.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(551, '236559', '1', 'OJZ 729', 8236.000, 16.420, 135240.000, 135240.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(552, '274306', '1', 'OKZ 025', 2160.000, 16.420, 35470.000, 35470.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(553, '236347', '1', 'OKZ 122', 3485.000, 16.420, 57220.000, 57220.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(554, '236297', '1', 'OKZ 123', 6279.000, 16.420, 103100.000, 103100.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(555, '236201', '1', 'OKZ 126', 5380.000, 16.420, 88340.000, 88340.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(556, '236034', '1', 'OKZ 124', 6167.000, 16.420, 101260.000, 101260.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(557, '273942', '1', 'OKZ 025', 3523.000, 16.420, 57850.000, 57850.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(558, '236003', '1', 'OKZ 122', 3011.000, 16.420, 49440.000, 49440.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(559, '235977', '1', 'OJZ 729', 8038.000, 16.420, 131980.000, 131980.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(560, '235963', '1', 'OKZ 122', 5248.000, 16.420, 86170.000, 86170.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(561, '273758', '1', 'ONK 436', 7127.000, 16.420, 117030.000, 117030.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(562, '32598', '2', 'ONL 288', 8790.000, 11.360, 99850.000, 99850.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(563, '32577', '2', 'ONL 340', 9176.000, 11.360, 104240.000, 104240.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(564, '235663', '1', 'OKZ 122', 6410.000, 16.420, 105250.000, 105250.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(565, '235522', '1', 'ONL 031', 5918.000, 16.420, 97170.000, 97170.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(566, '235379', '1', 'OKZ 126', 4807.000, 16.420, 78930.000, 78930.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(567, '32542', '2', 'OJZ 750', 10870.000, 11.360, 123480.000, 123480.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(568, '235245', '1', 'OKZ 025', 3669.000, 16.420, 60240.000, 60240.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(569, '32533', '2', 'OKZ 025', 15459.000, 11.360, 175610.000, 175610.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(570, '235194', '1', 'ONK 140', 14597.000, 16.370, 238950.000, 238950.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(571, '235076', '1', 'OKZ 122', 4964.000, 16.370, 81260.000, 81260.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(572, '32508', '2', 'ONL 288', 8349.000, 11.310, 94430.000, 94430.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(573, '235028', '1', 'OKZ 126', 5730.000, 16.370, 93800.000, 93800.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(574, '234951', '1', 'OKZ 122', 3280.000, 16.370, 53690.000, 53690.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(575, '234937', '1', 'OKZ 123', 5836.000, 16.370, 95540.000, 95540.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(576, '32504', '2', 'ONL 115', 13226.000, 11.310, 149590.000, 149590.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(577, '234808', '1', 'OKZ 126', 3842.000, 16.370, 62890.000, 62890.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(578, '234807', '1', 'OKZ 025', 4161.000, 16.370, 68120.000, 68120.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(579, '272691', '1', 'OKZ 122', 2877.000, 16.370, 47100.000, 47100.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(580, '32494', '2', 'ONL 340', 10466.000, 11.310, 118370.000, 118370.000, 0.000, '2025-09-08 20:59:53', '2025-09-08 20:59:53');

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
(8, 'FMCR7464', 'PAGO PROXIMO', 'PDF', 'documentos/FoIWd6uoVxSQQrS8K2a0.pdf', 'pdf', 26, 5, '2025-09-09 21:20:18', '2025-09-09 21:20:18'),
(9, 'FMCR7465', NULL, 'PDF', 'documentos/1WVYYCkfHcunQ3JzRxmS.pdf', 'pdf', 26, 5, '2025-09-09 21:20:38', '2025-09-09 21:20:38');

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
  `fecha` datetime NOT NULL,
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
(6, 'FMCR6635', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 5022800.000, 'facturas/factura_FMCR6635_1748640638.pdf', '2025-05-19 23:03:09', '2025-05-31 02:30:38'),
(8, 'FMCR6637', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 5573900.000, 'facturas/factura_FMCR6637_1748623887.pdf', '2025-05-19 21:08:47', '2025-05-30 21:51:27'),
(10, 'FMCR6632', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 1134676.250, 'facturas/factura_FMCR6632_1747673816.pdf', '2025-05-20 02:56:56', '2025-05-20 04:47:46'),
(11, 'FMCR6631', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 77000.000, 'facturas/factura_FMCR6631_1747679826.pdf', '2025-05-20 04:37:06', '2025-05-20 04:47:58'),
(12, 'FMCR6633', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 274700.000, 'facturas/factura_FMCR6633_1752851307.pdf', '2025-05-20 04:47:08', '2025-07-18 19:08:27'),
(13, 'FMCR6630', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 28000.000, 'facturas/factura_FMCR6630_1747681280.pdf', '2025-05-20 05:01:20', '2025-05-20 05:01:20'),
(14, 'FMCR6629', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 237800.000, 'facturas/factura_FMCR6629_1747686772.pdf', '2025-05-20 06:32:52', '2025-05-20 06:33:20'),
(15, 'FMCR6628', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 28000.000, 'facturas/factura_FMCR6628_1747686986.pdf', '2025-05-20 06:36:26', '2025-05-20 06:36:26'),
(16, 'FMCR6626', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 2064500.000, 'facturas/factura_FMCR6626_1747692271.pdf', '2025-05-20 08:04:31', '2025-05-20 08:04:31'),
(17, 'FMCR6625', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 621900.000, 'facturas/factura_FMCR6625_1747692928.pdf', '2025-05-20 08:15:28', '2025-05-20 08:15:28'),
(18, 'FMCR6154', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 2942100.000, 'facturas/factura_FMCR6154_1747745239.pdf', '2025-05-20 22:47:19', '2025-05-21 01:28:11'),
(19, 'FMCR6155', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 1422000.000, 'facturas/factura_FMCR6155_1747756671.pdf', '2025-05-21 01:57:51', '2025-05-21 01:57:51'),
(20, 'FMCR6156', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 2637300.000, 'facturas/factura_FMCR6156_1747833255.pdf', '2025-05-21 23:14:15', '2025-05-21 23:14:15'),
(21, 'FMCR6627', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 38500.000, 'facturas/factura_FMCR6627_1747938411.pdf', '2025-05-22 23:26:51', '2025-05-22 23:26:51'),
(22, 'FMCR6639', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 3233500.000, 'facturas/factura_FMCR6639_1747939454.pdf', '2025-05-22 23:44:14', '2025-05-22 23:44:14'),
(23, 'FMCR6638', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 1496500.000, 'facturas/factura_FMCR6638_1752851169.pdf', '2025-05-23 00:47:51', '2025-07-18 19:06:09'),
(24, 'FMCR6634', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 237800.000, 'facturas/factura_FMCR6634_1747948272.pdf', '2025-05-23 02:11:12', '2025-05-23 22:20:40'),
(25, 'FMCR6636', 'ESTACION DE SERVICIO LA 25', '2025-04-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 1770500.000, 'facturas/factura_FMCR6636_1748003519.pdf', '2025-05-23 17:31:59', '2025-05-23 22:20:23'),
(27, 'FMCR6847', 'ESTACION DE SERVICIO LA 25', '2025-05-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 119800.000, 'facturas/factura_FMCR6847_1750436755.pdf', '2025-06-20 21:25:55', '2025-06-20 21:25:55'),
(28, 'FMCR6844', 'ESTACION DE SERVICIO LA 25', '2025-05-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 1697800.000, 'facturas/factura_FMCR6844_1750438401.pdf', '2025-06-20 21:53:21', '2025-06-20 21:53:21'),
(29, 'FMCR6837', 'ESTACION DE SERVICIO LA 25', '2025-05-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 366500.000, 'facturas/factura_FMCR6837_1750439449.pdf', '2025-06-20 22:10:49', '2025-06-20 22:10:49'),
(30, 'FMCR6848', 'ESTACION DE SERVICIO LA 25', '2025-05-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 773000.000, 'facturas/factura_FMCR6848_1750441261.pdf', '2025-06-20 22:41:01', '2025-06-20 22:41:01'),
(31, 'FMCR6845', 'ESTACION DE SERVICIO LA 25', '2025-05-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 54900.000, 'facturas/factura_FMCR6845_1750441517.pdf', '2025-06-20 22:45:17', '2025-06-20 22:45:17'),
(32, 'FMCR6846', 'ESTACION DE SERVICIO LA 25', '2025-05-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 20000.000, 'facturas/factura_FMCR6846_1750443679.pdf', '2025-06-20 23:21:19', '2025-06-21 00:39:18'),
(33, 'FMCR6841', 'ESTACION DE SERVICIO LA 25', '2025-05-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 1685200.000, 'facturas/factura_FMCR6841_1750446199.pdf', '2025-06-21 00:03:19', '2025-06-21 00:03:19'),
(34, 'FMCR6840', 'ESTACION DE SERVICIO LA 25', '2025-05-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 4476000.000, 'facturas/factura_FMCR6840_1750447863.pdf', '2025-06-21 00:31:03', '2025-06-21 00:31:03'),
(35, 'FMCR6842', 'ESTACION DE SERVICIO LA 25', '2025-05-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 327100.000, 'facturas/factura_FMCR6842_1750448684.pdf', '2025-06-21 00:44:44', '2025-06-21 00:44:44'),
(36, 'FMCR6849', 'ESTACION DE SERVICIO LA 25', '2025-05-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 3417400.000, 'facturas/factura_FMCR6849_1750452808.pdf', '2025-06-21 01:53:28', '2025-06-21 01:53:28'),
(37, 'FMCR6992', 'ESTACION DE SERVICIO LA 25', '2025-06-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 31736.250, 'facturas/factura_FMCR6992_1752596164.pdf', '2025-07-15 20:16:04', '2025-07-22 17:32:13'),
(38, 'FMCR7005', 'ESTACION DE SERVICIO LA 25', '2025-06-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 424900.000, 'facturas/factura_FMCR7005_1752849753.pdf', '2025-07-18 18:42:33', '2025-07-18 18:42:33'),
(39, 'FMCR7004', 'ESTACION DE SERVICIO LA 25', '2025-06-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 206500.000, 'facturas/factura_FMCR7004_1752850209.pdf', '2025-07-18 18:50:09', '2025-07-18 18:58:26'),
(40, 'FMCR7003', 'ESTACION DE SERVICIO LA 25', '2025-06-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 380000.000, 'facturas/factura_FMCR7003_1752850545.pdf', '2025-07-18 18:55:45', '2025-08-26 00:58:07'),
(41, 'FMCR7002', 'ESTACION DE SERVICIO LA 25', '2025-06-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 490800.000, 'facturas/factura_FMCR7002_1752859622.pdf', '2025-07-18 21:27:02', '2025-07-18 21:27:02'),
(42, 'FMCR7001', 'ESTACION DE SERVICIO LA 25', '2025-06-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 36900.000, 'facturas/factura_FMCR7001_1752859924.pdf', '2025-07-18 21:32:04', '2025-08-26 00:58:54'),
(43, 'FMCR7000', 'ESTACION DE SERVICIO LA 25', '2025-06-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 2433800.000, 'facturas/factura_FMCR7000_1752866817.pdf', '2025-07-18 23:25:44', '2025-07-18 23:26:57'),
(44, 'FMCR6997', 'ESTACION DE SERVICIO LA 25', '2025-06-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 287600.000, 'facturas/factura_FMCR6997_1752867413.pdf', '2025-07-18 23:36:53', '2025-07-18 23:36:53'),
(45, 'FMCR6995', 'ESTACION DE SERVICIO LA 25', '2025-06-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 1283100.000, 'facturas/factura_FMCR6995_1753187472.pdf', '2025-07-22 16:31:12', '2025-07-22 16:31:12'),
(46, 'FMCR7272', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 375800.000, 'facturas/factura_FMCR7272_1756157918.pdf', '2025-08-26 01:38:38', '2025-08-26 01:38:38'),
(47, 'FMCR7271', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 238000.000, 'facturas/factura_FMCR7271_1756158648.pdf', '2025-08-26 01:46:39', '2025-08-26 01:50:48'),
(48, 'FMCR7270', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 250900.000, 'facturas/factura_FMCR7270_1756158616.pdf', '2025-08-26 01:50:16', '2025-08-26 01:50:16'),
(49, 'FMCR7269', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 638200.000, 'facturas/factura_FMCR7269_1756214356.pdf', '2025-08-26 17:19:16', '2025-08-26 17:19:16'),
(50, 'FMCR7273', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 499800.000, 'facturas/factura_FMCR7273_1756216123.pdf', '2025-08-26 17:27:34', '2025-08-26 17:48:43'),
(51, 'FMCR7265', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 555900.000, 'facturas/factura_FMCR7265_1756215443.pdf', '2025-08-26 17:37:23', '2025-08-26 17:37:23'),
(52, 'FMCR7266', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 28000.000, 'facturas/factura_FMCR7266_1756215715.pdf', '2025-08-26 17:41:55', '2025-08-26 17:41:55'),
(53, 'FMCR7267', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 90000.000, 'facturas/factura_FMCR7267_1756216000.pdf', '2025-08-26 17:46:40', '2025-08-26 17:46:40'),
(54, 'FMCR7274', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 522300.000, 'facturas/factura_FMCR7274_1756216416.pdf', '2025-08-26 17:53:36', '2025-08-26 17:53:36'),
(55, 'FMCR7275', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 84500.000, 'facturas/factura_FMCR7275_1756221067.pdf', '2025-08-26 19:11:07', '2025-08-26 19:11:07'),
(56, 'FMCR7276', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 250700.000, 'facturas/factura_FMCR7276_1756221351.pdf', '2025-08-26 19:14:46', '2025-08-26 19:15:51'),
(57, 'FMCR7277', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 28000.000, 'facturas/factura_FMCR7277_1756221730.pdf', '2025-08-26 19:21:39', '2025-08-26 19:22:10'),
(58, 'FMCR7278', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 382200.000, 'facturas/factura_FMCR7278_1756222278.pdf', '2025-08-26 19:31:18', '2025-08-26 19:31:18'),
(59, 'FMCR7280', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 66500.000, 'facturas/factura_FMCR7280_1756222623.pdf', '2025-08-26 19:36:16', '2025-08-26 19:37:03'),
(60, 'FMCR7281', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 2311200.000, 'facturas/factura_FMCR7281_1756228536.pdf', '2025-08-26 21:15:36', '2025-08-26 21:15:36'),
(61, 'FMCR7282', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 221400.000, 'facturas/factura_FMCR7282_1756228686.pdf', '2025-08-26 21:18:06', '2025-08-26 22:19:42'),
(63, 'FMCR7268', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 38500.000, 'facturas/factura_FMCR7268_1756238561.pdf', '2025-08-27 00:02:41', '2025-08-27 00:02:41'),
(64, 'FMCR7464', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 413000.000, 'facturas/factura_FMCR7464_1757082274.pdf', '2025-09-05 18:24:34', '2025-09-05 18:25:25'),
(65, 'FMCR7465', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 38500.000, 'facturas/factura_FMCR7465_1757083234.pdf', '2025-09-05 18:40:34', '2025-09-05 18:41:21'),
(66, 'FMCR7466', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 26366.250, 'facturas/factura_FMCR7466_1757083564.pdf', '2025-09-05 18:46:04', '2025-09-05 18:56:18'),
(67, 'FMCR7468', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 38500.000, 'facturas/factura_FMCR7468_1757096495.pdf', '2025-09-05 22:21:35', '2025-09-05 22:21:35'),
(68, 'FMCR7470', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 250700.000, 'facturas/factura_FMCR7470_1757096887.pdf', '2025-09-05 22:28:07', '2025-09-05 22:28:07'),
(69, 'FMCR7472', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 33800.000, 'facturas/factura_FMCR7472_1757097040.pdf', '2025-09-05 22:30:40', '2025-09-05 22:30:40'),
(70, 'FMCR7473', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 657600.000, 'facturas/factura_FMCR7473_1757097243.pdf', '2025-09-05 22:34:03', '2025-09-05 22:34:03'),
(72, 'FMCR7475', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 1581000.000, 'facturas/factura_FMCR7475_1757098880.pdf', '2025-09-05 23:01:20', '2025-09-05 23:02:12'),
(73, 'FMCR7476', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 349600.000, 'facturas/factura_FMCR7476_1757099334.pdf', '2025-09-05 23:08:54', '2025-09-05 23:08:54'),
(74, 'FMCR7477', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 686700.000, 'facturas/factura_FMCR7477_1757100857.pdf', '2025-09-05 23:34:17', '2025-09-05 23:34:17'),
(75, 'FMCR7478', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 119000.000, 'facturas/factura_FMCR7478_1757101029.pdf', '2025-09-05 23:37:09', '2025-09-05 23:37:09'),
(76, '33910', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 71350.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(77, '289873', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 92080.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(78, '250451', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 52250.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(79, '33888', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 60450.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(80, '250435', 'ESTACION DE SERVICIO LA 25', '2025-07-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 83100.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(81, '250344', 'ESTACION DE SERVICIO LA 25', '2025-07-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 55960.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(82, '289630', 'ESTACION DE SERVICIO LA 25', '2025-07-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 58520.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(83, '250275', 'ESTACION DE SERVICIO LA 25', '2025-07-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 89140.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(84, '33858', 'ESTACION DE SERVICIO LA 25', '2025-07-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 131820.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(85, '33856', 'ESTACION DE SERVICIO LA 25', '2025-07-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 152840.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(86, '250156', 'ESTACION DE SERVICIO LA 25', '2025-07-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 71080.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(87, '250071', 'ESTACION DE SERVICIO LA 25', '2025-07-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 60540.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(88, '249956', 'ESTACION DE SERVICIO LA 25', '2025-07-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 56160.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(89, '289033', 'ESTACION DE SERVICIO LA 25', '2025-07-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 71280.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(90, '249785', 'ESTACION DE SERVICIO LA 25', '2025-07-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 83360.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(91, '249743', 'ESTACION DE SERVICIO LA 25', '2025-07-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 251290.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(92, '249705', 'ESTACION DE SERVICIO LA 25', '2025-07-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 200010.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(93, '249663', 'ESTACION DE SERVICIO LA 25', '2025-07-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 97980.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(94, '288636', 'ESTACION DE SERVICIO LA 25', '2025-07-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 39880.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(95, '249618', 'ESTACION DE SERVICIO LA 25', '2025-07-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 68820.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(96, '33785', 'ESTACION DE SERVICIO LA 25', '2025-07-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 101260.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(97, '249563', 'ESTACION DE SERVICIO LA 25', '2025-07-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 55300.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(98, '33784', 'ESTACION DE SERVICIO LA 25', '2025-07-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 91550.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(99, '249438', 'ESTACION DE SERVICIO LA 25', '2025-07-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 56170.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(100, '249369', 'ESTACION DE SERVICIO LA 25', '2025-07-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 45710.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(101, '249277', 'ESTACION DE SERVICIO LA 25', '2025-07-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 99360.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(102, '249186', 'ESTACION DE SERVICIO LA 25', '2025-07-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 98520.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(103, '249119', 'ESTACION DE SERVICIO LA 25', '2025-07-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 77090.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(104, '249073', 'ESTACION DE SERVICIO LA 25', '2025-07-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 113360.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(105, '33724', 'ESTACION DE SERVICIO LA 25', '2025-07-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 107050.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(106, '287844', 'ESTACION DE SERVICIO LA 25', '2025-07-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 71560.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(107, '248739', 'ESTACION DE SERVICIO LA 25', '2025-07-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 82250.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(108, '33710', 'ESTACION DE SERVICIO LA 25', '2025-07-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 123780.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(109, '248666', 'ESTACION DE SERVICIO LA 25', '2025-07-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 47650.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(110, '33706', 'ESTACION DE SERVICIO LA 25', '2025-07-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 166650.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(111, '248621', 'ESTACION DE SERVICIO LA 25', '2025-07-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 48340.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(112, '248598', 'ESTACION DE SERVICIO LA 25', '2025-07-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 164300.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(113, '248587', 'ESTACION DE SERVICIO LA 25', '2025-07-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 72530.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(114, '33701', 'ESTACION DE SERVICIO LA 25', '2025-07-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 55030.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(115, '287563', 'ESTACION DE SERVICIO LA 25', '2025-07-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 55120.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(116, '287328', 'ESTACION DE SERVICIO LA 25', '2025-07-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 64150.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(117, '248285', 'ESTACION DE SERVICIO LA 25', '2025-07-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 95660.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(118, '287059', 'ESTACION DE SERVICIO LA 25', '2025-07-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 90200.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(119, '33655', 'ESTACION DE SERVICIO LA 25', '2025-07-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 71200.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(120, '286878', 'ESTACION DE SERVICIO LA 25', '2025-07-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 87520.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(121, '247893', 'ESTACION DE SERVICIO LA 25', '2025-07-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 81530.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(122, '247809', 'ESTACION DE SERVICIO LA 25', '2025-07-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 107780.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(123, '247749', 'ESTACION DE SERVICIO LA 25', '2025-07-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 77980.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(124, '247746', 'ESTACION DE SERVICIO LA 25', '2025-07-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 49970.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(125, '247640', 'ESTACION DE SERVICIO LA 25', '2025-07-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 60020.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(126, '247619', 'ESTACION DE SERVICIO LA 25', '2025-07-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 47500.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(127, '33611', 'ESTACION DE SERVICIO LA 25', '2025-07-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 99480.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(128, '247527', 'ESTACION DE SERVICIO LA 25', '2025-07-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 77830.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(129, '33610', 'ESTACION DE SERVICIO LA 25', '2025-07-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 79680.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(130, '247491', 'ESTACION DE SERVICIO LA 25', '2025-07-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 20560.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(131, '33605', 'ESTACION DE SERVICIO LA 25', '2025-07-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 32810.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(132, '286271', 'ESTACION DE SERVICIO LA 25', '2025-07-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 65220.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(133, '286174', 'ESTACION DE SERVICIO LA 25', '2025-07-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 44470.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(134, '286157', 'ESTACION DE SERVICIO LA 25', '2025-07-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 65450.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(135, '247276', 'ESTACION DE SERVICIO LA 25', '2025-07-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 73680.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(136, '247088', 'ESTACION DE SERVICIO LA 25', '2025-07-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 79370.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(137, '285868', 'ESTACION DE SERVICIO LA 25', '2025-07-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 82490.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(138, '247001', 'ESTACION DE SERVICIO LA 25', '2025-07-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 81610.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(139, '246994', 'ESTACION DE SERVICIO LA 25', '2025-07-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 194200.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(140, '285748', 'ESTACION DE SERVICIO LA 25', '2025-07-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 70460.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(141, '33563', 'ESTACION DE SERVICIO LA 25', '2025-07-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 159190.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(142, '33548', 'ESTACION DE SERVICIO LA 25', '2025-07-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 116080.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(143, '246806', 'ESTACION DE SERVICIO LA 25', '2025-07-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 85530.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(144, '246799', 'ESTACION DE SERVICIO LA 25', '2025-07-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 69210.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(145, '246484', 'ESTACION DE SERVICIO LA 25', '2025-07-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 11000.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(146, '246483', 'ESTACION DE SERVICIO LA 25', '2025-07-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 66390.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(147, '285164', 'ESTACION DE SERVICIO LA 25', '2025-07-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 252560.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(148, '246431', 'ESTACION DE SERVICIO LA 25', '2025-07-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 58010.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(149, '246412', 'ESTACION DE SERVICIO LA 25', '2025-07-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 96060.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(150, '33500', 'ESTACION DE SERVICIO LA 25', '2025-07-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 133600.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(151, '284797', 'ESTACION DE SERVICIO LA 25', '2025-07-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 83100.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(152, '284780', 'ESTACION DE SERVICIO LA 25', '2025-07-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 57520.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(153, '284774', 'ESTACION DE SERVICIO LA 25', '2025-07-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 80700.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(154, '33459', 'ESTACION DE SERVICIO LA 25', '2025-07-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 111860.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(155, '284469', 'ESTACION DE SERVICIO LA 25', '2025-07-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 59950.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(156, '245739', 'ESTACION DE SERVICIO LA 25', '2025-07-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 42350.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(157, '33434', 'ESTACION DE SERVICIO LA 25', '2025-07-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 83160.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(158, '245691', 'ESTACION DE SERVICIO LA 25', '2025-07-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 101920.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(159, '245671', 'ESTACION DE SERVICIO LA 25', '2025-07-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 93660.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(160, '245566', 'ESTACION DE SERVICIO LA 25', '2025-07-12 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 39440.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(161, '245357', 'ESTACION DE SERVICIO LA 25', '2025-07-12 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 49180.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(162, '33405', 'ESTACION DE SERVICIO LA 25', '2025-07-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 148670.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(163, '245314', 'ESTACION DE SERVICIO LA 25', '2025-07-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 98700.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(164, '245215', 'ESTACION DE SERVICIO LA 25', '2025-07-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 65430.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(165, '33397', 'ESTACION DE SERVICIO LA 25', '2025-07-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 80950.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(166, '284014', 'ESTACION DE SERVICIO LA 25', '2025-07-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 91460.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(167, '245149', 'ESTACION DE SERVICIO LA 25', '2025-07-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 72460.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(168, '33384', 'ESTACION DE SERVICIO LA 25', '2025-07-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 75120.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(169, '283882', 'ESTACION DE SERVICIO LA 25', '2025-07-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 110010.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(170, '245069', 'ESTACION DE SERVICIO LA 25', '2025-07-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 122150.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(171, '245041', 'ESTACION DE SERVICIO LA 25', '2025-07-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 79920.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(172, '245023', 'ESTACION DE SERVICIO LA 25', '2025-07-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 79640.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(173, '283572', 'ESTACION DE SERVICIO LA 25', '2025-07-10 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 55070.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(174, '244719', 'ESTACION DE SERVICIO LA 25', '2025-07-10 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 91070.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(175, '244556', 'ESTACION DE SERVICIO LA 25', '2025-07-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 248750.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(176, '283309', 'ESTACION DE SERVICIO LA 25', '2025-07-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 86170.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(177, '244481', 'ESTACION DE SERVICIO LA 25', '2025-07-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 81330.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(178, '244466', 'ESTACION DE SERVICIO LA 25', '2025-07-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 99460.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(179, '33296', 'ESTACION DE SERVICIO LA 25', '2025-07-08 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 161240.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(180, '244133', 'ESTACION DE SERVICIO LA 25', '2025-07-08 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 76090.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(181, '244013', 'ESTACION DE SERVICIO LA 25', '2025-07-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 122030.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(182, '282520', 'ESTACION DE SERVICIO LA 25', '2025-07-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 92840.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(183, '243869', 'ESTACION DE SERVICIO LA 25', '2025-07-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 92330.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(184, '243828', 'ESTACION DE SERVICIO LA 25', '2025-07-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 80540.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(185, '33251', 'ESTACION DE SERVICIO LA 25', '2025-07-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 120860.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(186, '243681', 'ESTACION DE SERVICIO LA 25', '2025-07-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 54600.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(187, '243612', 'ESTACION DE SERVICIO LA 25', '2025-07-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 52920.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(188, '282187', 'ESTACION DE SERVICIO LA 25', '2025-07-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 71230.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(189, '243462', 'ESTACION DE SERVICIO LA 25', '2025-07-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 82590.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(190, '243459', 'ESTACION DE SERVICIO LA 25', '2025-07-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 122390.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(191, '33221', 'ESTACION DE SERVICIO LA 25', '2025-07-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 144990.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(192, '281990', 'ESTACION DE SERVICIO LA 25', '2025-07-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 83070.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(193, '33212', 'ESTACION DE SERVICIO LA 25', '2025-07-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 203380.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(194, '281923', 'ESTACION DE SERVICIO LA 25', '2025-07-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 133180.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(195, '243222', 'ESTACION DE SERVICIO LA 25', '2025-07-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 64430.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(196, '243174', 'ESTACION DE SERVICIO LA 25', '2025-07-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 44380.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(197, '243107', 'ESTACION DE SERVICIO LA 25', '2025-07-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 84580.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(198, '243035', 'ESTACION DE SERVICIO LA 25', '2025-07-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 97530.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(199, '33180', 'ESTACION DE SERVICIO LA 25', '2025-07-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 120120.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(200, '281669', 'ESTACION DE SERVICIO LA 25', '2025-07-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 69520.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(201, '242963', 'ESTACION DE SERVICIO LA 25', '2025-07-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 259030.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(202, '242881', 'ESTACION DE SERVICIO LA 25', '2025-07-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 78870.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(203, '242856', 'ESTACION DE SERVICIO LA 25', '2025-07-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 95350.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(204, '33165', 'ESTACION DE SERVICIO LA 25', '2025-07-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 132060.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(205, '242595', 'ESTACION DE SERVICIO LA 25', '2025-07-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 86250.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(206, '242535', 'ESTACION DE SERVICIO LA 25', '2025-07-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 81150.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(207, '33128', 'ESTACION DE SERVICIO LA 25', '2025-07-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 86890.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(208, '242338', 'ESTACION DE SERVICIO LA 25', '2025-07-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 86700.000, NULL, '2025-09-08 20:58:03', '2025-09-08 20:58:03'),
(209, '242250', 'ESTACION DE SERVICIO LA 25', '2025-06-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 82890.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(210, '242152', 'ESTACION DE SERVICIO LA 25', '2025-06-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 80740.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(211, '242040', 'ESTACION DE SERVICIO LA 25', '2025-06-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 79700.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(212, '280626', 'ESTACION DE SERVICIO LA 25', '2025-06-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 52080.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(213, '242002', 'ESTACION DE SERVICIO LA 25', '2025-06-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 60110.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(214, '33097', 'ESTACION DE SERVICIO LA 25', '2025-06-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 159610.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(215, '280407', 'ESTACION DE SERVICIO LA 25', '2025-06-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 81540.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(216, '280276', 'ESTACION DE SERVICIO LA 25', '2025-06-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 84600.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(217, '33078', 'ESTACION DE SERVICIO LA 25', '2025-06-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 131250.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(218, '241712', 'ESTACION DE SERVICIO LA 25', '2025-06-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 60490.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(219, '33074', 'ESTACION DE SERVICIO LA 25', '2025-06-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 95130.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(220, '241458', 'ESTACION DE SERVICIO LA 25', '2025-06-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 82900.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(221, '241390', 'ESTACION DE SERVICIO LA 25', '2025-06-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 100640.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(222, '241268', 'ESTACION DE SERVICIO LA 25', '2025-06-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 65700.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(223, '33028', 'ESTACION DE SERVICIO LA 25', '2025-06-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 125780.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(224, '241158', 'ESTACION DE SERVICIO LA 25', '2025-06-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 63150.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(225, '240994', 'ESTACION DE SERVICIO LA 25', '2025-06-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 123200.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(226, '33010', 'ESTACION DE SERVICIO LA 25', '2025-06-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 191530.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(227, '240986', 'ESTACION DE SERVICIO LA 25', '2025-06-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 188850.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(228, '240906', 'ESTACION DE SERVICIO LA 25', '2025-06-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 54890.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(229, '279218', 'ESTACION DE SERVICIO LA 25', '2025-06-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 130540.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(230, '279208', 'ESTACION DE SERVICIO LA 25', '2025-06-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 109550.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(231, '240821', 'ESTACION DE SERVICIO LA 25', '2025-06-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 90340.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(232, '279032', 'ESTACION DE SERVICIO LA 25', '2025-06-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 91690.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(233, '240534', 'ESTACION DE SERVICIO LA 25', '2025-06-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 100870.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(234, '240473', 'ESTACION DE SERVICIO LA 25', '2025-06-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 70510.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(235, '240450', 'ESTACION DE SERVICIO LA 25', '2025-06-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 76660.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(236, '32970', 'ESTACION DE SERVICIO LA 25', '2025-06-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 71690.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(237, '240397', 'ESTACION DE SERVICIO LA 25', '2025-06-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 105040.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(238, '240309', 'ESTACION DE SERVICIO LA 25', '2025-06-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 81850.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(239, '240306', 'ESTACION DE SERVICIO LA 25', '2025-06-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 44530.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(240, '278534', 'ESTACION DE SERVICIO LA 25', '2025-06-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 72770.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(241, '240108', 'ESTACION DE SERVICIO LA 25', '2025-06-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 75550.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(242, '240018', 'ESTACION DE SERVICIO LA 25', '2025-06-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 203970.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(243, '278251', 'ESTACION DE SERVICIO LA 25', '2025-06-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 229220.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(244, '32933', 'ESTACION DE SERVICIO LA 25', '2025-06-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 127210.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(245, '32928', 'ESTACION DE SERVICIO LA 25', '2025-06-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 122710.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(246, '278111', 'ESTACION DE SERVICIO LA 25', '2025-06-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 107910.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(247, '278110', 'ESTACION DE SERVICIO LA 25', '2025-06-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 71940.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(248, '239678', 'ESTACION DE SERVICIO LA 25', '2025-06-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 101260.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(249, '32909', 'ESTACION DE SERVICIO LA 25', '2025-06-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 164220.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(250, '239466', 'ESTACION DE SERVICIO LA 25', '2025-06-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 37800.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(251, '277736', 'ESTACION DE SERVICIO LA 25', '2025-06-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 61100.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(252, '277493', 'ESTACION DE SERVICIO LA 25', '2025-06-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 55170.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(253, '239228', 'ESTACION DE SERVICIO LA 25', '2025-06-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 53890.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(254, '239194', 'ESTACION DE SERVICIO LA 25', '2025-06-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 66670.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(255, '32878', 'ESTACION DE SERVICIO LA 25', '2025-06-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 127140.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(256, '239180', 'ESTACION DE SERVICIO LA 25', '2025-06-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 169980.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(257, '277418', 'ESTACION DE SERVICIO LA 25', '2025-06-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 60640.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(258, '239129', 'ESTACION DE SERVICIO LA 25', '2025-06-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 105890.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(259, '238975', 'ESTACION DE SERVICIO LA 25', '2025-06-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 80010.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(260, '238925', 'ESTACION DE SERVICIO LA 25', '2025-06-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 73460.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(261, '277094', 'ESTACION DE SERVICIO LA 25', '2025-06-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 72860.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(262, '32845', 'ESTACION DE SERVICIO LA 25', '2025-06-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 41260.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(263, '277075', 'ESTACION DE SERVICIO LA 25', '2025-06-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 63610.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(264, '32844', 'ESTACION DE SERVICIO LA 25', '2025-06-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 78070.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(265, '32840', 'ESTACION DE SERVICIO LA 25', '2025-06-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 85880.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(266, '32823', 'ESTACION DE SERVICIO LA 25', '2025-06-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 94070.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(267, '276800', 'ESTACION DE SERVICIO LA 25', '2025-06-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 51660.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(268, '238557', 'ESTACION DE SERVICIO LA 25', '2025-06-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 76440.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(269, '238510', 'ESTACION DE SERVICIO LA 25', '2025-06-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 82890.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53');
INSERT INTO `encabezado_factura` (`id`, `codigo_factura`, `proveedor_name`, `fecha`, `proveedor_tel`, `recibio_cliente`, `total_pagar`, `pdf_url`, `created_at`, `updated_at`) VALUES
(270, '238463', 'ESTACION DE SERVICIO LA 25', '2025-06-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 151740.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(271, '238435', 'ESTACION DE SERVICIO LA 25', '2025-06-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 40720.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(272, '238426', 'ESTACION DE SERVICIO LA 25', '2025-06-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 78320.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(273, '238174', 'ESTACION DE SERVICIO LA 25', '2025-06-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 68090.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(274, '32800', 'ESTACION DE SERVICIO LA 25', '2025-06-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 119100.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(275, '276258', 'ESTACION DE SERVICIO LA 25', '2025-06-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 53690.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(276, '237992', 'ESTACION DE SERVICIO LA 25', '2025-06-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 220060.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(277, '32790', 'ESTACION DE SERVICIO LA 25', '2025-06-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 122020.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(278, '237869', 'ESTACION DE SERVICIO LA 25', '2025-06-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 93020.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(279, '237851', 'ESTACION DE SERVICIO LA 25', '2025-06-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 97090.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(280, '237827', 'ESTACION DE SERVICIO LA 25', '2025-06-12 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 45300.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(281, '237797', 'ESTACION DE SERVICIO LA 25', '2025-06-12 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 168470.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(282, '32755', 'ESTACION DE SERVICIO LA 25', '2025-06-12 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 103850.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(283, '275705', 'ESTACION DE SERVICIO LA 25', '2025-06-12 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 85880.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(284, '32737', 'ESTACION DE SERVICIO LA 25', '2025-06-12 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 114470.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(285, '237564', 'ESTACION DE SERVICIO LA 25', '2025-06-12 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 43020.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(286, '32731', 'ESTACION DE SERVICIO LA 25', '2025-06-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 76180.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(287, '237523', 'ESTACION DE SERVICIO LA 25', '2025-06-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 57340.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(288, '237471', 'ESTACION DE SERVICIO LA 25', '2025-06-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 100050.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(289, '32725', 'ESTACION DE SERVICIO LA 25', '2025-06-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 111380.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(290, '275281', 'ESTACION DE SERVICIO LA 25', '2025-06-10 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 95250.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(291, '275238', 'ESTACION DE SERVICIO LA 25', '2025-06-10 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 49370.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(292, '237090', 'ESTACION DE SERVICIO LA 25', '2025-06-10 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 53910.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(293, '32687', 'ESTACION DE SERVICIO LA 25', '2025-06-10 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 109230.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(294, '32685', 'ESTACION DE SERVICIO LA 25', '2025-06-10 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 29570.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(295, '32674', 'ESTACION DE SERVICIO LA 25', '2025-06-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 78940.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(296, '236886', 'ESTACION DE SERVICIO LA 25', '2025-06-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 97420.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(297, '274636', 'ESTACION DE SERVICIO LA 25', '2025-06-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 90510.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(298, '274633', 'ESTACION DE SERVICIO LA 25', '2025-06-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 70150.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(299, '236764', 'ESTACION DE SERVICIO LA 25', '2025-06-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 82440.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(300, '236665', 'ESTACION DE SERVICIO LA 25', '2025-06-08 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 91530.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(301, '236657', 'ESTACION DE SERVICIO LA 25', '2025-06-08 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 43460.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(302, '236559', 'ESTACION DE SERVICIO LA 25', '2025-06-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 135240.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(303, '274306', 'ESTACION DE SERVICIO LA 25', '2025-06-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 35470.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(304, '236347', 'ESTACION DE SERVICIO LA 25', '2025-06-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 57220.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(305, '236297', 'ESTACION DE SERVICIO LA 25', '2025-06-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 103100.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(306, '236201', 'ESTACION DE SERVICIO LA 25', '2025-06-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 88340.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(307, '236034', 'ESTACION DE SERVICIO LA 25', '2025-06-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 101260.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(308, '273942', 'ESTACION DE SERVICIO LA 25', '2025-06-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 57850.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(309, '236003', 'ESTACION DE SERVICIO LA 25', '2025-06-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 49440.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(310, '235977', 'ESTACION DE SERVICIO LA 25', '2025-06-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 131980.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(311, '235963', 'ESTACION DE SERVICIO LA 25', '2025-06-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 86170.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(312, '273758', 'ESTACION DE SERVICIO LA 25', '2025-06-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 117030.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(313, '32598', 'ESTACION DE SERVICIO LA 25', '2025-06-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 99850.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(314, '32577', 'ESTACION DE SERVICIO LA 25', '2025-06-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 104240.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(315, '235663', 'ESTACION DE SERVICIO LA 25', '2025-06-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 105250.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(316, '235522', 'ESTACION DE SERVICIO LA 25', '2025-06-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 97170.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(317, '235379', 'ESTACION DE SERVICIO LA 25', '2025-06-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 78930.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(318, '32542', 'ESTACION DE SERVICIO LA 25', '2025-06-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 123480.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(319, '235245', 'ESTACION DE SERVICIO LA 25', '2025-06-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 60240.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(320, '32533', 'ESTACION DE SERVICIO LA 25', '2025-06-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 175610.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(321, '235194', 'ESTACION DE SERVICIO LA 25', '2025-06-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 238950.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(322, '235076', 'ESTACION DE SERVICIO LA 25', '2025-06-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 81260.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(323, '32508', 'ESTACION DE SERVICIO LA 25', '2025-06-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 94430.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(324, '235028', 'ESTACION DE SERVICIO LA 25', '2025-06-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 93800.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(325, '234951', 'ESTACION DE SERVICIO LA 25', '2025-06-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 53690.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(326, '234937', 'ESTACION DE SERVICIO LA 25', '2025-06-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 95540.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(327, '32504', 'ESTACION DE SERVICIO LA 25', '2025-06-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 149590.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(328, '234808', 'ESTACION DE SERVICIO LA 25', '2025-06-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 62890.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(329, '234807', 'ESTACION DE SERVICIO LA 25', '2025-06-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 68120.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(330, '272691', 'ESTACION DE SERVICIO LA 25', '2025-06-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 47100.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(331, '32494', 'ESTACION DE SERVICIO LA 25', '2025-06-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 118370.000, NULL, '2025-09-08 20:59:53', '2025-09-08 20:59:53'),
(332, '299252', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 80280.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(333, '299111', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 72820.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(334, '299087', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 55200.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(335, '299081', 'ESTACION DE SERVICIO LA 25', '2025-08-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 78220.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(336, '258043', 'ESTACION DE SERVICIO LA 25', '2025-08-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 182390.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(337, '34715', 'ESTACION DE SERVICIO LA 25', '2025-08-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 107390.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(338, '258037', 'ESTACION DE SERVICIO LA 25', '2025-08-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 44740.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(339, '34703', 'ESTACION DE SERVICIO LA 25', '2025-08-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 52890.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(340, '298786', 'ESTACION DE SERVICIO LA 25', '2025-08-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 93360.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(341, '34697', 'ESTACION DE SERVICIO LA 25', '2025-08-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 217260.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(342, '257777', 'ESTACION DE SERVICIO LA 25', '2025-08-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 84740.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(343, '257747', 'ESTACION DE SERVICIO LA 25', '2025-08-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 101460.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(344, '34684', 'ESTACION DE SERVICIO LA 25', '2025-08-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 151710.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(345, '298427', 'ESTACION DE SERVICIO LA 25', '2025-08-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 92990.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(346, '257528', 'ESTACION DE SERVICIO LA 25', '2025-08-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 75450.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(347, '298342', 'ESTACION DE SERVICIO LA 25', '2025-08-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 14960.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(348, '257405', 'ESTACION DE SERVICIO LA 25', '2025-08-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 87450.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(349, '257358', 'ESTACION DE SERVICIO LA 25', '2025-08-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 200010.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(350, '298162', 'ESTACION DE SERVICIO LA 25', '2025-08-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 205460.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(351, '257328', 'ESTACION DE SERVICIO LA 25', '2025-08-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 169780.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(352, '298105', 'ESTACION DE SERVICIO LA 25', '2025-08-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 50800.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(353, '34649', 'ESTACION DE SERVICIO LA 25', '2025-08-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 123940.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(354, '298016', 'ESTACION DE SERVICIO LA 25', '2025-08-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 19590.000, NULL, '2025-09-08 21:07:07', '2025-09-08 21:07:07'),
(355, '34637', 'ESTACION DE SERVICIO LA 25', '2025-08-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 144350.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(356, '257206', 'ESTACION DE SERVICIO LA 25', '2025-08-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 30720.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(357, '257184', 'ESTACION DE SERVICIO LA 25', '2025-08-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 86800.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(358, '297645', 'ESTACION DE SERVICIO LA 25', '2025-08-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 77440.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(359, '297631', 'ESTACION DE SERVICIO LA 25', '2025-08-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 51100.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(360, '256707', 'ESTACION DE SERVICIO LA 25', '2025-08-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 232950.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(361, '256685', 'ESTACION DE SERVICIO LA 25', '2025-08-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 75630.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(362, '256684', 'ESTACION DE SERVICIO LA 25', '2025-08-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 13920.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(363, '34588', 'ESTACION DE SERVICIO LA 25', '2025-08-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 32520.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(364, '256672', 'ESTACION DE SERVICIO LA 25', '2025-08-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 142740.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(365, '297303', 'ESTACION DE SERVICIO LA 25', '2025-08-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 97370.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(366, '256633', 'ESTACION DE SERVICIO LA 25', '2025-08-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 73460.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(367, '297172', 'ESTACION DE SERVICIO LA 25', '2025-08-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 92890.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(368, '256525', 'ESTACION DE SERVICIO LA 25', '2025-08-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 99230.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(369, '34566', 'ESTACION DE SERVICIO LA 25', '2025-08-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 76270.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(370, '34564', 'ESTACION DE SERVICIO LA 25', '2025-08-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 182480.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(371, '256496', 'ESTACION DE SERVICIO LA 25', '2025-08-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 166790.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(372, '256329', 'ESTACION DE SERVICIO LA 25', '2025-08-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 102720.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(373, '256317', 'ESTACION DE SERVICIO LA 25', '2025-08-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 85560.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(374, '256236', 'ESTACION DE SERVICIO LA 25', '2025-08-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 94480.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(375, '256233', 'ESTACION DE SERVICIO LA 25', '2025-08-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 27830.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(376, '256230', 'ESTACION DE SERVICIO LA 25', '2025-08-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 63810.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(377, '255988', 'ESTACION DE SERVICIO LA 25', '2025-08-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 61360.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(378, '296545', 'ESTACION DE SERVICIO LA 25', '2025-08-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 96010.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(379, '255982', 'ESTACION DE SERVICIO LA 25', '2025-08-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 75750.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(380, '255980', 'ESTACION DE SERVICIO LA 25', '2025-08-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 231510.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(381, '255936', 'ESTACION DE SERVICIO LA 25', '2025-08-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 40740.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(382, '34502', 'ESTACION DE SERVICIO LA 25', '2025-08-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 161810.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(383, '255712', 'ESTACION DE SERVICIO LA 25', '2025-08-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 79820.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(384, '34496', 'ESTACION DE SERVICIO LA 25', '2025-08-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 96290.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(385, '34495', 'ESTACION DE SERVICIO LA 25', '2025-08-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 97080.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(386, '255659', 'ESTACION DE SERVICIO LA 25', '2025-08-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 60150.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(387, '255648', 'ESTACION DE SERVICIO LA 25', '2025-08-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 72920.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(388, '255527', 'ESTACION DE SERVICIO LA 25', '2025-08-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 33630.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(389, '34476', 'ESTACION DE SERVICIO LA 25', '2025-08-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 133560.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(390, '295914', 'ESTACION DE SERVICIO LA 25', '2025-08-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 63400.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(391, '255397', 'ESTACION DE SERVICIO LA 25', '2025-08-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 63510.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(392, '255389', 'ESTACION DE SERVICIO LA 25', '2025-08-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 18830.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(393, '34466', 'ESTACION DE SERVICIO LA 25', '2025-08-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 95220.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(394, '255360', 'ESTACION DE SERVICIO LA 25', '2025-08-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 94910.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(395, '255242', 'ESTACION DE SERVICIO LA 25', '2025-08-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 42250.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(396, '34443', 'ESTACION DE SERVICIO LA 25', '2025-08-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 154350.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(397, '255068', 'ESTACION DE SERVICIO LA 25', '2025-08-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 66570.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(398, '295541', 'ESTACION DE SERVICIO LA 25', '2025-08-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 80880.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(399, '295294', 'ESTACION DE SERVICIO LA 25', '2025-08-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 95380.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(400, '295261', 'ESTACION DE SERVICIO LA 25', '2025-08-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 89130.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(401, '295254', 'ESTACION DE SERVICIO LA 25', '2025-08-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 76480.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(402, '254790', 'ESTACION DE SERVICIO LA 25', '2025-08-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 57620.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(403, '254776', 'ESTACION DE SERVICIO LA 25', '2025-08-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 47500.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(404, '254768', 'ESTACION DE SERVICIO LA 25', '2025-08-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 97960.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(405, '34376', 'ESTACION DE SERVICIO LA 25', '2025-08-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 103010.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(406, '254682', 'ESTACION DE SERVICIO LA 25', '2025-08-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 104020.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(407, '295138', 'ESTACION DE SERVICIO LA 25', '2025-08-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 76930.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(408, '34372', 'ESTACION DE SERVICIO LA 25', '2025-08-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 124610.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(409, '254517', 'ESTACION DE SERVICIO LA 25', '2025-08-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 46800.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(410, '254306', 'ESTACION DE SERVICIO LA 25', '2025-08-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 94530.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(411, '254289', 'ESTACION DE SERVICIO LA 25', '2025-08-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 39610.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(412, '294670', 'ESTACION DE SERVICIO LA 25', '2025-08-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 74510.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(413, '34322', 'ESTACION DE SERVICIO LA 25', '2025-08-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 108930.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(414, '254016', 'ESTACION DE SERVICIO LA 25', '2025-08-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 97580.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(415, '253995', 'ESTACION DE SERVICIO LA 25', '2025-08-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 42020.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(416, '294285', 'ESTACION DE SERVICIO LA 25', '2025-08-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 61460.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(417, '294083', 'ESTACION DE SERVICIO LA 25', '2025-08-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 92170.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(418, '34297', 'ESTACION DE SERVICIO LA 25', '2025-08-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 81130.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(419, '34292', 'ESTACION DE SERVICIO LA 25', '2025-08-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 168370.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(420, '293975', 'ESTACION DE SERVICIO LA 25', '2025-08-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 149390.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(421, '253746', 'ESTACION DE SERVICIO LA 25', '2025-08-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 40000.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(422, '253715', 'ESTACION DE SERVICIO LA 25', '2025-08-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 86140.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(423, '34265', 'ESTACION DE SERVICIO LA 25', '2025-08-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 133300.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(424, '253576', 'ESTACION DE SERVICIO LA 25', '2025-08-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 32760.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(425, '253458', 'ESTACION DE SERVICIO LA 25', '2025-08-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 82050.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(426, '34245', 'ESTACION DE SERVICIO LA 25', '2025-08-12 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 127360.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(427, '253285', 'ESTACION DE SERVICIO LA 25', '2025-08-12 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 71660.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(428, '293372', 'ESTACION DE SERVICIO LA 25', '2025-08-12 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 76700.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(429, '253200', 'ESTACION DE SERVICIO LA 25', '2025-08-12 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 124170.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(430, '253199', 'ESTACION DE SERVICIO LA 25', '2025-08-12 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 4890.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(431, '34193', 'ESTACION DE SERVICIO LA 25', '2025-08-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 128800.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(432, '293021', 'ESTACION DE SERVICIO LA 25', '2025-08-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 60230.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(433, '34179', 'ESTACION DE SERVICIO LA 25', '2025-08-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 114970.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(434, '252823', 'ESTACION DE SERVICIO LA 25', '2025-08-10 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 84200.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(435, '34165', 'ESTACION DE SERVICIO LA 25', '2025-08-10 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 144830.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(436, '252819', 'ESTACION DE SERVICIO LA 25', '2025-08-10 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 81050.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(437, '292823', 'ESTACION DE SERVICIO LA 25', '2025-08-10 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 104270.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(438, '252757', 'ESTACION DE SERVICIO LA 25', '2025-08-10 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 62020.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(439, '34158', 'ESTACION DE SERVICIO LA 25', '2025-08-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 95660.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(440, '292526', 'ESTACION DE SERVICIO LA 25', '2025-08-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 79900.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(441, '252513', 'ESTACION DE SERVICIO LA 25', '2025-08-08 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 57320.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(442, '292368', 'ESTACION DE SERVICIO LA 25', '2025-08-08 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 128290.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(443, '252347', 'ESTACION DE SERVICIO LA 25', '2025-08-08 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 181440.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(444, '252209', 'ESTACION DE SERVICIO LA 25', '2025-08-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 62050.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(445, '252137', 'ESTACION DE SERVICIO LA 25', '2025-08-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 90700.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(446, '292046', 'ESTACION DE SERVICIO LA 25', '2025-08-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 45630.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(447, '34097', 'ESTACION DE SERVICIO LA 25', '2025-08-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 73740.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(448, '251933', 'ESTACION DE SERVICIO LA 25', '2025-08-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 82630.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(449, '251876', 'ESTACION DE SERVICIO LA 25', '2025-08-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 110280.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(450, '291731', 'ESTACION DE SERVICIO LA 25', '2025-08-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 97120.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(451, '291729', 'ESTACION DE SERVICIO LA 25', '2025-08-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 160000.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(452, '291676', 'ESTACION DE SERVICIO LA 25', '2025-08-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 59160.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(453, '34055', 'ESTACION DE SERVICIO LA 25', '2025-08-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 126780.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(454, '251771', 'ESTACION DE SERVICIO LA 25', '2025-08-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 72410.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(455, '34043', 'ESTACION DE SERVICIO LA 25', '2025-08-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 172340.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(456, '34038', 'ESTACION DE SERVICIO LA 25', '2025-08-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 163180.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(457, '251665', 'ESTACION DE SERVICIO LA 25', '2025-08-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 174990.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(458, '251540', 'ESTACION DE SERVICIO LA 25', '2025-08-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 68240.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(459, '251539', 'ESTACION DE SERVICIO LA 25', '2025-08-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 50050.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(460, '251515', 'ESTACION DE SERVICIO LA 25', '2025-08-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 81080.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(461, '33995', 'ESTACION DE SERVICIO LA 25', '2025-08-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 200000.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(462, '251319', 'ESTACION DE SERVICIO LA 25', '2025-08-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 65960.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(463, '251288', 'ESTACION DE SERVICIO LA 25', '2025-08-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 57780.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(464, '33962', 'ESTACION DE SERVICIO LA 25', '2025-08-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 104980.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(465, '251242', 'ESTACION DE SERVICIO LA 25', '2025-08-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 55580.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(466, '290787', 'ESTACION DE SERVICIO LA 25', '2025-08-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 112540.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(467, '33960', 'ESTACION DE SERVICIO LA 25', '2025-08-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 55240.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(468, '290698', 'ESTACION DE SERVICIO LA 25', '2025-08-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 50700.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(469, '251027', 'ESTACION DE SERVICIO LA 25', '2025-08-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 74890.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(470, '251020', 'ESTACION DE SERVICIO LA 25', '2025-08-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 60130.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(471, '250987', 'ESTACION DE SERVICIO LA 25', '2025-08-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 83940.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(472, '33943', 'ESTACION DE SERVICIO LA 25', '2025-08-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 123190.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(473, '33939', 'ESTACION DE SERVICIO LA 25', '2025-08-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 84300.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(474, '33931', 'ESTACION DE SERVICIO LA 25', '2025-08-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 124810.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(475, '33919', 'ESTACION DE SERVICIO LA 25', '2025-08-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 32000.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(476, '290117', 'ESTACION DE SERVICIO LA 25', '2025-08-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 58870.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(477, '33914', 'ESTACION DE SERVICIO LA 25', '2025-08-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 200780.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(478, '250738', 'ESTACION DE SERVICIO LA 25', '2025-08-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 58550.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(479, '250730', 'ESTACION DE SERVICIO LA 25', '2025-08-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 54200.000, NULL, '2025-09-08 21:07:08', '2025-09-08 21:07:08'),
(480, '32489', 'ESTACION DE SERVICIO LA 25', '2025-05-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 112200.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(481, '234492', 'ESTACION DE SERVICIO LA 25', '2025-05-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 49700.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(482, '234472', 'ESTACION DE SERVICIO LA 25', '2025-05-31 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 79460.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(483, '234336', 'ESTACION DE SERVICIO LA 25', '2025-05-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 98960.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(484, '234325', 'ESTACION DE SERVICIO LA 25', '2025-05-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 102050.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(485, '272227', 'ESTACION DE SERVICIO LA 25', '2025-05-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 104640.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(486, '234215', 'ESTACION DE SERVICIO LA 25', '2025-05-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 106600.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(487, '272102', 'ESTACION DE SERVICIO LA 25', '2025-05-30 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 43200.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(488, '32425', 'ESTACION DE SERVICIO LA 25', '2025-05-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 98320.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(489, '233836', 'ESTACION DE SERVICIO LA 25', '2025-05-29 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 50470.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(490, '271732', 'ESTACION DE SERVICIO LA 25', '2025-05-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 77040.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(491, '271723', 'ESTACION DE SERVICIO LA 25', '2025-05-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 83370.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(492, '233773', 'ESTACION DE SERVICIO LA 25', '2025-05-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 96300.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(493, '32404', 'ESTACION DE SERVICIO LA 25', '2025-05-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 156350.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(494, '233659', 'ESTACION DE SERVICIO LA 25', '2025-05-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 196950.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(495, '32394', 'ESTACION DE SERVICIO LA 25', '2025-05-28 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 170110.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(496, '32386', 'ESTACION DE SERVICIO LA 25', '2025-05-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 126670.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(497, '32373', 'ESTACION DE SERVICIO LA 25', '2025-05-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 57240.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(498, '233415', 'ESTACION DE SERVICIO LA 25', '2025-05-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 97210.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(499, '233365', 'ESTACION DE SERVICIO LA 25', '2025-05-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 57110.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(500, '233254', 'ESTACION DE SERVICIO LA 25', '2025-05-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 85990.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(501, '233247', 'ESTACION DE SERVICIO LA 25', '2025-05-27 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 81980.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(502, '233034', 'ESTACION DE SERVICIO LA 25', '2025-05-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 91280.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(503, '32333', 'ESTACION DE SERVICIO LA 25', '2025-05-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 49960.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(504, '232981', 'ESTACION DE SERVICIO LA 25', '2025-05-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 91620.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(505, '232943', 'ESTACION DE SERVICIO LA 25', '2025-05-26 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 93640.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(506, '232836', 'ESTACION DE SERVICIO LA 25', '2025-05-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 61170.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(507, '232812', 'ESTACION DE SERVICIO LA 25', '2025-05-25 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 88320.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(508, '32315', 'ESTACION DE SERVICIO LA 25', '2025-05-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 116150.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(509, '232618', 'ESTACION DE SERVICIO LA 25', '2025-05-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 47690.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(510, '232617', 'ESTACION DE SERVICIO LA 25', '2025-05-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 56230.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(511, '232594', 'ESTACION DE SERVICIO LA 25', '2025-05-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 74520.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(512, '32302', 'ESTACION DE SERVICIO LA 25', '2025-05-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 69560.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(513, '232593', 'ESTACION DE SERVICIO LA 25', '2025-05-24 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 42860.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(514, '232544', 'ESTACION DE SERVICIO LA 25', '2025-05-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 85500.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(515, '270179', 'ESTACION DE SERVICIO LA 25', '2025-05-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 93550.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(516, '32279', 'ESTACION DE SERVICIO LA 25', '2025-05-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 84520.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(517, '232311', 'ESTACION DE SERVICIO LA 25', '2025-05-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 57410.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(518, '32278', 'ESTACION DE SERVICIO LA 25', '2025-05-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 175270.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(519, '232266', 'ESTACION DE SERVICIO LA 25', '2025-05-23 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 84800.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(520, '232140', 'ESTACION DE SERVICIO LA 25', '2025-05-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 80290.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(521, '232104', 'ESTACION DE SERVICIO LA 25', '2025-05-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 106910.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(522, '269757', 'ESTACION DE SERVICIO LA 25', '2025-05-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 55810.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(523, '269681', 'ESTACION DE SERVICIO LA 25', '2025-05-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 87140.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(524, '232004', 'ESTACION DE SERVICIO LA 25', '2025-05-22 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 54790.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(525, '32246', 'ESTACION DE SERVICIO LA 25', '2025-05-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 145580.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(526, '231974', 'ESTACION DE SERVICIO LA 25', '2025-05-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 99450.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(527, '32224', 'ESTACION DE SERVICIO LA 25', '2025-05-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 151790.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(528, '231733', 'ESTACION DE SERVICIO LA 25', '2025-05-21 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 80850.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(529, '32210', 'ESTACION DE SERVICIO LA 25', '2025-05-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 74960.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(530, '231504', 'ESTACION DE SERVICIO LA 25', '2025-05-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 103720.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(531, '231445', 'ESTACION DE SERVICIO LA 25', '2025-05-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 212810.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(532, '231434', 'ESTACION DE SERVICIO LA 25', '2025-05-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 160930.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(533, '231433', 'ESTACION DE SERVICIO LA 25', '2025-05-20 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 107400.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(534, '231215', 'ESTACION DE SERVICIO LA 25', '2025-05-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 135820.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(535, '231168', 'ESTACION DE SERVICIO LA 25', '2025-05-19 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 50700.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(536, '231051', 'ESTACION DE SERVICIO LA 25', '2025-05-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 108960.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(537, '231034', 'ESTACION DE SERVICIO LA 25', '2025-05-18 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 84550.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(538, '268520', 'ESTACION DE SERVICIO LA 25', '2025-05-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 256210.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(539, '268297', 'ESTACION DE SERVICIO LA 25', '2025-05-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 104780.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(540, '230763', 'ESTACION DE SERVICIO LA 25', '2025-05-17 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 81870.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(541, '32114', 'ESTACION DE SERVICIO LA 25', '2025-05-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 125960.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(542, '32105', 'ESTACION DE SERVICIO LA 25', '2025-05-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 110570.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21');
INSERT INTO `encabezado_factura` (`id`, `codigo_factura`, `proveedor_name`, `fecha`, `proveedor_tel`, `recibio_cliente`, `total_pagar`, `pdf_url`, `created_at`, `updated_at`) VALUES
(543, '230605', 'ESTACION DE SERVICIO LA 25', '2025-05-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 28520.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(544, '267913', 'ESTACION DE SERVICIO LA 25', '2025-05-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 96930.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(545, '230474', 'ESTACION DE SERVICIO LA 25', '2025-05-16 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 67690.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(546, '267728', 'ESTACION DE SERVICIO LA 25', '2025-05-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 145630.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(547, '267507', 'ESTACION DE SERVICIO LA 25', '2025-05-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 59340.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(548, '230238', 'ESTACION DE SERVICIO LA 25', '2025-05-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 204770.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(549, '32036', 'ESTACION DE SERVICIO LA 25', '2025-05-15 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 120000.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(550, '230225', 'ESTACION DE SERVICIO LA 25', '2025-05-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 74810.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(551, '230053', 'ESTACION DE SERVICIO LA 25', '2025-05-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 68440.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(552, '32019', 'ESTACION DE SERVICIO LA 25', '2025-05-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 115060.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(553, '230000', 'ESTACION DE SERVICIO LA 25', '2025-05-14 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 59140.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(554, '32009', 'ESTACION DE SERVICIO LA 25', '2025-05-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 85200.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(555, '31994', 'ESTACION DE SERVICIO LA 25', '2025-05-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 162900.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(556, '31991', 'ESTACION DE SERVICIO LA 25', '2025-05-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 157250.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(557, '229779', 'ESTACION DE SERVICIO LA 25', '2025-05-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 92150.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(558, '266763', 'ESTACION DE SERVICIO LA 25', '2025-05-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 104880.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(559, '31985', 'ESTACION DE SERVICIO LA 25', '2025-05-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 165600.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(560, '229725', 'ESTACION DE SERVICIO LA 25', '2025-05-13 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 100900.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(561, '229518', 'ESTACION DE SERVICIO LA 25', '2025-05-12 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 118210.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(562, '229400', 'ESTACION DE SERVICIO LA 25', '2025-05-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 94410.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(563, '31957', 'ESTACION DE SERVICIO LA 25', '2025-05-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 108380.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(564, '266296', 'ESTACION DE SERVICIO LA 25', '2025-05-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 92590.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(565, '229262', 'ESTACION DE SERVICIO LA 25', '2025-05-11 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 95600.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(566, '31953', 'ESTACION DE SERVICIO LA 25', '2025-05-10 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 61880.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(567, '31952', 'ESTACION DE SERVICIO LA 25', '2025-05-10 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 106770.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(568, '228980', 'ESTACION DE SERVICIO LA 25', '2025-05-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 94210.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(569, '228889', 'ESTACION DE SERVICIO LA 25', '2025-05-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 103610.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(570, '228826', 'ESTACION DE SERVICIO LA 25', '2025-05-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 135920.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(571, '31913', 'ESTACION DE SERVICIO LA 25', '2025-05-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 305780.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(572, '228762', 'ESTACION DE SERVICIO LA 25', '2025-05-09 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 104230.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(573, '31906', 'ESTACION DE SERVICIO LA 25', '2025-05-08 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 106830.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(574, '228732', 'ESTACION DE SERVICIO LA 25', '2025-05-08 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 84830.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(575, '265362', 'ESTACION DE SERVICIO LA 25', '2025-05-08 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 83680.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(576, '31892', 'ESTACION DE SERVICIO LA 25', '2025-05-08 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 56020.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(577, '31884', 'ESTACION DE SERVICIO LA 25', '2025-05-08 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 92450.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(578, '228494', 'ESTACION DE SERVICIO LA 25', '2025-05-08 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 63760.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(579, '228465', 'ESTACION DE SERVICIO LA 25', '2025-05-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 65380.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(580, '228356', 'ESTACION DE SERVICIO LA 25', '2025-05-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 114230.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(581, '31847', 'ESTACION DE SERVICIO LA 25', '2025-05-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 145400.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(582, '264919', 'ESTACION DE SERVICIO LA 25', '2025-05-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 54180.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(583, '228220', 'ESTACION DE SERVICIO LA 25', '2025-05-07 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 92130.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(584, '31835', 'ESTACION DE SERVICIO LA 25', '2025-05-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 165920.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(585, '228077', 'ESTACION DE SERVICIO LA 25', '2025-05-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 171130.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(586, '227979', 'ESTACION DE SERVICIO LA 25', '2025-05-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 67200.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(587, '227972', 'ESTACION DE SERVICIO LA 25', '2025-05-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 36260.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(588, '227957', 'ESTACION DE SERVICIO LA 25', '2025-05-06 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 70060.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(589, '227928', 'ESTACION DE SERVICIO LA 25', '2025-05-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 95990.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(590, '227690', 'ESTACION DE SERVICIO LA 25', '2025-05-05 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 87760.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(591, '31775', 'ESTACION DE SERVICIO LA 25', '2025-05-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 97070.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(592, '227631', 'ESTACION DE SERVICIO LA 25', '2025-05-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 100300.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(593, '227610', 'ESTACION DE SERVICIO LA 25', '2025-05-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 86290.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(594, '227585', 'ESTACION DE SERVICIO LA 25', '2025-05-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 96840.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(595, '31771', 'ESTACION DE SERVICIO LA 25', '2025-05-04 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 72580.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(596, '31764', 'ESTACION DE SERVICIO LA 25', '2025-05-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 115210.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(597, '227339', 'ESTACION DE SERVICIO LA 25', '2025-05-03 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 44200.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(598, '31746', 'ESTACION DE SERVICIO LA 25', '2025-05-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 154600.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(599, '227309', 'ESTACION DE SERVICIO LA 25', '2025-05-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 73140.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(600, '227182', 'ESTACION DE SERVICIO LA 25', '2025-05-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 221850.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(601, '31735', 'ESTACION DE SERVICIO LA 25', '2025-05-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 104990.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(602, '227090', 'ESTACION DE SERVICIO LA 25', '2025-05-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 97320.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(603, '31729', 'ESTACION DE SERVICIO LA 25', '2025-05-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 735150.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(604, '31727', 'ESTACION DE SERVICIO LA 25', '2025-05-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 904800.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(605, '31726', 'ESTACION DE SERVICIO LA 25', '2025-05-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 904800.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(606, '31724', 'ESTACION DE SERVICIO LA 25', '2025-05-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 735150.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(607, '31723', 'ESTACION DE SERVICIO LA 25', '2025-05-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 904800.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(608, '31721', 'ESTACION DE SERVICIO LA 25', '2025-05-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 904800.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(609, '227033', 'ESTACION DE SERVICIO LA 25', '2025-05-02 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 47930.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(610, '226995', 'ESTACION DE SERVICIO LA 25', '2025-05-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 82050.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21'),
(611, '226948', 'ESTACION DE SERVICIO LA 25', '2025-05-01 00:00:00', '3147965989', 'Carlos Jairton Valderrama Orobios', 109170.000, NULL, '2025-09-08 21:26:21', '2025-09-08 21:26:21');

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
(204, '7040', 'REPARACION ACLARA OLLA O BLOWER', 'MANO DE OBRA', 'REPARACION ACLARA OLLA O BLOWER ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-05-23 12:19:36', '2025-10-20 12:35:09'),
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
(273, '6006', 'AMBIENTADOR SHICK SIMONIS SPRAY', 'CONSUMO', 'AMBIENTADOR SHICK SIMONIS SPRAY', 'HICK SIMONIS SPRAY', 0.00, 'Activo', '2025-09-05 23:30:50', '2025-09-05 23:30:50'),
(274, '13053', 'MECANICA CAMBIO DISCOS FRENOS', 'MANO DE OBRA', 'MECANICA CAMBIO DISCOS FRENOS ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-10-17 21:01:51', '2025-10-17 21:01:51'),
(275, '70097', 'DISCO FRENO DELANTERO', 'REPUESTO', 'DISCO FRENO DELANTERO BOSCH', 'BOSCH', 0.00, 'Activo', '2025-10-20 12:16:13', '2025-10-20 12:17:20'),
(276, '70096', 'DISCO DE FRENO TRASERO', 'REPUESTO', 'DISCO DE FRENO TRASERO  BOSCH', 'BOSCH', 0.00, 'Activo', '2025-10-20 12:17:08', '2025-10-20 12:17:08'),
(277, '70009', 'JUEGO DE PASTILLAS DELANTERAS', 'REPUESTO', 'JUEGO DE PASTILLAS DELANTERAS FRONTECH', 'FRONTECH', 0.00, 'Activo', '2025-10-20 12:19:14', '2025-10-20 12:19:14'),
(278, '9082', 'BATERIA VARTA 34STV5 SILVER', 'REPUESTO', 'BATERIA VARTA 34STV5 SILVER', 'VARTA', 0.00, 'Activo', '2025-10-20 12:23:35', '2025-10-20 12:23:35'),
(279, '13050', 'DESMONTAJE Y MONTAJE DE TABLERO', 'MANO DE OBRA', 'DESMONTAJE Y MONTAJE DE TABLERO ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-10-20 12:32:51', '2025-10-20 12:32:51'),
(280, '6203', 'REFRIGERANTE ECOLOGICO', 'CONSUMO', 'REFRIGERANTE ECOLOGICO SIMONIZ', 'SIMONIZ', 0.00, 'Activo', '2025-10-20 13:07:38', '2025-10-20 13:07:38'),
(281, '2189', 'FILTRO ANTIPOLEN', 'REPUESTO', 'FILTRO ANTIPOLEN MANN-FILTER', 'MANN-FILTER', 0.00, 'Activo', '2025-10-20 13:08:39', '2025-10-20 13:08:39'),
(282, '70251', 'CLUTCH COMPRESOR', 'REPUESTO', 'CLUTCH COMPRESOR GLOBAL', 'GLOBAL', 0.00, 'Activo', '2025-10-20 13:10:28', '2025-10-20 13:10:28'),
(283, '6083', 'LIQUIDO FRENOS DOT4', 'CONSUMO', 'LIQUIDO FRENOS DOT4 BOSCH', 'BOSCH', 0.00, 'Activo', '2025-10-20 13:15:34', '2025-10-20 13:15:34'),
(284, '74453', 'CILINDRO FRENOS', 'REPUESTO', 'CILINDRO FRENOS BOSCH', 'BOSCH', 0.00, 'Activo', '2025-10-20 13:16:28', '2025-10-20 13:16:28'),
(285, '13048', 'MECANICA CAMBIOM DE CILINDROS', 'MANO DE OBRA', 'MECANICA CAMBIOM DE CILINDROS ESTACION DE SERVICIO LA 25', 'ESTACION DE SERVICIO LA 25', 0.00, 'Activo', '2025-10-20 13:21:13', '2025-10-20 13:21:13');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mapeo_facturas`
--

CREATE TABLE `mapeo_facturas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `tipo_documento` varchar(50) NOT NULL,
  `ruta_archivo` varchar(255) NOT NULL,
  `extension` varchar(10) NOT NULL,
  `tamano` int(11) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `factura_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tipo_mapeo` varchar(100) DEFAULT NULL,
  `numero_factura` varchar(100) DEFAULT NULL,
  `proveedor` varchar(255) DEFAULT NULL,
  `nit` varchar(20) DEFAULT NULL,
  `fecha_factura` date DEFAULT NULL,
  `subtotal` decimal(15,2) DEFAULT NULL,
  `iva` decimal(15,2) DEFAULT NULL,
  `valor_factura` decimal(15,2) DEFAULT NULL,
  `estado_mapeo` varchar(50) NOT NULL DEFAULT 'PENDIENTE',
  `observaciones` text DEFAULT NULL,
  `procesado_ocr` tinyint(1) NOT NULL DEFAULT 0,
  `datos_ocr` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`datos_ocr`)),
  `confianza_ocr` int(11) DEFAULT NULL,
  `fecha_procesamiento_ocr` timestamp NULL DEFAULT NULL,
  `mapeado_por` bigint(20) UNSIGNED DEFAULT NULL,
  `fecha_mapeo` timestamp NULL DEFAULT NULL,
  `verificado_por` bigint(20) UNSIGNED DEFAULT NULL,
  `fecha_verificacion` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
(55, '2025_09_04_081700_change_fecha_to_datetime_in_encabezado_factura_table', 29),
(56, '2025_09_02_000000_modify_fecha_to_datetime_in_encabezado_factura_table', 30),
(57, '2025_09_09_081345_create_mapeo_facturas_table', 30),
(58, '2025_09_09_114353_add_ocr_fields_to_mapeo_facturas_table', 31);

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
(4, 5, 'failed_login', 'medium', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'pMppjyJhs4633uJvz7uR8BwS9Ycg1O5YAca1HRmQ', '{\"email\":\"carjavalosistem@gmail.com\"}', 'Intento de inicio de sesión fallido para: carjavalosistem@gmail.com', 0, NULL, NULL, NULL, '2025-09-08 15:09:04', '2025-09-08 15:09:04'),
(5, NULL, 'failed_login', 'medium', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'VYZBlHEiyHobdpSCLzuaK0REQlkVii5tkWXQB6mT', '{\"email\":\"carjavalosistem@xn--gmail-xra.com\"}', 'Intento de inicio de sesión fallido para: carjavalosistem@xn--gmail-xra.com', 0, NULL, NULL, NULL, '2025-09-11 13:00:10', '2025-09-11 13:00:10'),
(6, NULL, 'failed_login', 'medium', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'VYZBlHEiyHobdpSCLzuaK0REQlkVii5tkWXQB6mT', '{\"email\":\"carjavalosistem@xn--gmail-xra.com\"}', 'Intento de inicio de sesión fallido para: carjavalosistem@xn--gmail-xra.com', 0, NULL, NULL, NULL, '2025-09-11 13:00:10', '2025-09-11 13:00:10'),
(7, NULL, 'failed_login', 'medium', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'SIwNI5N5PsXUBQzQIj9ZfnvWE3WPVUYcPt0qNVVG', '{\"email\":\"carjavalosistesistem@gmail.com\"}', 'Intento de inicio de sesión fallido para: carjavalosistesistem@gmail.com', 0, NULL, NULL, NULL, '2025-10-20 20:11:55', '2025-10-20 20:11:55'),
(8, NULL, 'failed_login', 'medium', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'SIwNI5N5PsXUBQzQIj9ZfnvWE3WPVUYcPt0qNVVG', '{\"email\":\"carjavalosistesistem@gmail.com\"}', 'Intento de inicio de sesión fallido para: carjavalosistesistem@gmail.com', 0, NULL, NULL, NULL, '2025-10-20 20:11:55', '2025-10-20 20:11:55'),
(9, NULL, 'failed_login', 'medium', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'SIwNI5N5PsXUBQzQIj9ZfnvWE3WPVUYcPt0qNVVG', '{\"email\":\"carjavalosisttem@gmail.com\"}', 'Intento de inicio de sesión fallido para: carjavalosisttem@gmail.com', 0, NULL, NULL, NULL, '2025-10-20 20:12:14', '2025-10-20 20:12:14'),
(10, NULL, 'failed_login', 'medium', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'SIwNI5N5PsXUBQzQIj9ZfnvWE3WPVUYcPt0qNVVG', '{\"email\":\"carjavalosisttem@gmail.com\"}', 'Intento de inicio de sesión fallido para: carjavalosisttem@gmail.com', 0, NULL, NULL, NULL, '2025-10-20 20:12:14', '2025-10-20 20:12:14'),
(11, 5, 'failed_login', 'medium', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'zYD4q5mcKk6uauTnzOFjy2ylasrMfW3zrg0AFuSw', '{\"email\":\"carjavalosistem@gmail.com\"}', 'Intento de inicio de sesión fallido para: carjavalosistem@gmail.com', 0, NULL, NULL, NULL, '2025-10-21 19:37:42', '2025-10-21 19:37:42'),
(12, 5, 'failed_login', 'medium', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'zYD4q5mcKk6uauTnzOFjy2ylasrMfW3zrg0AFuSw', '{\"email\":\"carjavalosistem@gmail.com\"}', 'Intento de inicio de sesión fallido para: carjavalosistem@gmail.com', 0, NULL, NULL, NULL, '2025-10-21 19:37:42', '2025-10-21 19:37:42');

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
('rYOSdFJ5XU6agfAz8dveS6lw1QgUydWiX8hqKnRh', 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiWFJhajd3QXYzOWhMOW9PYUhzZDlFa3J0b0t1WWtjQjhCa3VXVDhiTSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjQzOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4vZmFjdHVyYXMvY3JlYXRlIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NTt9', 1761253427);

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
(8, 'ESTACIÓN DE SERVICIO LA 25', NULL, 'Asesor', NULL, NULL, 'ESTACION', 'DE SERVICIO', 'LA 25', 3, 'Activo', '16715284-2', 'estaciondeserviciola25@gmail.com', '3147965989', NULL, '$2y$12$xxV2P.lnifG4xCbLxHUzi.uykurr4LxcxN3YMEXA3s37Qf0WBIvg6', NULL, NULL, NULL, NULL, NULL, 'disponible', '2025-05-20 02:51:02', '2025-06-26 04:22:31'),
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
(124, 5, '2025-09-08 15:58:35', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-09-08 15:58:35', '2025-09-08 15:58:35'),
(125, 5, '2025-09-09 12:19:41', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-09-09 12:19:41', '2025-09-09 12:19:41'),
(126, 5, '2025-09-09 16:46:47', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-09-09 16:46:47', '2025-09-09 16:46:47'),
(127, 5, '2025-09-11 13:00:20', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-09-11 13:00:20', '2025-09-11 13:00:20'),
(128, 5, '2025-09-11 19:38:36', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-09-11 19:38:36', '2025-09-11 19:38:36'),
(129, 5, '2025-09-15 19:42:05', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-09-15 19:42:05', '2025-09-15 19:42:05'),
(130, 5, '2025-09-16 12:03:16', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-09-16 12:03:16', '2025-09-16 12:03:16'),
(131, 5, '2025-10-16 13:35:27', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '2025-10-16 13:35:27', '2025-10-16 13:35:27'),
(132, 5, '2025-10-16 21:17:52', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '2025-10-16 21:17:52', '2025-10-16 21:17:52'),
(133, 5, '2025-10-17 16:58:27', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '2025-10-17 16:58:27', '2025-10-17 16:58:27'),
(134, 5, '2025-10-20 11:46:24', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '2025-10-20 11:46:24', '2025-10-20 11:46:24'),
(135, 5, '2025-10-20 20:12:23', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '2025-10-20 20:12:23', '2025-10-20 20:12:23'),
(136, 5, '2025-10-21 12:21:10', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '2025-10-21 12:21:10', '2025-10-21 12:21:10'),
(137, 5, '2025-10-21 13:06:34', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '2025-10-21 13:06:34', '2025-10-21 13:06:34'),
(138, 5, '2025-10-21 19:37:54', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '2025-10-21 19:37:54', '2025-10-21 19:37:54'),
(139, 5, '2025-10-22 12:11:23', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '2025-10-22 12:11:23', '2025-10-22 12:11:23'),
(140, 5, '2025-10-22 19:55:10', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '2025-10-22 19:55:10', '2025-10-22 19:55:10'),
(141, 5, '2025-10-23 12:32:45', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '2025-10-23 12:32:45', '2025-10-23 12:32:45'),
(142, 5, '2025-10-23 15:29:08', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', '2025-10-23 15:29:08', '2025-10-23 15:29:08');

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
(59, 12, 'oURRbiliAxGgA9XfWaCVuTDFJBYUfUtKoesDu0KZ', '186.27.185.88', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'desktop', 'Chrome 138.0.0.0', 'Windows 10.0', NULL, '2025-08-26 22:49:22', '2025-08-26 22:49:22', NULL, NULL, 1, 0, NULL, NULL, '2025-08-26 22:49:22', '2025-08-26 22:49:22'),
(74, 5, 'EoPtPKlcoDwLvJDy3CBZqcmGfJcWR8ViGwPz2g8j', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, '2025-10-16 13:35:27', '2025-10-16 13:35:27', '2025-10-16 21:17:52', -27746, 0, 0, 'timeout', NULL, '2025-10-16 13:35:27', '2025-10-16 21:17:52'),
(75, 5, 'hBe7RlzBTR8yeyDAI933SSDTUgSNZTMFs7eU4ZJ7', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, '2025-10-16 21:17:52', '2025-10-16 21:17:52', '2025-10-16 21:38:47', -1255, 0, 0, 'manual', NULL, '2025-10-16 21:17:52', '2025-10-16 21:38:47'),
(76, 5, 'oVT0u9cUNVUwO82VJBbA0znQmWIRZF4G5wyzEKaR', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, '2025-10-17 16:58:27', '2025-10-17 16:58:27', '2025-10-20 11:46:23', -240477, 0, 0, 'timeout', NULL, '2025-10-17 16:58:27', '2025-10-20 11:46:23'),
(77, 5, 'DBUZGL5dZVZ1BeAiuQoL1bENUrsSefz4GONuu3WS', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, '2025-10-20 11:46:23', '2025-10-20 11:46:24', '2025-10-20 20:12:22', -30360, 0, 0, 'timeout', NULL, '2025-10-20 11:46:23', '2025-10-20 20:12:22'),
(78, 5, '06LOzOXbg2mExZIzHMM6Cvq6IaHBU45mpwre3z6F', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, '2025-10-20 20:12:22', '2025-10-20 20:12:23', '2025-10-21 12:21:10', -58129, 0, 0, 'timeout', NULL, '2025-10-20 20:12:22', '2025-10-21 12:21:10'),
(79, 5, 'ZpKVSAHiBp7qp6ZJZqzCo9eIxAQEBSsGyNj5xg7o', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, '2025-10-21 12:21:10', '2025-10-21 12:21:10', '2025-10-21 12:55:04', -2035, 0, 0, 'manual', NULL, '2025-10-21 12:21:10', '2025-10-21 12:55:04'),
(80, 5, '49tPfVavOA3z42Hz7PQwWM8LaSUStgKQA3RbQt6g', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, '2025-10-21 13:06:34', '2025-10-21 13:06:34', '2025-10-21 19:37:15', -23441, 0, 0, 'manual', NULL, '2025-10-21 13:06:34', '2025-10-21 19:37:15'),
(81, 5, 'XzuQTaFYquRXsiwdqssjCbwYM0i2Qbe6cCiTYzLr', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, '2025-10-21 19:37:54', '2025-10-21 19:37:54', '2025-10-22 12:11:23', -59610, 0, 0, 'timeout', NULL, '2025-10-21 19:37:54', '2025-10-22 12:11:23'),
(82, 5, 'YOAPqQLh4sPT4vSJSuVLqmPKJ8ww0mcGCbc0lF8y', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, '2025-10-22 12:11:23', '2025-10-22 12:11:23', '2025-10-22 19:55:10', -27828, 0, 0, 'timeout', NULL, '2025-10-22 12:11:23', '2025-10-22 19:55:10'),
(83, 5, '5hmXSihNj1q3tSj5zYw5mcl9ZMSSIUbYGIOrDDjV', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, '2025-10-22 19:55:10', '2025-10-22 19:55:10', '2025-10-23 12:32:45', -59856, 0, 0, 'timeout', NULL, '2025-10-22 19:55:10', '2025-10-23 12:32:45'),
(84, 5, 'c02jLW5ZtcPeUkSMKNaBZU8rFLUgqGw72LyQLNTU', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, '2025-10-23 12:32:45', '2025-10-23 12:32:45', '2025-10-23 15:29:08', -10584, 0, 0, 'timeout', NULL, '2025-10-23 12:32:45', '2025-10-23 15:29:08'),
(85, 5, 'cFtFjIBcVWKhda8GXFx5cQTB164439YGQOFWY5XJ', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'desktop', 'Chrome 141.0.0.0', 'Windows 10.0', NULL, '2025-10-23 15:29:08', '2025-10-23 15:29:08', NULL, NULL, 1, 0, NULL, NULL, '2025-10-23 15:29:08', '2025-10-23 15:29:08');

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
(32, 'EXTINTOR', 'ESTACION DE SERVICIO LA 25', '2025', 'Activo', 'VARIOS', '2026-08-05', '2026-08-05', '1550', 'UREA - Diesel', '2025-09-05 18:20:08', '2025-09-05 18:20:08'),
(33, 'TALLERMECANICA', 'TALLERMECANICA', '2000', 'Activo', 'FIJO', '2030-12-31', '2030-12-31', '1550', 'Diesel', '2025-10-20 12:07:55', '2025-10-20 12:07:55');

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
-- Indices de la tabla `mapeo_facturas`
--
ALTER TABLE `mapeo_facturas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `mapeo_facturas_user_id_foreign` (`user_id`),
  ADD KEY `mapeo_facturas_factura_id_foreign` (`factura_id`),
  ADD KEY `mapeo_facturas_mapeado_por_foreign` (`mapeado_por`),
  ADD KEY `mapeo_facturas_verificado_por_foreign` (`verificado_por`),
  ADD KEY `mapeo_facturas_estado_mapeo_created_at_index` (`estado_mapeo`,`created_at`),
  ADD KEY `mapeo_facturas_tipo_documento_created_at_index` (`tipo_documento`,`created_at`),
  ADD KEY `mapeo_facturas_numero_factura_index` (`numero_factura`),
  ADD KEY `mapeo_facturas_proveedor_index` (`proveedor`);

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1416;

--
-- AUTO_INCREMENT de la tabla `cajas`
--
ALTER TABLE `cajas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `deta_factura`
--
ALTER TABLE `deta_factura`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1350;

--
-- AUTO_INCREMENT de la tabla `documentos`
--
ALTER TABLE `documentos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `email_reminders`
--
ALTER TABLE `email_reminders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `encabezado_factura`
--
ALTER TABLE `encabezado_factura`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1077;

--
-- AUTO_INCREMENT de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `insumos`
--
ALTER TABLE `insumos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=286;

--
-- AUTO_INCREMENT de la tabla `mapeo_facturas`
--
ALTER TABLE `mapeo_facturas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=143;

--
-- AUTO_INCREMENT de la tabla `user_servicio`
--
ALTER TABLE `user_servicio`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `user_sessions`
--
ALTER TABLE `user_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=86;

--
-- AUTO_INCREMENT de la tabla `vehiculoshuv`
--
ALTER TABLE `vehiculoshuv`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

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
-- Filtros para la tabla `mapeo_facturas`
--
ALTER TABLE `mapeo_facturas`
  ADD CONSTRAINT `mapeo_facturas_factura_id_foreign` FOREIGN KEY (`factura_id`) REFERENCES `encabezado_factura` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `mapeo_facturas_mapeado_por_foreign` FOREIGN KEY (`mapeado_por`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `mapeo_facturas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `mapeo_facturas_verificado_por_foreign` FOREIGN KEY (`verificado_por`) REFERENCES `users` (`id`) ON DELETE SET NULL;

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
