-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 27-03-2026 a las 22:57:10
-- Versión del servidor: 11.8.6-MariaDB-log
-- Versión de PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `u794501168_happyjumpingdb`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `codigos_promocion`
--

CREATE TABLE `codigos_promocion` (
  `id_codigo` int(11) NOT NULL,
  `id_promocion` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `estado` enum('disponible','usado') NOT NULL DEFAULT 'disponible',
  `fecha_generacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_uso` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `codigos_promocion`
--

INSERT INTO `codigos_promocion` (`id_codigo`, `id_promocion`, `id_usuario`, `codigo`, `estado`, `fecha_generacion`, `fecha_uso`) VALUES
(1, 1, 20, 'EF4E36FE', 'usado', '2026-03-27 21:42:10', '2026-03-27 21:57:59');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `horarios_disponibles`
--

CREATE TABLE `horarios_disponibles` (
  `id_horario` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `disponible` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Volcado de datos para la tabla `horarios_disponibles`
--

INSERT INTO `horarios_disponibles` (`id_horario`, `fecha`, `hora_inicio`, `hora_fin`, `disponible`) VALUES
(1, '2025-11-20', '16:00:00', '19:00:00', 0),
(4, '2025-11-09', '21:00:00', '23:00:00', 0),
(5, '2025-11-08', '17:00:00', '19:00:00', 0),
(6, '2025-11-16', '20:00:00', '22:00:00', 0),
(7, '2025-11-10', '18:00:00', '21:00:00', 0),
(8, '2025-11-22', '15:00:00', '17:00:00', 0),
(9, '2025-11-05', '17:00:00', '20:00:00', 0),
(10, '2025-11-14', '16:00:00', '18:00:00', 0),
(11, '2025-11-30', '18:00:00', '23:00:00', 0),
(12, '2025-11-29', '15:00:00', '17:30:00', 0),
(13, '2025-11-15', '20:00:00', '22:00:00', 0),
(14, '2025-11-04', '18:00:00', '23:00:00', 0),
(15, '2025-11-23', '18:00:00', '20:00:00', 0),
(16, '2025-11-07', '20:00:00', '22:00:00', 0),
(17, '2025-11-21', '15:00:00', '18:00:00', 0),
(18, '2025-11-19', '17:00:00', '19:30:00', 0),
(19, '2025-11-06', '17:00:00', '19:30:00', 0),
(20, '2025-11-13', '19:00:00', '22:00:00', 0),
(21, '2025-11-28', '15:00:00', '17:00:00', 0),
(22, '2025-12-11', '18:00:00', '23:00:00', 0),
(23, '2025-12-06', '16:00:00', '18:00:00', 0),
(24, '2026-01-29', '15:00:00', '17:00:00', 0),
(25, '2026-02-20', '20:00:00', '23:00:00', 0),
(26, '2026-02-21', '16:00:00', '21:00:00', 0),
(27, '2026-03-07', '19:00:00', '21:30:00', 0),
(28, '2026-03-08', '18:00:00', '20:00:00', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificaciones_push`
--

CREATE TABLE `notificaciones_push` (
  `id` int(11) NOT NULL,
  `mensaje` varchar(200) NOT NULL,
  `id_admin` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `notificaciones_push`
--

INSERT INTO `notificaciones_push` (`id`, `mensaje`, `id_admin`, `created_at`) VALUES
(1, '¡Celebrá tu cumple con nosotros y obtené descuentos! 🎂', 0, '2026-03-24 00:05:11'),
(2, '¡Este fin de semana doble puntaje en todos los minijuegos! 🏆', 0, '2026-03-24 00:05:36'),
(3, '¡Este fin de semana doble puntaje en todos los minijuegos! 🏆', 0, '2026-03-24 00:16:46'),
(4, '¡Hoy por San Valentín, 2x1 en entradas! ❤️', 0, '2026-03-24 00:17:12'),
(5, 'aiduweofwoufofu', 0, '2026-03-24 00:17:31'),
(6, '¡Celebrá tu cumple con nosotros y obtené descuentos! 🎂', 0, '2026-03-24 00:17:56'),
(7, '¡Celebra tu cumple con nosotros y obten descuentos! 🎂', 0, '2026-03-24 02:16:03'),
(8, '¡Celebra tu cumple con nosotros y obten descuentos! 🎂', 0, '2026-03-24 02:16:10'),
(9, '¡Hoy por San Valentín, 2x1 en entradas! ❤️', 0, '2026-03-24 02:16:22'),
(10, '¡Viernes! 50% de descuento en nuestras tarifas. 🏆', 0, '2026-03-24 02:16:39'),
(11, '¡Celebra tu cumple con nosotros y obten descuentos! 🎂', 0, '2026-03-24 02:22:32'),
(12, '¡Hoy lunes: 2x1 en todas las tarifas! 🎉', 0, '2026-03-24 02:22:42'),
(13, '¡Hoy lunes: 2x1 en todas las tarifas! 🎉', 0, '2026-03-24 02:22:51'),
(14, '¡Hoy por San Valentín, 2x1 en entradas! ❤️', 0, '2026-03-24 02:23:16'),
(15, '¡Viernes! 50% de descuento en nuestras tarifas. 🏆', 0, '2026-03-24 02:23:24'),
(16, '¡Hoy por San Valentín, 2x1 en entradas! ❤️', 0, '2026-03-24 02:23:32'),
(17, '¡Celebra tu cumple con nosotros y obten descuentos! 🎂', 0, '2026-03-24 02:23:45'),
(18, '¡Celebra tu cumple con nosotros y obten descuentos! 🎂', 0, '2026-03-24 02:32:36'),
(19, '¡Hoy lunes: 2x1 en todas las tarifas! 🎉', 0, '2026-03-27 21:28:46'),
(20, '¡Hoy lunes: 2x1 en todas las tarifas! 🎉', 0, '2026-03-27 21:29:20');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pagos`
--

CREATE TABLE `pagos` (
  `id_pago` int(11) NOT NULL,
  `id_reserva` int(11) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `fecha_pago` datetime NOT NULL DEFAULT current_timestamp(),
  `estado` enum('pendiente','confirmada','cancelada','pagado','anulado') NOT NULL DEFAULT 'pendiente',
  `ruta_captura` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Volcado de datos para la tabla `pagos`
--

INSERT INTO `pagos` (`id_pago`, `id_reserva`, `monto`, `fecha_pago`, `estado`, `ruta_captura`) VALUES
(1, 1, 300.00, '2025-11-04 08:30:28', 'confirmada', 'captura_1_6909b9a4032421.01369581.jpeg'),
(2, 2, 510.00, '2025-11-04 08:53:47', 'confirmada', 'captura_1_6909bf1bd466d2.41409901.jpeg'),
(3, 3, 300.00, '2025-11-04 09:07:00', 'cancelada', 'captura_1_6909c23419da18.02642457.jpeg'),
(4, 4, 540.00, '2025-11-04 10:24:19', 'confirmada', 'captura_1_6909d45343ab58.01167852.jpeg'),
(5, 5, 315.00, '2025-11-04 13:47:02', 'confirmada', 'captura_5_690a03d615fd13.50183401.pdf'),
(6, 6, 645.00, '2025-11-04 16:15:46', 'confirmada', 'captura_6_690a26b2711d32.75644649.jpeg'),
(7, 7, 265.00, '2025-11-04 18:18:52', 'confirmada', 'captura_2_690a438c047d41.54646894.pdf'),
(8, 8, 7530.00, '2025-11-04 18:38:20', '', 'captura_4_690a481cbe18a.pdf'),
(9, 9, 700.00, '2025-11-04 18:44:35', '', 'captura_7_690a4993716e96.88176419.pdf'),
(10, 10, 315.00, '2025-11-04 18:58:32', '', 'captura_8_690a4cd8c00426.85724523.jpg'),
(12, 12, 300.00, '2025-11-04 19:08:41', '', 'captura_7_690a4f3945d6c0.78638771.pdf'),
(13, 13, 315.00, '2025-11-04 19:42:20', '', 'captura_8_690a571c135686.26410850.jpeg'),
(14, 14, 480.00, '2025-11-04 20:20:04', '', 'captura_9_690a5ff44af373.12566393.png'),
(15, 15, 375.00, '2025-11-04 21:48:07', '', 'captura_8_690a74976ddfe7.42938606.png'),
(16, 16, 465.00, '2025-11-04 21:59:01', '', 'captura_12_690a7725a1a140.06971317.png'),
(17, 17, 450.00, '2025-11-04 22:04:38', '', 'captura_13_690a787681e232.54070483.png'),
(18, 18, 265.00, '2025-11-04 22:08:56', '', 'captura_5_690a7978781a96.61841974.jpg'),
(19, 19, 2615.00, '2025-11-05 16:28:03', '', 'captura_8_690b7b136786b2.84211895.png'),
(20, 20, 300.00, '2025-11-05 19:14:01', 'cancelada', 'captura_17_690ba1f99542f7.37793237.pdf'),
(21, 21, 250.00, '2026-01-29 07:14:10', 'confirmada', 'captura_20_697b08c2b7f6e6.93677185.png'),
(22, 22, 1470.00, '2026-02-21 00:00:51', 'confirmada', 'captura_20_6998f5b3d6da08.35196733.png'),
(23, 23, 2280.00, '2026-02-21 00:11:18', 'pendiente', 'captura_20_6998f826ee0110.13852982.png'),
(24, 24, 525.00, '2026-03-06 23:15:55', 'confirmada', 'captura_24_69ab602b11f696.18372622.png'),
(25, 25, 300.00, '2026-03-06 23:44:49', 'confirmada', 'captura_24_69ab66f16465e8.32724437.png');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `paquetes`
--

CREATE TABLE `paquetes` (
  `id_paquete` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio_semana` decimal(10,2) NOT NULL,
  `precio_fin_semana` decimal(10,2) NOT NULL,
  `duracion` int(11) DEFAULT NULL,
  `capacidad` int(11) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `estado` enum('activo','inactivo') NOT NULL DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Volcado de datos para la tabla `paquetes`
--

INSERT INTO `paquetes` (`id_paquete`, `nombre`, `descripcion`, `precio_semana`, `precio_fin_semana`, `duracion`, `capacidad`, `imagen`, `estado`) VALUES
(1, 'Happy Jumping Básico', 'Descripción...', 25.00, 30.00, 120, NULL, NULL, 'activo'),
(2, 'H&J VIP 01', 'Descripción...', 30.00, 35.00, 150, NULL, NULL, 'activo'),
(3, 'H&J VIP 02', 'Descripción...', 45.00, 50.00, 180, NULL, NULL, 'activo'),
(4, 'H&J Extremo', 'Descripción...', 65.00, 75.00, 300, NULL, NULL, 'activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `partidas`
--

CREATE TABLE `partidas` (
  `id_partida` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_personaje` int(11) NOT NULL,
  `juego` enum('catcher','runner') NOT NULL,
  `puntaje` int(11) NOT NULL DEFAULT 0,
  `fecha_jugada` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `partidas`
--

INSERT INTO `partidas` (`id_partida`, `id_usuario`, `id_personaje`, `juego`, `puntaje`, `fecha_jugada`) VALUES
(1, 20, 1, 'catcher', 3, '2026-03-02 02:28:52'),
(2, 20, 1, 'catcher', 4, '2026-03-02 02:29:13'),
(3, 20, 1, 'runner', 3, '2026-03-02 02:30:05'),
(4, 20, 1, 'runner', 0, '2026-03-02 02:49:31'),
(5, 20, 1, 'runner', 67, '2026-03-02 02:50:42'),
(6, 20, 1, 'catcher', 2, '2026-03-02 02:50:59'),
(7, 20, 1, 'catcher', 7, '2026-03-02 02:51:15'),
(8, 20, 1, 'runner', 73, '2026-03-02 02:52:33'),
(9, 20, 1, 'runner', 1, '2026-03-02 02:52:42'),
(10, 20, 1, 'runner', 16, '2026-03-02 02:53:02'),
(11, 20, 1, 'runner', 30, '2026-03-02 02:53:48'),
(12, 20, 1, 'runner', 0, '2026-03-02 02:54:09'),
(13, 20, 1, 'runner', 5, '2026-03-02 02:54:21'),
(14, 20, 1, 'runner', 2, '2026-03-03 01:04:30'),
(15, 20, 1, 'catcher', 3, '2026-03-03 01:44:46'),
(16, 20, 1, 'catcher', 2, '2026-03-03 01:51:22'),
(17, 20, 1, 'catcher', 2, '2026-03-03 02:07:04'),
(18, 20, 1, 'catcher', 0, '2026-03-03 02:07:12'),
(19, 20, 1, 'catcher', 3, '2026-03-03 02:08:17'),
(20, 20, 1, 'catcher', 1, '2026-03-03 02:09:04'),
(21, 20, 1, 'catcher', 0, '2026-03-03 02:09:20'),
(22, 20, 1, 'catcher', 0, '2026-03-03 02:25:08'),
(23, 20, 1, 'catcher', 0, '2026-03-03 02:51:54'),
(24, 24, 1, 'catcher', 4, '2026-03-06 23:47:38'),
(25, 24, 1, 'runner', 0, '2026-03-06 23:47:51'),
(26, 24, 1, 'catcher', 6, '2026-03-06 23:50:03'),
(27, 24, 2, 'runner', 0, '2026-03-06 23:50:19'),
(28, 24, 2, 'runner', 31, '2026-03-06 23:50:59'),
(29, 24, 2, 'runner', 1, '2026-03-06 23:51:08'),
(30, 20, 1, 'catcher', 19, '2026-03-10 01:21:41'),
(31, 20, 1, 'catcher', 7, '2026-03-11 22:53:09'),
(32, 20, 1, 'catcher', 2, '2026-03-11 22:53:19'),
(33, 20, 1, 'catcher', 38, '2026-03-11 22:54:21'),
(34, 20, 1, 'runner', 0, '2026-03-17 00:08:31'),
(35, 20, 1, 'catcher', 7, '2026-03-18 21:35:22'),
(36, 20, 1, 'runner', 3, '2026-03-19 18:21:21'),
(37, 20, 1, 'runner', 6, '2026-03-19 18:21:41'),
(38, 20, 2, 'runner', 3, '2026-03-19 18:22:35'),
(39, 20, 2, 'runner', 36, '2026-03-19 18:23:25'),
(40, 20, 2, 'runner', 12, '2026-03-19 18:33:45'),
(41, 20, 2, 'runner', 0, '2026-03-19 18:33:50'),
(42, 20, 2, 'runner', 41, '2026-03-19 18:34:40'),
(43, 20, 1, 'runner', 0, '2026-03-19 18:34:58'),
(44, 20, 1, 'runner', 5, '2026-03-19 18:35:52'),
(45, 20, 1, 'runner', 1, '2026-03-19 18:36:32'),
(46, 20, 1, 'runner', 1, '2026-03-19 18:37:15'),
(47, 20, 1, 'runner', 0, '2026-03-19 19:03:04'),
(48, 20, 1, 'runner', 113, '2026-03-19 19:07:22'),
(49, 20, 2, 'runner', 3, '2026-03-19 19:07:42'),
(50, 20, 1, 'runner', 0, '2026-03-19 19:12:36'),
(51, 20, 1, 'runner', 13, '2026-03-19 19:13:00'),
(52, 20, 1, 'runner', 14, '2026-03-19 19:13:34'),
(53, 20, 2, 'runner', 1, '2026-03-19 19:14:16'),
(54, 20, 2, 'runner', 23, '2026-03-19 19:14:54'),
(55, 20, 2, 'runner', 3, '2026-03-19 19:16:18'),
(56, 20, 2, 'runner', 25, '2026-03-19 19:21:43'),
(57, 20, 1, 'runner', 5, '2026-03-19 19:22:10'),
(58, 20, 1, 'runner', 1, '2026-03-19 19:22:32'),
(59, 20, 1, 'runner', 2, '2026-03-19 19:22:49'),
(60, 20, 1, 'runner', 0, '2026-03-19 19:23:17'),
(61, 20, 1, 'catcher', 12, '2026-03-19 20:05:48'),
(62, 20, 1, 'catcher', 4, '2026-03-19 20:07:12'),
(63, 20, 1, 'catcher', 6, '2026-03-19 20:10:02'),
(64, 20, 1, 'catcher', 11, '2026-03-20 01:39:29'),
(65, 20, 1, 'runner', 13, '2026-03-20 01:39:59'),
(66, 20, 1, 'runner', 20, '2026-03-20 01:41:32'),
(67, 20, 1, 'runner', 101, '2026-03-20 01:43:14'),
(68, 20, 2, 'runner', 15, '2026-03-20 01:44:08'),
(69, 20, 2, 'catcher', 35, '2026-03-20 01:45:08'),
(70, 20, 2, 'runner', 1, '2026-03-20 01:55:11'),
(71, 20, 2, 'runner', 4, '2026-03-20 06:01:43'),
(72, 20, 2, 'catcher', 7, '2026-03-20 06:02:07'),
(73, 20, 2, 'catcher', 4, '2026-03-20 06:06:26'),
(74, 20, 2, 'catcher', 3, '2026-03-20 06:06:57'),
(75, 20, 2, 'catcher', 3, '2026-03-20 06:07:17'),
(76, 20, 1, 'catcher', 1, '2026-03-20 06:09:14'),
(77, 20, 1, 'catcher', 7, '2026-03-20 06:09:40'),
(78, 20, 1, 'catcher', 3, '2026-03-20 06:10:01'),
(79, 20, 1, 'catcher', 1, '2026-03-20 06:10:26'),
(80, 20, 1, 'catcher', 1, '2026-03-20 06:10:45'),
(81, 20, 1, 'catcher', 7, '2026-03-20 18:44:55'),
(82, 20, 1, 'catcher', 4, '2026-03-20 18:52:04'),
(83, 20, 1, 'catcher', 9, '2026-03-20 18:54:42'),
(84, 20, 1, 'catcher', 1, '2026-03-20 22:15:45'),
(85, 20, 1, 'runner', 13, '2026-03-20 22:16:11'),
(86, 20, 2, 'catcher', 9, '2026-03-20 22:18:31'),
(87, 24, 2, 'runner', 0, '2026-03-20 22:30:18'),
(88, 20, 2, 'runner', 2, '2026-03-20 22:44:52'),
(89, 20, 2, 'runner', 86, '2026-03-20 23:25:39'),
(90, 20, 2, 'catcher', 98, '2026-03-20 23:28:28'),
(91, 20, 2, 'runner', 1, '2026-03-21 00:16:22'),
(92, 20, 2, 'catcher', 6, '2026-03-21 00:16:54'),
(93, 20, 2, 'runner', 103, '2026-03-21 00:24:09'),
(94, 20, 2, 'runner', 1, '2026-03-21 00:24:58'),
(95, 20, 2, 'runner', 79, '2026-03-21 00:26:23'),
(96, 20, 2, 'runner', 2, '2026-03-21 00:26:34'),
(97, 20, 2, 'runner', 0, '2026-03-21 00:26:42'),
(98, 20, 2, 'runner', 3, '2026-03-21 00:26:54'),
(99, 20, 2, 'runner', 84, '2026-03-21 00:28:26'),
(100, 20, 2, 'catcher', 4, '2026-03-21 00:31:26'),
(101, 20, 1, 'catcher', 3, '2026-03-21 06:25:32'),
(102, 20, 1, 'runner', 2, '2026-03-21 06:25:44'),
(103, 20, 2, 'runner', 1, '2026-03-21 06:26:33'),
(104, 20, 2, 'runner', 5, '2026-03-21 17:03:26'),
(105, 20, 2, 'catcher', 5, '2026-03-21 17:03:42'),
(106, 20, 2, 'runner', 7, '2026-03-21 17:10:27'),
(107, 20, 2, 'runner', 9, '2026-03-21 17:10:48'),
(108, 20, 2, 'catcher', 25, '2026-03-21 17:11:35'),
(109, 20, 2, 'runner', 6, '2026-03-22 03:20:31'),
(110, 20, 2, 'catcher', 18, '2026-03-22 03:21:13'),
(111, 20, 2, 'runner', 6, '2026-03-22 03:42:00'),
(112, 20, 2, 'runner', 1, '2026-03-22 03:42:08'),
(113, 20, 2, 'catcher', 10, '2026-03-22 03:42:30'),
(114, 20, 2, 'runner', 4, '2026-03-23 03:04:01'),
(115, 20, 2, 'catcher', 8, '2026-03-23 03:04:17'),
(116, 20, 2, 'catcher', 1, '2026-03-24 02:23:13'),
(117, 20, 2, 'catcher', 2, '2026-03-24 02:23:29'),
(118, 20, 2, 'runner', 14, '2026-03-24 02:25:06'),
(119, 20, 1, 'catcher', 2, '2026-03-27 06:25:18'),
(120, 20, 1, 'catcher', 17, '2026-03-27 06:25:57'),
(121, 20, 1, 'runner', 0, '2026-03-27 06:26:33'),
(122, 20, 1, 'runner', 13, '2026-03-27 06:26:58'),
(123, 20, 1, 'runner', 0, '2026-03-27 06:27:57'),
(124, 20, 1, 'runner', 0, '2026-03-27 06:28:42'),
(125, 20, 1, 'runner', 0, '2026-03-27 06:29:15'),
(126, 20, 1, 'catcher', 2, '2026-03-27 06:38:24'),
(127, 20, 2, 'catcher', 2, '2026-03-27 21:08:21'),
(128, 20, 2, 'catcher', 8, '2026-03-27 21:29:30');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personajes`
--

CREATE TABLE `personajes` (
  `id_personaje` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `personajes`
--

INSERT INTO `personajes` (`id_personaje`, `nombre`, `descripcion`) VALUES
(1, 'Vianne', 'Personaje principal con manos arriba'),
(2, 'Andy', 'Segundo personaje jugable');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `promociones`
--

CREATE TABLE `promociones` (
  `id_promocion` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `puntos_necesarios` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `promociones`
--

INSERT INTO `promociones` (`id_promocion`, `nombre`, `descripcion`, `puntos_necesarios`) VALUES
(1, '5 minutos gratis', NULL, 200),
(2, '10 minutos gratis', NULL, 250),
(3, '20 minutos gratis', NULL, 400),
(4, '30 minutos gratis', NULL, 450);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reservas`
--

CREATE TABLE `reservas` (
  `id_reserva` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_paquete` int(11) NOT NULL,
  `id_horario` int(11) NOT NULL,
  `cantidad_personas` int(11) NOT NULL DEFAULT 1,
  `extra_pintura` tinyint(1) NOT NULL DEFAULT 0,
  `extra_destruccion` tinyint(1) NOT NULL DEFAULT 0,
  `fecha_reserva` datetime NOT NULL DEFAULT current_timestamp(),
  `estado` enum('pendiente','confirmada','cancelada','finalizada') NOT NULL DEFAULT 'pendiente',
  `observaciones` text DEFAULT NULL,
  `nombre_cumpleanero` varchar(150) DEFAULT NULL,
  `edad_cumpleanero` int(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Volcado de datos para la tabla `reservas`
--

INSERT INTO `reservas` (`id_reserva`, `id_usuario`, `id_paquete`, `id_horario`, `cantidad_personas`, `extra_pintura`, `extra_destruccion`, `fecha_reserva`, `estado`, `observaciones`, `nombre_cumpleanero`, `edad_cumpleanero`) VALUES
(1, 1, 1, 4, 10, 0, 0, '2025-11-04 08:30:28', 'pendiente', 'alergia a los payasos', 'Pepe', 8),
(2, 1, 1, 5, 17, 0, 0, '2025-11-04 08:53:47', 'pendiente', 'alergia a las cobras', 'carlitos', 9),
(3, 1, 1, 6, 10, 0, 0, '2025-11-04 09:07:00', 'pendiente', 'alergia al agua', 'Antoñito', 5),
(4, 1, 3, 7, 12, 0, 0, '2025-11-04 10:24:19', 'pendiente', 'Temática Guerreras de K-pop', 'Panchita', 6),
(5, 5, 1, 8, 10, 1, 0, '2025-11-04 13:47:02', 'pendiente', '', 'Alisson', 7),
(6, 6, 3, 9, 14, 1, 0, '2025-11-04 16:15:46', 'pendiente', 'Le gusta los animales', 'Gri', 9),
(7, 2, 1, 10, 10, 0, 1, '2025-11-04 18:18:52', 'pendiente', 'Le gusta la rana rene', 'Grisel', 1),
(8, 7, 4, 11, 100, 1, 1, '2025-11-04 18:38:20', 'pendiente', 'Le gusta al gallo Bartolo y la Rana Rene \npsdt: Tiene muchos amigos', 'Bonny', 2),
(9, 7, 2, 12, 20, 0, 0, '2025-11-04 18:44:35', 'pendiente', 'Siuuuu', 'VAL', 7),
(10, 8, 1, 13, 10, 1, 0, '2025-11-04 18:58:32', 'pendiente', 'Le gusta among us y fortnite', 'Juanito', 7),
(12, 7, 1, 15, 10, 0, 0, '2025-11-04 19:08:41', 'pendiente', 'le gusta el futbol', 'antonio', 17),
(13, 8, 1, 16, 12, 1, 0, '2025-11-04 19:42:20', 'pendiente', 'Le gustan los legos y los puzzles.', 'Eustaquio', 6),
(14, 9, 3, 17, 10, 1, 1, '2025-11-04 20:20:04', 'pendiente', '', 'Gabriel', 23),
(15, 8, 2, 18, 12, 0, 1, '2025-11-04 21:48:07', 'pendiente', 'Le gusta el color rosa', 'GRISEL', 12),
(16, 12, 2, 19, 15, 1, 0, '2025-11-04 21:59:01', 'pendiente', 'Le gusta barbie', 'Maria', 12),
(17, 13, 3, 20, 10, 0, 0, '2025-11-04 22:04:38', 'pendiente', 'Alergia a las papas', 'ANNA', 12),
(18, 5, 1, 21, 10, 1, 0, '2025-11-04 22:08:56', 'pendiente', '121', 'Alisson', 3),
(19, 8, 4, 22, 40, 1, 0, '2025-11-05 16:28:03', 'pendiente', '', 'Antoñito', 12),
(20, 17, 1, 23, 10, 0, 0, '2025-11-05 19:14:01', 'pendiente', 'SIN AMIGOS', 'SEBASTIAN', 8),
(21, 20, 1, 24, 10, 0, 0, '2026-01-29 07:14:10', 'pendiente', 'alergia a los monos', 'Pepe', 8),
(22, 20, 3, 25, 32, 1, 1, '2026-02-21 00:00:51', 'pendiente', 'alergia al algodon', 'Pepito', 5),
(23, 20, 4, 26, 30, 1, 1, '2026-02-21 00:11:18', 'pendiente', 'fsgsdf', 'Pepito', 3),
(24, 24, 2, 27, 15, 0, 0, '2026-03-06 23:15:55', 'pendiente', 'le gusta la musica', 'andru', 7),
(25, 24, 1, 28, 10, 0, 0, '2026-03-06 23:44:49', 'pendiente', 'hola', 'andru', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('cliente','admin') NOT NULL DEFAULT 'cliente',
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp(),
  `nombre` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `correo`, `password`, `rol`, `fecha_registro`, `nombre`) VALUES
(1, 'stuart.sh.26@gmail.com', '$2y$10$H6fYc5jymYflPTpmHGKI3uiTr.oiuWvbGloTYeMJgyoYmKGjhM.Yy', 'cliente', '2025-11-04 07:38:31', 'Stuart'),
(2, 'Valyygri@gmail.com', '$2y$10$JekSvfdXwProwAUuwxNUZ.iyRMr9GHOx/u9.0RrV7O.kjALWCY/IW', 'cliente', '2025-11-04 07:45:09', 'Valery'),
(5, 'merentiel@gmail.com', '$2y$10$M4SNAIBavU6cFK6smF97meQdKFl.iaMIeKJWkW/0DhsfaOpIJAg.6', 'cliente', '2025-11-04 13:45:13', 'Merentiel'),
(6, 'val@gmail.com', '$2y$10$ggkb1jx8meUY36.DYTFL/O9wZfxQh7910uUHoWmKBv9IqZn/AnS7u', 'cliente', '2025-11-04 16:11:48', 'Valery'),
(7, 'dark67815@gmail.com', '$2y$10$4qOU.xzaGVOd14kyeOpV.OBenRl6YMScRnCO37vMQXEkJSblkNc82', 'cliente', '2025-11-04 18:33:10', 'Jarem'),
(8, 'a@gmail.com', '$2y$10$oTGRuapkv6KQsWm052dAe.kMdZ9cRDl7PqalSm9aUfwrTkbvBmc.a', 'cliente', '2025-11-04 18:43:00', 'Andr'),
(9, 'pelpepe072@gmail.com', '$2y$10$Jm3zkNp6R/1b1Isvtl/WHeUl5CALdZa20KYn2KNKrJU1YzyS1H9BS', 'cliente', '2025-11-04 18:56:01', 'Joselete'),
(10, 'maria@gmail.com', '$2y$10$pCZDHu2/MC/j64KfTKv21ulQ5S4g8Ion4ONQKovkP3EXpAtciZvnG', 'cliente', '2025-11-04 19:29:33', 'maria'),
(11, 'ABC@GMAIL.COM', '$2y$10$rpvjvTSvC9/cjPweTUXR0.3c9IC6u/w3q1yA1GB6C6qLG9qz0iuCy', 'cliente', '2025-11-04 21:56:55', 'jUAN'),
(12, 'lucia@gmail.com', '$2y$10$.e/sgm0WOeO4XmFubmH8bOHXVm0gTh/k0hIBOJlBfAaJPV/Op4p2y', 'cliente', '2025-11-04 21:57:07', 'Lucia'),
(13, 'pepito@gmail.com', '$2y$10$Fr.0oSVWSac93ZDh0qdCROEySmDzUvFEWeFKiK3UrJGV.vifQZoua', 'cliente', '2025-11-04 22:01:21', 'Pepito'),
(14, 'luisfernandocunyaspacheco@gmail.com', '$2y$10$FpGZW2.auPPkxVjCBLSNne6fOu9SluGY4OC8e4CPONh53NNOB160i', 'cliente', '2025-11-04 22:47:42', 'Luis'),
(15, 'aronesromanihenry08@gmail.com', '$2y$10$3cs2QGw0D21Nb1ev8OAHTer79.pNFqW7XRma.Zx5PAaK52fAUhmb.', 'cliente', '2025-11-04 22:51:30', 'Henry'),
(16, '3milio31.ct@gmail.com', '$2y$10$MI4ydPwkS7FqlQCPU0f13u/PF6haKhx7HQw/9TaNNy6jE8kNYol6G', 'cliente', '2025-11-05 02:07:24', 'alfredo colonio'),
(17, 'JALVAREZ@CONTINNETAL.EDU.PE', '$2y$10$uKOOTcavx5OqIEkOLk7huuICOgb4sDuoDKP.Z39FQ68Dp6n7NfvjW', 'cliente', '2025-11-05 19:04:55', 'JOSÉ'),
(18, 'jperez@gmail.com', '$2y$10$3CDHPACAcUAx5HLmh42jNei/hP90b87V5I6dF7FOLY.FV8Lkt1xia', 'cliente', '2025-12-27 22:56:13', 'Juan Perez'),
(19, 'aaa@gmail.com', '$2y$10$DiMbWFjKta2KQputNpsUcuezvyos.ofmfThMBTIU/AP5MxGn3kvA2', 'cliente', '2026-01-29 01:28:20', 'aaasaa'),
(20, 'jmanuel@gmail.com', '$2y$10$EWJcL51AFWGDq.HkHm93VOSc7rfHWVudiWuGv6A.kT7JYJcCRW.06', 'cliente', '2026-01-29 06:45:42', 'Juan Manuel'),
(23, 'admin@happyjumping.com', '$2y$10$pfU/OzuU6lUCGWs0ysiBxeFeonFo/hln.XbFDITW68YxNmvFP5lRG', 'admin', '2026-02-20 02:06:29', 'Administrador'),
(24, 'andrusullcarayhuaman@gmail.com', '$2y$10$a4DOeBLKv0vfsafg7nxig.3.gAYc7ZikVDBZjRT4s2jM8v1HYFG8u', 'cliente', '2026-03-06 23:14:48', 'andru'),
(25, 'vianne@gmail.com', '$2y$10$gz1qVbox.Y7YF17imZ00zuV38kJVbLmxOw2o9jOQ88NkvdRlLjnfm', 'cliente', '2026-03-06 23:32:33', 'vi');

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_puntos_usuario`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_puntos_usuario` (
`id_usuario` int(11)
,`nombre` varchar(150)
,`correo` varchar(100)
,`puntos_totales` decimal(32,0)
,`partidas_jugadas` bigint(21)
,`mejor_puntaje` int(11)
);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `codigos_promocion`
--
ALTER TABLE `codigos_promocion`
  ADD PRIMARY KEY (`id_codigo`),
  ADD UNIQUE KEY `uk_codigo` (`codigo`),
  ADD KEY `idx_usuario` (`id_usuario`),
  ADD KEY `idx_promocion` (`id_promocion`);

--
-- Indices de la tabla `horarios_disponibles`
--
ALTER TABLE `horarios_disponibles`
  ADD PRIMARY KEY (`id_horario`),
  ADD UNIQUE KEY `uk_fecha_hora` (`fecha`,`hora_inicio`,`hora_fin`);

--
-- Indices de la tabla `notificaciones_push`
--
ALTER TABLE `notificaciones_push`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD PRIMARY KEY (`id_pago`),
  ADD UNIQUE KEY `uk_id_reserva` (`id_reserva`);

--
-- Indices de la tabla `paquetes`
--
ALTER TABLE `paquetes`
  ADD PRIMARY KEY (`id_paquete`);

--
-- Indices de la tabla `partidas`
--
ALTER TABLE `partidas`
  ADD PRIMARY KEY (`id_partida`),
  ADD KEY `idx_usuario` (`id_usuario`),
  ADD KEY `idx_personaje` (`id_personaje`),
  ADD KEY `idx_juego` (`juego`);

--
-- Indices de la tabla `personajes`
--
ALTER TABLE `personajes`
  ADD PRIMARY KEY (`id_personaje`);

--
-- Indices de la tabla `promociones`
--
ALTER TABLE `promociones`
  ADD PRIMARY KEY (`id_promocion`);

--
-- Indices de la tabla `reservas`
--
ALTER TABLE `reservas`
  ADD PRIMARY KEY (`id_reserva`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_paquete` (`id_paquete`),
  ADD KEY `id_horario` (`id_horario`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `codigos_promocion`
--
ALTER TABLE `codigos_promocion`
  MODIFY `id_codigo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `horarios_disponibles`
--
ALTER TABLE `horarios_disponibles`
  MODIFY `id_horario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT de la tabla `notificaciones_push`
--
ALTER TABLE `notificaciones_push`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `pagos`
--
ALTER TABLE `pagos`
  MODIFY `id_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `paquetes`
--
ALTER TABLE `paquetes`
  MODIFY `id_paquete` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `partidas`
--
ALTER TABLE `partidas`
  MODIFY `id_partida` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=129;

--
-- AUTO_INCREMENT de la tabla `personajes`
--
ALTER TABLE `personajes`
  MODIFY `id_personaje` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `promociones`
--
ALTER TABLE `promociones`
  MODIFY `id_promocion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `reservas`
--
ALTER TABLE `reservas`
  MODIFY `id_reserva` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_puntos_usuario`
--
DROP TABLE IF EXISTS `vista_puntos_usuario`;

CREATE ALGORITHM=UNDEFINED DEFINER=`u794501168_happyjumping`@`127.0.0.1` SQL SECURITY DEFINER VIEW `vista_puntos_usuario`  AS SELECT `u`.`id_usuario` AS `id_usuario`, `u`.`nombre` AS `nombre`, `u`.`correo` AS `correo`, coalesce(sum(`p`.`puntaje`),0) AS `puntos_totales`, coalesce(count(`p`.`id_partida`),0) AS `partidas_jugadas`, coalesce(max(`p`.`puntaje`),0) AS `mejor_puntaje` FROM (`usuarios` `u` left join `partidas` `p` on(`p`.`id_usuario` = `u`.`id_usuario`)) GROUP BY `u`.`id_usuario`, `u`.`nombre`, `u`.`correo` ;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `codigos_promocion`
--
ALTER TABLE `codigos_promocion`
  ADD CONSTRAINT `codigos_ibfk_1` FOREIGN KEY (`id_promocion`) REFERENCES `promociones` (`id_promocion`),
  ADD CONSTRAINT `codigos_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD CONSTRAINT `pagos_ibfk_1` FOREIGN KEY (`id_reserva`) REFERENCES `reservas` (`id_reserva`) ON DELETE CASCADE;

--
-- Filtros para la tabla `partidas`
--
ALTER TABLE `partidas`
  ADD CONSTRAINT `partidas_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `partidas_ibfk_2` FOREIGN KEY (`id_personaje`) REFERENCES `personajes` (`id_personaje`);

--
-- Filtros para la tabla `reservas`
--
ALTER TABLE `reservas`
  ADD CONSTRAINT `reservas_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `reservas_ibfk_2` FOREIGN KEY (`id_paquete`) REFERENCES `paquetes` (`id_paquete`),
  ADD CONSTRAINT `reservas_ibfk_3` FOREIGN KEY (`id_horario`) REFERENCES `horarios_disponibles` (`id_horario`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
