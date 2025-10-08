-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3307
-- Tiempo de generación: 08-10-2025 a las 17:27:47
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
-- Base de datos: `restaurantedb`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `idCategoria` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`idCategoria`, `nombre`) VALUES
(1, 'desayunos'),
(2, 'Bebidas'),
(3, 'almuerzos'),
(4, 'pasta'),
(5, 'postres');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalleorden`
--

CREATE TABLE `detalleorden` (
  `idDetalle` int(11) NOT NULL,
  `idOrden` int(11) NOT NULL,
  `idPlato` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `estado` enum('PENDIENTE','EN_PREPARACION','LISTO','CANCELADO') DEFAULT 'PENDIENTE'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalleorden`
--

INSERT INTO `detalleorden` (`idDetalle`, `idOrden`, `idPlato`, `cantidad`, `estado`) VALUES
(1, 1, 1, 2, 'LISTO'),
(2, 1, 1, 1, 'LISTO'),
(3, 2, 3, 1, 'LISTO'),
(4, 3, 2, 1, 'LISTO'),
(5, 3, 3, 3, 'LISTO'),
(6, 3, 1, 3, 'LISTO'),
(7, 4, 3, 1, 'LISTO'),
(8, 4, 1, 3, 'LISTO'),
(9, 6, 3, 6, 'LISTO'),
(10, 7, 1, 1, 'LISTO'),
(11, 11, 4, 3, 'LISTO'),
(12, 11, 3, 1, 'LISTO'),
(13, 12, 2, 3, 'LISTO'),
(14, 12, 3, 1, 'LISTO'),
(15, 13, 5, 3, 'LISTO'),
(16, 13, 3, 1, 'LISTO'),
(17, 14, 6, 3, 'LISTO'),
(18, 14, 3, 1, 'LISTO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleado`
--

CREATE TABLE `empleado` (
  `idEmpleado` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `idRol` int(11) NOT NULL,
  `estado` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleado`
--

INSERT INTO `empleado` (`idEmpleado`, `nombre`, `usuario`, `contrasena`, `idRol`, `estado`) VALUES
(1, 'stiben', 'stiben@gmail.com', '$2b$12$NA781QOoeJEEjWMef1IJ0e6gDsJYazjMTL6txhsVCcOqEz87tIIN6', 1, 1),
(5, 'felipe', 'felipe@gmail.com', '$2y$10$0a9z5A/x8hZ/p1i5aFt3/.mfRbOyMH7oDejbM426dElbG1v4mV/LW', 4, 1),
(6, 'juan', 'juan@gmail.com', '$2y$10$v4mNO6NJlem96T/mK3RsKuas1ojehvURVgB7vNVZGJ7xR1WoMv7VG', 3, 0),
(7, 'dilan', 'dilan@gamil.com', '$2y$10$C5wNOxPdhGlhz/LccnMEpOGU60MUdAfOOsZZXILPRJBNAPzLh2yUa', 2, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `factura`
--

CREATE TABLE `factura` (
  `idFactura` int(11) NOT NULL,
  `idOrden` int(11) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp(),
  `total` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `factura`
--

INSERT INTO `factura` (`idFactura`, `idOrden`, `fecha`, `total`) VALUES
(1, 1, '2025-09-22 22:24:40', 15000.00),
(2, 2, '2025-09-22 22:55:59', 2000.00),
(3, 3, '2025-09-22 23:01:20', 31000.00),
(4, 4, '2025-09-29 19:27:58', 17000.00),
(5, 6, '2025-09-29 19:41:20', 12000.00),
(6, 7, '2025-09-30 11:37:18', 5000.00),
(7, 11, '2025-10-07 10:22:06', 47000.00),
(8, 12, '2025-10-07 10:22:50', 32000.00),
(9, 13, '2025-10-07 11:55:45', 92000.00),
(10, 14, '2025-10-07 15:01:24', 17000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mesa`
--

CREATE TABLE `mesa` (
  `idMesa` int(11) NOT NULL,
  `numeroMesa` int(11) NOT NULL,
  `estado` enum('LIBRE','OCUPADA') DEFAULT 'LIBRE'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mesa`
--

INSERT INTO `mesa` (`idMesa`, `numeroMesa`, `estado`) VALUES
(1, 1, 'LIBRE'),
(2, 2, 'LIBRE'),
(4, 3, 'LIBRE');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orden`
--

CREATE TABLE `orden` (
  `idOrden` int(11) NOT NULL,
  `idMesa` int(11) NOT NULL,
  `idMesero` int(11) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp(),
  `estado` enum('PENDIENTE','EN_PREPARACION','LISTO','ENTREGADO','CERRADO') DEFAULT 'PENDIENTE'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `orden`
--

INSERT INTO `orden` (`idOrden`, `idMesa`, `idMesero`, `fecha`, `estado`) VALUES
(1, 1, 1, '2025-09-22 22:22:01', 'CERRADO'),
(2, 1, 1, '2025-09-22 22:55:18', 'CERRADO'),
(3, 1, 1, '2025-09-22 22:59:14', 'CERRADO'),
(4, 1, 1, '2025-09-29 19:21:22', 'CERRADO'),
(6, 1, 1, '2025-09-29 19:36:06', 'CERRADO'),
(7, 1, 1, '2025-09-30 11:35:01', 'CERRADO'),
(11, 1, 1, '2025-10-07 10:15:12', 'CERRADO'),
(12, 2, 6, '2025-10-07 10:17:30', 'CERRADO'),
(13, 1, 1, '2025-10-07 11:53:13', 'CERRADO'),
(14, 1, 7, '2025-10-07 14:59:30', 'CERRADO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago`
--

CREATE TABLE `pago` (
  `idPago` int(11) NOT NULL,
  `idFactura` int(11) NOT NULL,
  `metodo` enum('EFECTIVO','TARJETA','TRANSFERENCIA') NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pago`
--

INSERT INTO `pago` (`idPago`, `idFactura`, `metodo`, `monto`, `fecha`) VALUES
(1, 1, 'EFECTIVO', 15000.00, '2025-09-22 22:24:40'),
(2, 2, 'TARJETA', 2000.00, '2025-09-22 22:55:59'),
(3, 3, 'EFECTIVO', 31000.00, '2025-09-22 23:01:20'),
(4, 4, 'EFECTIVO', 17000.00, '2025-09-29 19:27:58'),
(5, 5, 'EFECTIVO', 12000.00, '2025-09-29 19:41:20'),
(6, 6, 'EFECTIVO', 5000.00, '2025-09-30 11:37:18'),
(7, 7, 'EFECTIVO', 47000.00, '2025-10-07 10:22:06'),
(8, 8, 'EFECTIVO', 32000.00, '2025-10-07 10:22:50'),
(9, 9, 'EFECTIVO', 92000.00, '2025-10-07 11:55:45'),
(10, 10, 'EFECTIVO', 17000.00, '2025-10-07 15:01:24');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `plato`
--

CREATE TABLE `plato` (
  `idPlato` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `idCategoria` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `plato`
--

INSERT INTO `plato` (`idPlato`, `nombre`, `precio`, `idCategoria`) VALUES
(1, 'Huevos ', 5000.00, 1),
(2, 'Calentado', 10000.00, 1),
(3, 'cafe', 2000.00, 2),
(4, 'arroz con pollo ', 15000.00, 3),
(5, 'italuina ', 30000.00, 4),
(6, 'postre de fresa ', 5000.00, 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `idRol` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`idRol`, `nombre`) VALUES
(1, 'Administrador'),
(2, 'Mesero'),
(3, 'Chef'),
(4, 'Cajero');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sesion`
--

CREATE TABLE `sesion` (
  `idSesion` int(11) NOT NULL,
  `idEmpleado` int(11) NOT NULL,
  `horaEntrada` datetime DEFAULT current_timestamp(),
  `horaSalida` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sesion`
--

INSERT INTO `sesion` (`idSesion`, `idEmpleado`, `horaEntrada`, `horaSalida`) VALUES
(20, 1, '2025-09-29 20:22:50', '2025-09-29 20:57:22'),
(21, 1, '2025-09-29 20:26:33', '2025-09-29 20:57:22'),
(22, 1, '2025-09-29 20:57:27', '2025-09-29 21:39:30'),
(23, 1, '2025-09-29 21:39:34', '2025-09-29 21:44:34'),
(24, 1, '2025-09-29 21:44:38', '2025-09-30 11:51:14'),
(25, 1, '2025-09-30 11:32:37', '2025-09-30 11:51:14'),
(26, 5, '2025-09-30 11:34:31', '2025-09-30 11:38:46'),
(27, 1, '2025-09-30 11:43:46', '2025-09-30 11:51:14'),
(28, 5, '2025-09-30 11:51:23', '2025-10-06 15:17:13'),
(30, 5, '2025-10-06 15:16:42', '2025-10-06 15:17:13'),
(31, 5, '2025-10-06 15:16:42', '2025-10-06 15:17:13'),
(32, 5, '2025-10-06 15:17:27', '2025-10-06 15:18:11'),
(34, 1, '2025-10-06 15:51:53', '2025-10-07 10:13:53'),
(35, 1, '2025-10-07 10:13:48', '2025-10-07 10:13:53'),
(36, 1, '2025-10-07 10:13:58', '2025-10-07 10:23:12'),
(37, 5, '2025-10-07 10:16:30', '2025-10-07 10:21:39'),
(38, 6, '2025-10-07 10:17:19', '2025-10-07 10:22:57'),
(39, 5, '2025-10-07 10:21:56', '2025-10-07 10:22:52'),
(40, 1, '2025-10-07 11:50:26', '2025-10-07 12:01:01'),
(41, 1, '2025-10-07 14:24:10', '2025-10-07 14:24:13'),
(42, 1, '2025-10-07 14:24:10', '2025-10-07 14:24:13'),
(43, 1, '2025-10-07 14:24:17', '2025-10-07 14:52:38'),
(44, 1, '2025-10-07 14:54:35', '2025-10-07 15:01:54'),
(45, 7, '2025-10-07 14:56:54', '2025-10-07 14:57:25'),
(46, 7, '2025-10-07 14:59:21', NULL),
(47, 6, '2025-10-07 15:00:06', '2025-10-07 15:01:43'),
(48, 1, '2025-10-07 15:02:37', NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`idCategoria`);

--
-- Indices de la tabla `detalleorden`
--
ALTER TABLE `detalleorden`
  ADD PRIMARY KEY (`idDetalle`),
  ADD KEY `idOrden` (`idOrden`),
  ADD KEY `idPlato` (`idPlato`);

--
-- Indices de la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD PRIMARY KEY (`idEmpleado`),
  ADD UNIQUE KEY `usuario` (`usuario`),
  ADD KEY `idRol` (`idRol`);

--
-- Indices de la tabla `factura`
--
ALTER TABLE `factura`
  ADD PRIMARY KEY (`idFactura`),
  ADD KEY `idOrden` (`idOrden`);

--
-- Indices de la tabla `mesa`
--
ALTER TABLE `mesa`
  ADD PRIMARY KEY (`idMesa`),
  ADD UNIQUE KEY `numeroMesa` (`numeroMesa`);

--
-- Indices de la tabla `orden`
--
ALTER TABLE `orden`
  ADD PRIMARY KEY (`idOrden`),
  ADD KEY `idMesa` (`idMesa`),
  ADD KEY `idMesero` (`idMesero`);

--
-- Indices de la tabla `pago`
--
ALTER TABLE `pago`
  ADD PRIMARY KEY (`idPago`),
  ADD KEY `idFactura` (`idFactura`);

--
-- Indices de la tabla `plato`
--
ALTER TABLE `plato`
  ADD PRIMARY KEY (`idPlato`),
  ADD KEY `idCategoria` (`idCategoria`);

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`idRol`);

--
-- Indices de la tabla `sesion`
--
ALTER TABLE `sesion`
  ADD PRIMARY KEY (`idSesion`),
  ADD KEY `idEmpleado` (`idEmpleado`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `idCategoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `detalleorden`
--
ALTER TABLE `detalleorden`
  MODIFY `idDetalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de la tabla `empleado`
--
ALTER TABLE `empleado`
  MODIFY `idEmpleado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `factura`
--
ALTER TABLE `factura`
  MODIFY `idFactura` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `mesa`
--
ALTER TABLE `mesa`
  MODIFY `idMesa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `orden`
--
ALTER TABLE `orden`
  MODIFY `idOrden` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `pago`
--
ALTER TABLE `pago`
  MODIFY `idPago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `plato`
--
ALTER TABLE `plato`
  MODIFY `idPlato` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `idRol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `sesion`
--
ALTER TABLE `sesion`
  MODIFY `idSesion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalleorden`
--
ALTER TABLE `detalleorden`
  ADD CONSTRAINT `detalleorden_ibfk_1` FOREIGN KEY (`idOrden`) REFERENCES `orden` (`idOrden`),
  ADD CONSTRAINT `detalleorden_ibfk_2` FOREIGN KEY (`idPlato`) REFERENCES `plato` (`idPlato`);

--
-- Filtros para la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD CONSTRAINT `empleado_ibfk_1` FOREIGN KEY (`idRol`) REFERENCES `rol` (`idRol`);

--
-- Filtros para la tabla `factura`
--
ALTER TABLE `factura`
  ADD CONSTRAINT `factura_ibfk_1` FOREIGN KEY (`idOrden`) REFERENCES `orden` (`idOrden`);

--
-- Filtros para la tabla `orden`
--
ALTER TABLE `orden`
  ADD CONSTRAINT `orden_ibfk_1` FOREIGN KEY (`idMesa`) REFERENCES `mesa` (`idMesa`),
  ADD CONSTRAINT `orden_ibfk_2` FOREIGN KEY (`idMesero`) REFERENCES `empleado` (`idEmpleado`);

--
-- Filtros para la tabla `pago`
--
ALTER TABLE `pago`
  ADD CONSTRAINT `pago_ibfk_1` FOREIGN KEY (`idFactura`) REFERENCES `factura` (`idFactura`);

--
-- Filtros para la tabla `plato`
--
ALTER TABLE `plato`
  ADD CONSTRAINT `plato_ibfk_1` FOREIGN KEY (`idCategoria`) REFERENCES `categoria` (`idCategoria`);

--
-- Filtros para la tabla `sesion`
--
ALTER TABLE `sesion`
  ADD CONSTRAINT `sesion_ibfk_1` FOREIGN KEY (`idEmpleado`) REFERENCES `empleado` (`idEmpleado`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
