

-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 23-12-2025 a las 23:57:07
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";
USE merkagro_db;


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `merkagro`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `departamentos`
--

CREATE TABLE `departamentos` (
  `id_departamento` bigint(20) NOT NULL,
  `nombre_departamento` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `departamentos`
--

INSERT INTO `departamentos` (`id_departamento`, `nombre_departamento`) VALUES
(1, 'Amazonas'),
(2, 'Antioquia'),
(3, 'Arauca'),
(4, 'Atlántico'),
(5, 'Bogotá'),
(6, 'Bolívar'),
(7, 'Boyacá'),
(8, 'Caldas'),
(9, 'Caquetá'),
(10, 'Casanare'),
(11, 'Cauca'),
(12, 'Cesar'),
(13, 'Chocó'),
(14, 'Córdoba'),
(15, 'Cundinamarca'),
(16, 'Guainía'),
(17, 'Guaviare'),
(18, 'Huila'),
(19, 'La Guajira'),
(20, 'Magdalena'),
(21, 'Meta'),
(22, 'Nariño'),
(23, 'Norte de Santander'),
(24, 'Putumayo'),
(25, 'Quindío'),
(26, 'Risaralda'),
(27, 'San Andrés y Providencia'),
(28, 'Santander'),
(29, 'Sucre'),
(30, 'Tolima'),
(31, 'Valle del Cauca'),
(32, 'Vaupés'),
(33, 'Vichada');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `direcciones`
--

CREATE TABLE `direcciones` (
  `direccion_id` bigint(20) NOT NULL,
  `direccion` varchar(255) NOT NULL,
  `alias` varchar(100) NOT NULL,
  `telefono_contacto` varchar(20) DEFAULT NULL,
  `es_principal` bit(1) NOT NULL,
  `nombre_destinatario` varchar(255) DEFAULT NULL,
  `municipio_id` bigint(20) NOT NULL,
  `usuario_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `direcciones`
--

INSERT INTO `direcciones` (`direccion_id`, `direccion`, `alias`, `telefono_contacto`, `es_principal`, `nombre_destinatario`, `municipio_id`, `usuario_id`) VALUES
(1, 'Calle 10 # 20-30', 'Casa Principal', '3201234567', b'1', 'Carlos Gomez', 915, 1),
(2, 'Calle 15 # 12-40', 'Apartamento Residencial', '3009876543', b'1', 'Maria Lopez', 12, 2),
(3, 'Carrera 8 # 22-10', 'Casa Familiar', '3112345678', b'1', 'Jose Perez', 1093, 3),
(4, 'Avenida 30 # 5-15', 'Apartamento Centro', '3148765432', b'1', 'Ana Rodriguez', 31, 4),
(5, 'Calle 50 # 30-60', 'Casa Esquinera', '3196543210', b'1', 'Luis Martinez', 167, 5),
(6, 'Carrera 9 # 18-22', 'Casa de Familia', '3154321098', b'1', 'Elena Diaz', 915, 6),
(7, 'Calle 25 # 14-30', 'Residencia', '3205678901', b'1', 'Ricardo Hernandez', 12, 7),
(8, 'Avenida 7 # 10-80', 'Vivienda', '3108765432', b'1', 'Patricia Cruz', 1093, 8),
(9, 'Carrera 5 # 50-15', 'Domicilio Personal', '3112345678', b'1', 'Eduardo Sanchez', 31, 9),
(10, 'Calle 18 # 20-25', 'Apartamento Lujo', '3123456789', b'1', 'Juliana Jimenez', 167, 10),
(11, 'Calle 10 # 15-30', 'Oficina Comercial', '3012345678', b'1', 'Juan Castro', 915, 11),
(12, 'Carrera 12 # 5-10', 'Oficina Ejecutiva', '3109876543', b'1', 'Sofia Perez', 12, 12),
(13, 'Calle 30 # 25-50', 'Oficina Principal', '3208765432', b'1', 'Carlos Vargas', 1093, 13),
(14, 'Avenida 6 # 12-70', 'Sede Administrativa', '3001234567', b'1', 'Maria Gonzalez', 31, 14),
(15, 'Calle 40 # 12-80', 'Sucursal Centro', '3149876543', b'1', 'Felipe Martinez', 167, 15),
(16, 'Carrera 10 # 22-25', 'Matriz Comercial', '3101234567', b'1', 'Lucia Ramirez', 915, 16),
(17, 'Calle 5 # 12-15', 'Punto de Venta', '3198765432', b'1', 'Oscar Lopez', 12, 17),
(18, 'Avenida 18 # 3-45', 'Almacén Logístico', '3008765432', b'1', 'Antonio Paredes', 1093, 18),
(19, 'Carrera 4 # 10-50', 'Centro de Distribución', '3103456789', b'1', 'Andrea Martinez', 31, 19),
(20, 'Calle 20 # 35-10', 'Oficina de Ventas', '3129876543', b'1', 'David Silva', 167, 20),
(21, 'Calle 8 # 10-20', 'Casa Residencial Nueva', '3145678912', b'1', 'David Gutierrez', 915, 20),
(22, 'Carrera 18 # 5-30', 'Apartamento Nuevo', '3156789023', b'1', 'Isabel Fernandez', 12, 21),
(23, 'Avenida 22 # 15-45', 'Domicilio Nuevo', '3167890134', b'1', 'Miguel Torres', 1093, 22),
(24, 'Calle 12 # 20-35', 'Casa Nueva', '3178901245', b'1', 'Gabriela Soto', 31, 23),
(25, 'Carrera 15 # 8-25', 'Oficina Moderna', '3189012356', b'1', 'Fernando Reyes', 167, 24),
(26, 'Avenida 25 # 30-50', 'Centro de Negocios', '3190123467', b'1', 'Catalina Morales', 915, 25),
(27, 'Calle 28 # 45-60', 'Comercial Distrito', '3201234578', b'1', 'Daniel Herrera', 12, 26);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `documentos_asociacion`
--

CREATE TABLE `documentos_asociacion` (
  `id_documento` bigint(20) NOT NULL,
  `fecha_creacion` datetime(6) DEFAULT NULL,
  `fecha_modificacion` datetime(6) DEFAULT NULL,
  `comentario` varchar(255) DEFAULT NULL,
  `estado` varchar(255) NOT NULL,
  `documento_url` varchar(255) NOT NULL,
  `asociacion_id` bigint(20) NOT NULL,
  `tipo_documento_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `documentos_asociacion`
--

INSERT INTO `documentos_asociacion` (`id_documento`, `fecha_creacion`, `fecha_modificacion`, `comentario`, `estado`, `documento_url`, `asociacion_id`, `tipo_documento_id`) VALUES
(1, '2025-11-15 10:30:00.000000', NULL, 'Cámara de comercio en revisión', 'pendiente_revision', 'https://pshvhancwnhoyeprbdzs.supabase.co/storage/v1/object/public/prueba/pdf/camara-comercio/22_si.pdf', 1, 1),
(2, '2025-11-15 10:35:00.000000', NULL, 'Cédula de representante legal', 'pendiente_revision', 'https://pshvhancwnhoyeprbdzs.supabase.co/storage/v1/object/public/prueba/pdf/cedula/22_si.pdf', 1, 2),
(3, '2025-11-15 10:40:00.000000', NULL, 'Certificado bancario en proceso', 'pendiente_revision', 'https://pshvhancwnhoyeprbdzs.supabase.co/storage/v1/object/public/prueba/pdf/certificado-bancario/22_si.pdf', 1, 3),
(4, '2025-11-15 10:45:00.000000', NULL, 'RUT en validación', 'pendiente_revision', 'https://pshvhancwnhoyeprbdzs.supabase.co/storage/v1/object/public/prueba/pdf/rut/22_si.pdf', 1, 4),
(5, '2025-11-18 11:20:00.000000', NULL, 'Cámara de comercio en revisión', 'pendiente_revision', 'https://pshvhancwnhoyeprbdzs.supabase.co/storage/v1/object/public/prueba/pdf/camara-comercio/23_si.pdf', 2, 1),
(6, '2025-11-18 11:25:00.000000', NULL, 'Cédula de representante legal', 'pendiente_revision', 'https://pshvhancwnhoyeprbdzs.supabase.co/storage/v1/object/public/prueba/pdf/cedula/23_si.pdf', 2, 2),
(7, '2025-11-18 11:30:00.000000', NULL, 'Certificado bancario en revisión', 'pendiente_revision', 'https://pshvhancwnhoyeprbdzs.supabase.co/storage/v1/object/public/prueba/pdf/certificado-bancario/23_si.pdf', 2, 3),
(8, '2025-11-18 11:35:00.000000', NULL, 'RUT en validación', 'pendiente_revision', 'https://pshvhancwnhoyeprbdzs.supabase.co/storage/v1/object/public/prueba/pdf/rut/23_si.pdf', 2, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresas`
--

CREATE TABLE `empresas` (
  `id_empresa` bigint(20) NOT NULL,
  `fecha_creacion` datetime(6) DEFAULT NULL,
  `fecha_modificacion` datetime(6) DEFAULT NULL,
  `nit` bigint(20) NOT NULL,
  `informacion_adicional` varchar(255) DEFAULT NULL,
  `correo_empresa` varchar(255) NOT NULL,
  `tipo_cuenta` varchar(255) NOT NULL,
  `razon_social` varchar(255) NOT NULL,
  `barrio` varchar(255) NOT NULL,
  `telefono_empresa` varchar(255) NOT NULL,
  `direccion_texto` varchar(255) NOT NULL,
  `municipio_id` bigint(20) NOT NULL,
  `usuario_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empresas`
--

INSERT INTO `empresas` (`id_empresa`, `fecha_creacion`, `fecha_modificacion`, `nit`, `informacion_adicional`, `correo_empresa`, `tipo_cuenta`, `razon_social`, `barrio`, `telefono_empresa`, `direccion_texto`, `municipio_id`, `usuario_id`) VALUES
(1, '2024-02-10 14:30:00.000000', '2025-12-10 11:30:00.000000', 9001234567, 'Empresa de tecnología con 15 años de experiencia', 'tecnologia@mail.com', 'compradora', 'Tecnología S.A.', 'Centro', '3101234567', 'Calle 10 # 20-30', 915, 11),
(2, '2024-03-15 11:45:00.000000', '2025-12-08 14:45:00.000000', 9002345678, 'Proveedor de productos electrónicos de primera calidad', 'productos@mail.com', 'vendedora', 'Electro Pro S.A.', 'Zona Industrial', '3112345678', 'Carrera 15 # 12-45', 12, 12),
(3, '2024-04-20 09:20:00.000000', '2025-12-15 10:20:00.000000', 9003456789, 'Venta de productos alimenticios frescos y naturales', 'alimentos@mail.com', 'compradora', 'Alimentos S.A.', 'Barrio Obrero', '3123456789', 'Avenida 7 # 10-30', 1093, 13),
(4, '2024-05-05 16:50:00.000000', '2025-11-30 09:15:00.000000', 9004567890, 'Distribución de materiales de construcción importados', 'distribucion@mail.com', 'vendedora', 'Construcciones S.A.', 'El Trapiche', '3145678901', 'Calle 50 # 5-60', 31, 14),
(5, '2024-06-12 10:10:00.000000', '2025-12-12 15:30:00.000000', 9005678901, 'Servicios financieros especializados en créditos', 'finanzas@mail.com', 'compradora', 'Servicios Financieros Ltda.', 'La Candelaria', '3156789012', 'Carrera 5 # 20-15', 167, 15),
(6, '2024-07-22 18:30:00.000000', '2025-12-05 13:50:00.000000', 9006789012, 'Venta de tecnología y gadgets innovadores', 'gadgets@mail.com', 'vendedora', 'Gadgets Pro S.A.', 'Bajo Techo', '3167890123', 'Avenida 30 # 10-25', 915, 16),
(7, '2024-08-18 12:25:00.000000', '2025-11-28 16:20:00.000000', 9007890123, 'Servicios de consultoría empresarial integral', 'consultoria@mail.com', 'compradora', 'Consultoría Integral Ltda.', 'El Parque', '3178901234', 'Calle 9 # 25-40', 12, 17),
(8, '2024-09-25 08:15:00.000000', '2025-12-03 11:45:00.000000', 9008901234, 'Proveedor de insumos médicos certificados', 'insumos@mail.com', 'vendedora', 'Medicina S.A.', 'Las Aguas', '3189012345', 'Carrera 3 # 15-80', 1093, 18),
(9, '2024-10-05 14:40:00.000000', '2025-12-11 10:15:00.000000', 9009012345, 'Comercialización de productos de limpieza ecológicos', 'limpieza@mail.com', 'compradora', 'Limpieza Total Ltda.', 'Las Palmas', '3190123456', 'Avenida 45 # 50-10', 31, 19),
(10, '2024-11-11 09:10:00.000000', '2025-11-25 14:30:00.000000', 9000123456, 'Distribución de ropa y calzado de marca', 'ropa@mail.com', 'vendedora', 'Moda y Estilo S.A.', 'El Centro', '3201234567', 'Calle 18 # 40-12', 167, 20),
(11, '2025-11-15 10:30:00.000000', '2025-12-18 09:20:00.000000', 9010234567, 'Distribuidora de granos y productos agrícolas', 'agroproductos@mail.com', 'vendedora', 'AgroMercado Ltda.', 'San Alonso', '3212345678', 'Carrera 20 # 10-35', 12, 23),
(12, '2025-11-20 14:15:00.000000', '2025-12-19 11:50:00.000000', 9011345678, 'Venta de productos organicos y ecologicos', 'organicos@mail.com', 'vendedora', 'EcoVida S.A.', 'Los Andes', '3223456789', 'Calle 25 # 30-45', 915, 24),
(13, '2025-12-01 08:45:00.000000', '2025-12-20 14:25:00.000000', 9012456789, 'Empresa de distribucion de lacteos frescos', 'lacteos@mail.com', 'vendedora', 'LaVaca S.A.S', 'Centro Mercadeo', '3234567890', 'Avenida Principal # 5-50', 1093, 25);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `municipios`
--

CREATE TABLE `municipios` (
  `id_municipios` bigint(20) NOT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `departamento_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `municipios`
--

INSERT INTO `municipios` (`id_municipios`, `nombre`, `departamento_id`) VALUES
(1, 'Leticia', 1),
(2, 'El Encanto', 1),
(3, 'La Chorrera', 1),
(4, 'La Pedrera', 1),
(5, 'La Victoria', 1),
(6, 'Puerto Arica', 1),
(7, 'Puerto Nariño', 1),
(8, 'Puerto Santander', 1),
(9, 'Tarapacá', 1),
(10, 'Puerto Alegría', 1),
(11, 'Miriti Paraná', 1),
(12, 'Medellín', 2),
(13, 'Abejorral', 2),
(14, 'Abriaquí', 2),
(15, 'Alejandría', 2),
(16, 'Amagá', 2),
(17, 'Amalfi', 2),
(18, 'Andes', 2),
(19, 'Angelópolis', 2),
(20, 'Angostura', 2),
(21, 'Anorí', 2),
(22, 'Anza', 2),
(23, 'Apartadó', 2),
(24, 'Arboletes', 2),
(25, 'Argelia', 2),
(26, 'Armenia', 2),
(27, 'Barbosa', 2),
(28, 'Bello', 2),
(29, 'Betania', 2),
(30, 'Betulia', 2),
(31, 'Ciudad Bolívar', 2),
(32, 'Briceño', 2),
(33, 'Buriticá', 2),
(34, 'Cáceres', 2),
(35, 'Caicedo', 2),
(36, 'Caldas', 2),
(37, 'Campamento', 2),
(38, 'Cañasgordas', 2),
(39, 'Caracolí', 2),
(40, 'Caramanta', 2),
(41, 'Carepa', 2),
(42, 'Carolina', 2),
(43, 'Caucasia', 2),
(44, 'Chigorodó', 2),
(45, 'Cisneros', 2),
(46, 'Cocorná', 2),
(47, 'Concepción', 2),
(48, 'Concordia', 2),
(49, 'Copacabana', 2),
(50, 'Dabeiba', 2),
(51, 'Don Matías', 2),
(52, 'Ebéjico', 2),
(53, 'El Bagre', 2),
(54, 'Entrerrios', 2),
(55, 'Envigado', 2),
(56, 'Fredonia', 2),
(57, 'Giraldo', 2),
(58, 'Girardota', 2),
(59, 'Gómez Plata', 2),
(60, 'Guadalupe', 2),
(61, 'Guarne', 2),
(62, 'Guatapé', 2),
(63, 'Heliconia', 2),
(64, 'Hispania', 2),
(65, 'Itagui', 2),
(66, 'Ituango', 2),
(67, 'Belmira', 2),
(68, 'Jericó', 2),
(69, 'La Ceja', 2),
(70, 'La Estrella', 2),
(71, 'La Pintada', 2),
(72, 'La Unión', 2),
(73, 'Liborina', 2),
(74, 'Maceo', 2),
(75, 'Marinilla', 2),
(76, 'Montebello', 2),
(77, 'Murindó', 2),
(78, 'Mutatá', 2),
(79, 'Nariño', 2),
(80, 'Necoclí', 2),
(81, 'Nechí', 2),
(82, 'Olaya', 2),
(83, 'Peñol', 2),
(84, 'Peque', 2),
(85, 'Pueblorrico', 2),
(86, 'Puerto Berrío', 2),
(87, 'Puerto Nare', 2),
(88, 'Puerto Triunfo', 2),
(89, 'Remedios', 2),
(90, 'Retiro', 2),
(91, 'Rionegro', 2),
(92, 'Sabanalarga', 2),
(93, 'Sabaneta', 2),
(94, 'Salgar', 2),
(95, 'San Francisco', 2),
(96, 'San Jerónimo', 2),
(97, 'San Luis', 2),
(98, 'San Pedro', 2),
(99, 'San Rafael', 2),
(100, 'San Roque', 2),
(101, 'San Vicente', 2),
(102, 'Santa Bárbara', 2),
(103, 'Santo Domingo', 2),
(104, 'El Santuario', 2),
(105, 'Segovia', 2),
(106, 'Sopetrán', 2),
(107, 'Támesis', 2),
(108, 'Tarazá', 2),
(109, 'Tarso', 2),
(110, 'Titiribí', 2),
(111, 'Toledo', 2),
(112, 'Turbo', 2),
(113, 'Uramita', 2),
(114, 'Urrao', 2),
(115, 'Valdivia', 2),
(116, 'Valparaíso', 2),
(117, 'Vegachí', 2),
(118, 'Venecia', 2),
(119, 'Yalí', 2),
(120, 'Yarumal', 2),
(121, 'Yolombó', 2),
(122, 'Yondó', 2),
(123, 'Zaragoza', 2),
(124, 'San Pedro de Uraba', 2),
(125, 'Santafé de Antioquia', 2),
(126, 'Santa Rosa de Osos', 2),
(127, 'San Andrés de Cuerquía', 2),
(128, 'Vigía del Fuerte', 2),
(129, 'San José de La Montaña', 2),
(130, 'San Juan de Urabá', 2),
(131, 'El Carmen de Viboral', 2),
(132, 'San Carlos', 2),
(133, 'Frontino', 2),
(134, 'Granada', 2),
(135, 'Jardín', 2),
(136, 'Sonsón', 2),
(137, 'Arauquita', 3),
(138, 'Cravo Norte', 3),
(139, 'Fortul', 3),
(140, 'Puerto Rondón', 3),
(141, 'Saravena', 3),
(142, 'Tame', 3),
(143, 'Arauca', 3),
(144, 'Barranquilla', 4),
(145, 'Baranoa', 4),
(146, 'Candelaria', 4),
(147, 'Galapa', 4),
(148, 'Luruaco', 4),
(149, 'Malambo', 4),
(150, 'Manatí', 4),
(151, 'Piojó', 4),
(152, 'Polonuevo', 4),
(153, 'Sabanagrande', 4),
(154, 'Sabanalarga', 4),
(155, 'Santa Lucía', 4),
(156, 'Santo Tomás', 4),
(157, 'Soledad', 4),
(158, 'Suan', 4),
(159, 'Tubará', 4),
(160, 'Usiacurí', 4),
(161, 'Juan de Acosta', 4),
(162, 'Palmar de Varela', 4),
(163, 'Campo de La Cruz', 4),
(164, 'Repelón', 4),
(165, 'Puerto Colombia', 4),
(166, 'Ponedera', 4),
(167, 'Bogotá D.C.', 5),
(168, 'Achí', 6),
(169, 'Arenal', 6),
(170, 'Arjona', 6),
(171, 'Arroyohondo', 6),
(172, 'Calamar', 6),
(173, 'Cantagallo', 6),
(174, 'Cicuco', 6),
(175, 'Córdoba', 6),
(176, 'Clemencia', 6),
(177, 'El Guamo', 6),
(178, 'Magangué', 6),
(179, 'Mahates', 6),
(180, 'Margarita', 6),
(181, 'Montecristo', 6),
(182, 'Mompós', 6),
(183, 'Morales', 6),
(184, 'Norosí', 6),
(185, 'Pinillos', 6),
(186, 'Regidor', 6),
(187, 'Río Viejo', 6),
(188, 'San Estanislao', 6),
(189, 'San Fernando', 6),
(190, 'San Juan Nepomuceno', 6),
(191, 'Santa Catalina', 6),
(192, 'Santa Rosa', 6),
(193, 'Simití', 6),
(194, 'Soplaviento', 6),
(195, 'Talaigua Nuevo', 6),
(196, 'Tiquisio', 6),
(197, 'Turbaco', 6),
(198, 'Turbaná', 6),
(199, 'Villanueva', 6),
(200, 'Barranco de Loba', 6),
(201, 'Santa Rosa del Sur', 6),
(202, 'Hatillo de Loba', 6),
(203, 'El Carmen de Bolívar', 6),
(204, 'San Martín de Loba', 6),
(205, 'Altos del Rosario', 6),
(206, 'San Jacinto del Cauca', 6),
(207, 'San Pablo de Borbur', 6),
(208, 'San Jacinto', 6),
(209, 'El Peñón', 6),
(210, 'Cartagena', 6),
(211, 'María la Baja', 6),
(212, 'San Cristóbal', 6),
(213, 'Zambrano', 6),
(214, 'Tununguá', 7),
(215, 'Motavita', 7),
(216, 'Ciénega', 7),
(217, 'Tunja', 7),
(218, 'Almeida', 7),
(219, 'Aquitania', 7),
(220, 'Arcabuco', 7),
(221, 'Berbeo', 7),
(222, 'Betéitiva', 7),
(223, 'Boavita', 7),
(224, 'Boyacá', 7),
(225, 'Briceño', 7),
(226, 'Buena Vista', 7),
(227, 'Busbanzá', 7),
(228, 'Caldas', 7),
(229, 'Campohermoso', 7),
(230, 'Cerinza', 7),
(231, 'Chinavita', 7),
(232, 'Chiquinquirá', 7),
(233, 'Chiscas', 7),
(234, 'Chita', 7),
(235, 'Chitaraque', 7),
(236, 'Chivatá', 7),
(237, 'Cómbita', 7),
(238, 'Coper', 7),
(239, 'Corrales', 7),
(240, 'Covarachía', 7),
(241, 'Cubará', 7),
(242, 'Cucaita', 7),
(243, 'Cuítiva', 7),
(244, 'Chíquiza', 7),
(245, 'Chivor', 7),
(246, 'Duitama', 7),
(247, 'El Cocuy', 7),
(248, 'El Espino', 7),
(249, 'Firavitoba', 7),
(250, 'Floresta', 7),
(251, 'Gachantivá', 7),
(252, 'Gameza', 7),
(253, 'Garagoa', 7),
(254, 'Guacamayas', 7),
(255, 'Guateque', 7),
(256, 'Guayatá', 7),
(257, 'Güicán', 7),
(258, 'Iza', 7),
(259, 'Jenesano', 7),
(260, 'Jericó', 7),
(261, 'Labranzagrande', 7),
(262, 'La Capilla', 7),
(263, 'La Victoria', 7),
(264, 'Macanal', 7),
(265, 'Maripí', 7),
(266, 'Miraflores', 7),
(267, 'Mongua', 7),
(268, 'Monguí', 7),
(269, 'Moniquirá', 7),
(270, 'Muzo', 7),
(271, 'Nobsa', 7),
(272, 'Nuevo Colón', 7),
(273, 'Oicatá', 7),
(274, 'Otanche', 7),
(275, 'Pachavita', 7),
(276, 'Páez', 7),
(277, 'Paipa', 7),
(278, 'Pajarito', 7),
(279, 'Panqueba', 7),
(280, 'Pauna', 7),
(281, 'Paya', 7),
(282, 'Pesca', 7),
(283, 'Pisba', 7),
(284, 'Puerto Boyacá', 7),
(285, 'Quípama', 7),
(286, 'Ramiriquí', 7),
(287, 'Ráquira', 7),
(288, 'Rondón', 7),
(289, 'Saboyá', 7),
(290, 'Sáchica', 7),
(291, 'Samacá', 7),
(292, 'San Eduardo', 7),
(293, 'San Mateo', 7),
(294, 'Santana', 7),
(295, 'Santa María', 7),
(296, 'Santa Sofía', 7),
(297, 'Sativanorte', 7),
(298, 'Sativasur', 7),
(299, 'Siachoque', 7),
(300, 'Soatá', 7),
(301, 'Socotá', 7),
(302, 'Socha', 7),
(303, 'Sogamoso', 7),
(304, 'Somondoco', 7),
(305, 'Sora', 7),
(306, 'Sotaquirá', 7),
(307, 'Soracá', 7),
(308, 'Susacón', 7),
(309, 'Sutamarchán', 7),
(310, 'Sutatenza', 7),
(311, 'Tasco', 7),
(312, 'Tenza', 7),
(313, 'Tibaná', 7),
(314, 'Tinjacá', 7),
(315, 'Tipacoque', 7),
(316, 'Toca', 7),
(317, 'Tópaga', 7),
(318, 'Tota', 7),
(319, 'Turmequé', 7),
(320, 'Tutazá', 7),
(321, 'Umbita', 7),
(322, 'Ventaquemada', 7),
(323, 'Viracachá', 7),
(324, 'Zetaquira', 7),
(325, 'Togüí', 7),
(326, 'Villa de Leyva', 7),
(327, 'Paz de Río', 7),
(328, 'Santa Rosa de Viterbo', 7),
(329, 'San Pablo de Borbur', 7),
(330, 'San Luis de Gaceno', 7),
(331, 'San José de Pare', 7),
(332, 'San Miguel de Sema', 7),
(333, 'Tuta', 7),
(334, 'Tibasosa', 7),
(335, 'La Uvita', 7),
(336, 'Belén', 7),
(337, 'Manizales', 8),
(338, 'Aguadas', 8),
(339, 'Anserma', 8),
(340, 'Aranzazu', 8),
(341, 'Belalcázar', 8),
(342, 'Chinchiná', 8),
(343, 'Filadelfia', 8),
(344, 'La Dorada', 8),
(345, 'La Merced', 8),
(346, 'Manzanares', 8),
(347, 'Marmato', 8),
(348, 'Marulanda', 8),
(349, 'Neira', 8),
(350, 'Norcasia', 8),
(351, 'Pácora', 8),
(352, 'Palestina', 8),
(353, 'Pensilvania', 8),
(354, 'Riosucio', 8),
(355, 'Risaralda', 8),
(356, 'Salamina', 8),
(357, 'Samaná', 8),
(358, 'San José', 8),
(359, 'Supía', 8),
(360, 'Victoria', 8),
(361, 'Villamaría', 8),
(362, 'Viterbo', 8),
(363, 'Marquetalia', 8),
(364, 'Florencia', 9),
(365, 'Albania', 9),
(366, 'Curillo', 9),
(367, 'El Doncello', 9),
(368, 'El Paujil', 9),
(369, 'Morelia', 9),
(370, 'Puerto Rico', 9),
(371, 'Solano', 9),
(372, 'Solita', 9),
(373, 'Valparaíso', 9),
(374, 'San José del Fragua', 9),
(375, 'Belén de Los Andaquies', 9),
(376, 'Cartagena del Chairá', 9),
(377, 'Milán', 9),
(378, 'La Montañita', 9),
(379, 'San Vicente del Caguán', 9),
(380, 'Yopal', 10),
(381, 'Aguazul', 10),
(382, 'Chámeza', 10),
(383, 'Hato Corozal', 10),
(384, 'La Salina', 10),
(385, 'Monterrey', 10),
(386, 'Pore', 10),
(387, 'Recetor', 10),
(388, 'Sabanalarga', 10),
(389, 'Sácama', 10),
(390, 'Tauramena', 10),
(391, 'Trinidad', 10),
(392, 'Villanueva', 10),
(393, 'San Luis de Gaceno', 10),
(394, 'Paz de Ariporo', 10),
(395, 'Nunchía', 10),
(396, 'Maní', 10),
(397, 'Támara', 10),
(398, 'Orocué', 10),
(399, 'Popayán', 11),
(400, 'Almaguer', 11),
(401, 'Argelia', 11),
(402, 'Balboa', 11),
(403, 'Bolívar', 11),
(404, 'Buenos Aires', 11),
(405, 'Cajibío', 11),
(406, 'Caldono', 11),
(407, 'Caloto', 11),
(408, 'Corinto', 11),
(409, 'El Tambo', 11),
(410, 'Florencia', 11),
(411, 'Guachené', 11),
(412, 'Guapi', 11),
(413, 'Inzá', 11),
(414, 'Jambaló', 11),
(415, 'La Sierra', 11),
(416, 'La Vega', 11),
(417, 'López', 11),
(418, 'Mercaderes', 11),
(419, 'Miranda', 11),
(420, 'Morales', 11),
(421, 'Padilla', 11),
(422, 'Patía', 11),
(423, 'Piamonte', 11),
(424, 'Piendamó', 11),
(425, 'Puerto Tejada', 11),
(426, 'Puracé', 11),
(427, 'Rosas', 11),
(428, 'Santa Rosa', 11),
(429, 'Silvia', 11),
(430, 'Sotara', 11),
(431, 'Suárez', 11),
(432, 'Sucre', 11),
(433, 'Timbío', 11),
(434, 'Timbiquí', 11),
(435, 'Toribio', 11),
(436, 'Totoró', 11),
(437, 'Villa Rica', 11),
(438, 'Santander de Quilichao', 11),
(439, 'San Sebastián', 11),
(440, 'Páez', 11),
(441, 'Valledupar', 12),
(442, 'Aguachica', 12),
(443, 'Agustín Codazzi', 12),
(444, 'Astrea', 12),
(445, 'Becerril', 12),
(446, 'Bosconia', 12),
(447, 'Chimichagua', 12),
(448, 'Chiriguaná', 12),
(449, 'Curumaní', 12),
(450, 'El Copey', 12),
(451, 'El Paso', 12),
(452, 'Gamarra', 12),
(453, 'González', 12),
(454, 'La Gloria', 12),
(455, 'Manaure', 12),
(456, 'Pailitas', 12),
(457, 'Pelaya', 12),
(458, 'Pueblo Bello', 12),
(459, 'La Paz', 12),
(460, 'San Alberto', 12),
(461, 'San Diego', 12),
(462, 'San Martín', 12),
(463, 'Tamalameque', 12),
(464, 'Río de Oro', 12),
(465, 'La Jagua de Ibirico', 12),
(466, 'Istmina', 13),
(467, 'Quibdó', 13),
(468, 'Acandí', 13),
(469, 'Alto Baudo', 13),
(470, 'Atrato', 13),
(471, 'Bagadó', 13),
(472, 'Bahía Solano', 13),
(473, 'Bajo Baudó', 13),
(474, 'Bojaya', 13),
(475, 'Cértegui', 13),
(476, 'Condoto', 13),
(477, 'Juradó', 13),
(478, 'Lloró', 13),
(479, 'Medio Atrato', 13),
(480, 'Medio Baudó', 13),
(481, 'Medio San Juan', 13),
(482, 'Nóvita', 13),
(483, 'Nuquí', 13),
(484, 'Río Iro', 13),
(485, 'Río Quito', 13),
(486, 'Riosucio', 13),
(487, 'Sipí', 13),
(488, 'Unguía', 13),
(489, 'El Litoral del San Juan', 13),
(490, 'El Cantón del San Pablo', 13),
(491, 'El Carmen de Atrato', 13),
(492, 'San José del Palmar', 13),
(493, 'Belén de Bajira', 13),
(494, 'Carmen del Darien', 13),
(495, 'Tadó', 13),
(496, 'Unión Panamericana', 13),
(497, 'San Bernardo del Viento', 14),
(498, 'Montería', 14),
(499, 'Ayapel', 14),
(500, 'Buenavista', 14),
(501, 'Canalete', 14),
(502, 'Cereté', 14),
(503, 'Chimá', 14),
(504, 'Chinú', 14),
(505, 'Cotorra', 14),
(506, 'Lorica', 14),
(507, 'Los Córdobas', 14),
(508, 'Momil', 14),
(509, 'Moñitos', 14),
(510, 'Planeta Rica', 14),
(511, 'Pueblo Nuevo', 14),
(512, 'Puerto Escondido', 14),
(513, 'Purísima', 14),
(514, 'Sahagún', 14),
(515, 'San Andrés Sotavento', 14),
(516, 'San Antero', 14),
(517, 'San Pelayo', 14),
(518, 'Tierralta', 14),
(519, 'Tuchín', 14),
(520, 'Valencia', 14),
(521, 'San José de Uré', 14),
(522, 'Ciénaga de Oro', 14),
(523, 'San Carlos', 14),
(524, 'Montelíbano', 14),
(525, 'La Apartada', 14),
(526, 'Puerto Libertador', 14),
(527, 'Anapoima', 15),
(528, 'Arbeláez', 15),
(529, 'Beltrán', 15),
(530, 'Bituima', 15),
(531, 'Bojacá', 15),
(532, 'Cabrera', 15),
(533, 'Cachipay', 15),
(534, 'Cajicá', 15),
(535, 'Caparrapí', 15),
(536, 'Caqueza', 15),
(537, 'Chaguaní', 15),
(538, 'Chipaque', 15),
(539, 'Choachí', 15),
(540, 'Chocontá', 15),
(541, 'Cogua', 15),
(542, 'Cota', 15),
(543, 'Cucunubá', 15),
(544, 'El Colegio', 15),
(545, 'El Rosal', 15),
(546, 'Fomeque', 15),
(547, 'Fosca', 15),
(548, 'Funza', 15),
(549, 'Fúquene', 15),
(550, 'Gachala', 15),
(551, 'Gachancipá', 15),
(552, 'Gachetá', 15),
(553, 'Girardot', 15),
(554, 'Granada', 15),
(555, 'Guachetá', 15),
(556, 'Guaduas', 15),
(557, 'Guasca', 15),
(558, 'Guataquí', 15),
(559, 'Guatavita', 15),
(560, 'Guayabetal', 15),
(561, 'Gutiérrez', 15),
(562, 'Jerusalén', 15),
(563, 'Junín', 15),
(564, 'La Calera', 15),
(565, 'La Mesa', 15),
(566, 'La Palma', 15),
(567, 'La Peña', 15),
(568, 'La Vega', 15),
(569, 'Lenguazaque', 15),
(570, 'Macheta', 15),
(571, 'Madrid', 15),
(572, 'Manta', 15),
(573, 'Medina', 15),
(574, 'Mosquera', 15),
(575, 'Nariño', 15),
(576, 'Nemocón', 15),
(577, 'Nilo', 15),
(578, 'Nimaima', 15),
(579, 'Nocaima', 15),
(580, 'Venecia', 15),
(581, 'Pacho', 15),
(582, 'Paime', 15),
(583, 'Pandi', 15),
(584, 'Paratebueno', 15),
(585, 'Pasca', 15),
(586, 'Puerto Salgar', 15),
(587, 'Pulí', 15),
(588, 'Quebradanegra', 15),
(589, 'Quetame', 15),
(590, 'Quipile', 15),
(591, 'Apulo', 15),
(592, 'Ricaurte', 15),
(593, 'San Bernardo', 15),
(594, 'San Cayetano', 15),
(595, 'San Francisco', 15),
(596, 'Sesquilé', 15),
(597, 'Sibaté', 15),
(598, 'Silvania', 15),
(599, 'Simijaca', 15),
(600, 'Soacha', 15),
(601, 'Subachoque', 15),
(602, 'Suesca', 15),
(603, 'Supatá', 15),
(604, 'Susa', 15),
(605, 'Sutatausa', 15),
(606, 'Tabio', 15),
(607, 'Tausa', 15),
(608, 'Tena', 15),
(609, 'Tenjo', 15),
(610, 'Tibacuy', 15),
(611, 'Tibirita', 15),
(612, 'Tocaima', 15),
(613, 'Tocancipá', 15),
(614, 'Topaipí', 15),
(615, 'Ubalá', 15),
(616, 'Ubaque', 15),
(617, 'Une', 15),
(618, 'Útica', 15),
(619, 'Vianí', 15),
(620, 'Villagómez', 15),
(621, 'Villapinzón', 15),
(622, 'Villeta', 15),
(623, 'Viotá', 15),
(624, 'Zipacón', 15),
(625, 'San Juan de Río Seco', 15),
(626, 'Villa de San Diego de Ubate', 15),
(627, 'Guayabal de Siquima', 15),
(628, 'San Antonio del Tequendama', 15),
(629, 'Agua de Dios', 15),
(630, 'Carmen de Carupa', 15),
(631, 'Vergara', 15),
(632, 'Albán', 15),
(633, 'Anolaima', 15),
(634, 'Chía', 15),
(635, 'El Peñón', 15),
(636, 'Sopó', 15),
(637, 'Gama', 15),
(638, 'Sasaima', 15),
(639, 'Yacopí', 15),
(640, 'Fusagasugá', 15),
(641, 'Zipaquirá', 15),
(642, 'Facatativá', 15),
(644, 'Inírida', 16),
(645, 'Barranco Minas', 16),
(646, 'Mapiripana', 16),
(647, 'San Felipe', 16),
(648, 'Puerto Colombia', 16),
(649, 'La Guadalupe', 16),
(650, 'Cacahual', 16),
(651, 'Pana Pana', 16),
(652, 'Morichal', 16),
(653, 'Calamar', 17),
(654, 'San José del Guaviare', 17),
(655, 'Miraflores', 17),
(656, 'El Retorno', 17),
(657, 'Neiva', 18),
(658, 'Acevedo', 18),
(659, 'Agrado', 18),
(660, 'Aipe', 18),
(661, 'Algeciras', 18),
(662, 'Altamira', 18),
(663, 'Baraya', 18),
(664, 'Campoalegre', 18),
(665, 'Colombia', 18),
(666, 'Elías', 18),
(667, 'Garzón', 18),
(668, 'Gigante', 18),
(669, 'Guadalupe', 18),
(670, 'Hobo', 18),
(671, 'Iquira', 18),
(672, 'Isnos', 18),
(673, 'La Argentina', 18),
(674, 'La Plata', 18),
(675, 'Nátaga', 18),
(676, 'Oporapa', 18),
(677, 'Paicol', 18),
(678, 'Palermo', 18),
(679, 'Palestina', 18),
(680, 'Pital', 18),
(681, 'Pitalito', 18),
(682, 'Rivera', 18),
(683, 'Saladoblanco', 18),
(684, 'Santa María', 18),
(685, 'Suaza', 18),
(686, 'Tarqui', 18),
(687, 'Tesalia', 18),
(688, 'Tello', 18),
(689, 'Teruel', 18),
(690, 'Timaná', 18),
(691, 'Villavieja', 18),
(692, 'Yaguará', 18),
(693, 'San Agustín', 18),
(694, 'Riohacha', 19),
(695, 'Albania', 19),
(696, 'Barrancas', 19),
(697, 'Dibula', 19),
(698, 'Distracción', 19),
(699, 'El Molino', 19),
(700, 'Fonseca', 19),
(701, 'Hatonuevo', 19),
(702, 'Maicao', 19),
(703, 'Manaure', 19),
(704, 'Uribia', 19),
(705, 'Urumita', 19),
(706, 'Villanueva', 19),
(707, 'La Jagua del Pilar', 19),
(708, 'San Juan del Cesar', 19),
(709, 'Santa Marta', 20),
(710, 'Algarrobo', 20),
(711, 'Aracataca', 20),
(712, 'Ariguaní', 20),
(713, 'Cerro San Antonio', 20),
(714, 'Chivolo', 20),
(715, 'Concordia', 20),
(716, 'El Banco', 20),
(717, 'El Piñon', 20),
(718, 'El Retén', 20),
(719, 'Fundación', 20),
(720, 'Guamal', 20),
(721, 'Nueva Granada', 20),
(722, 'Pedraza', 20),
(723, 'Pivijay', 20),
(724, 'Plato', 20),
(725, 'Remolino', 20),
(726, 'Salamina', 20),
(727, 'San Zenón', 20),
(728, 'Santa Ana', 20),
(729, 'Sitionuevo', 20),
(730, 'Tenerife', 20),
(731, 'Zapayán', 20),
(732, 'Zona Bananera', 20),
(733, 'San Sebastián de Buenavista', 20),
(734, 'Sabanas de San Angel', 20),
(735, 'Pijiño del Carmen', 20),
(736, 'Santa Bárbara de Pinto', 20),
(737, 'Pueblo Viejo', 20),
(738, 'Ciénaga', 20),
(739, 'Uribe', 21),
(740, 'Villavicencio', 21),
(741, 'Acacias', 21),
(742, 'Cabuyaro', 21),
(743, 'Cubarral', 21),
(744, 'Cumaral', 21),
(745, 'El Calvario', 21),
(746, 'El Castillo', 21),
(747, 'El Dorado', 21),
(748, 'Granada', 21),
(749, 'Guamal', 21),
(750, 'Mapiripán', 21),
(751, 'Mesetas', 21),
(752, 'La Macarena', 21),
(753, 'Lejanías', 21),
(754, 'Puerto Concordia', 21),
(755, 'Puerto Gaitán', 21),
(756, 'Puerto López', 21),
(757, 'Puerto Lleras', 21),
(758, 'Puerto Rico', 21),
(759, 'Restrepo', 21),
(760, 'San Juanito', 21),
(761, 'San Martín', 21),
(762, 'Vista Hermosa', 21),
(763, 'Barranca de Upía', 21),
(764, 'Fuente de Oro', 21),
(765, 'San Carlos de Guaroa', 21),
(766, 'San Juan de Arama', 21),
(767, 'Castilla la Nueva', 21),
(768, 'Santacruz', 22),
(769, 'Pasto', 22),
(770, 'Albán', 22),
(771, 'Aldana', 22),
(772, 'Ancuyá', 22),
(773, 'Barbacoas', 22),
(774, 'Colón', 22),
(775, 'Consaca', 22),
(776, 'Contadero', 22),
(777, 'Córdoba', 22),
(778, 'Cuaspud', 22),
(779, 'Cumbal', 22),
(780, 'Cumbitara', 22),
(781, 'El Charco', 22),
(782, 'El Peñol', 22),
(783, 'El Rosario', 22),
(784, 'El Tambo', 22),
(785, 'Funes', 22),
(786, 'Guachucal', 22),
(787, 'Guaitarilla', 22),
(788, 'Gualmatán', 22),
(789, 'Iles', 22),
(790, 'Imués', 22),
(791, 'Ipiales', 22),
(792, 'La Cruz', 22),
(793, 'La Florida', 22),
(794, 'La Llanada', 22),
(795, 'La Tola', 22),
(796, 'La Unión', 22),
(797, 'Leiva', 22),
(798, 'Linares', 22),
(799, 'Los Andes', 22),
(800, 'Magüí', 22),
(801, 'Mallama', 22),
(802, 'Mosquera', 22),
(803, 'Nariño', 22),
(804, 'Olaya Herrera', 22),
(805, 'Ospina', 22),
(806, 'Francisco Pizarro', 22),
(807, 'Policarpa', 22),
(808, 'Potosí', 22),
(809, 'Providencia', 22),
(810, 'Puerres', 22),
(811, 'Pupiales', 22),
(812, 'Ricaurte', 22),
(813, 'Roberto Payán', 22),
(814, 'Samaniego', 22),
(815, 'Sandoná', 22),
(816, 'San Bernardo', 22),
(817, 'San Lorenzo', 22),
(818, 'San Pablo', 22),
(819, 'Santa Bárbara', 22),
(820, 'Sapuyes', 22),
(821, 'Taminango', 22),
(822, 'Tangua', 22),
(823, 'Túquerres', 22),
(824, 'Yacuanquer', 22),
(825, 'San Pedro de Cartago', 22),
(826, 'El Tablón de Gómez', 22),
(827, 'Buesaco', 22),
(828, 'San Andrés de Tumaco', 22),
(829, 'Belén', 22),
(830, 'Chachagüí', 22),
(831, 'Arboleda', 22),
(832, 'Silos', 23),
(833, 'Cácota', 23),
(834, 'Toledo', 23),
(835, 'Mutiscua', 23),
(836, 'El Zulia', 23),
(837, 'Salazar', 23),
(838, 'Cucutilla', 23),
(839, 'Puerto Santander', 23),
(840, 'Gramalote', 23),
(841, 'El Tarra', 23),
(842, 'Teorama', 23),
(843, 'Arboledas', 23),
(844, 'Lourdes', 23),
(845, 'Bochalema', 23),
(846, 'Convención', 23),
(847, 'Hacarí', 23),
(848, 'Herrán', 23),
(849, 'Tibú', 23),
(850, 'San Cayetano', 23),
(851, 'San Calixto', 23),
(852, 'La Playa', 23),
(853, 'Chinácota', 23),
(854, 'Ragonvalia', 23),
(855, 'La Esperanza', 23),
(856, 'Villa del Rosario', 23),
(857, 'Chitagá', 23),
(858, 'Sardinata', 23),
(859, 'Abrego', 23),
(860, 'Los Patios', 23),
(861, 'Ocaña', 23),
(862, 'Bucarasica', 23),
(863, 'Santiago', 23),
(864, 'Labateca', 23),
(865, 'Cachirá', 23),
(866, 'Villa Caro', 23),
(867, 'Durania', 23),
(868, 'Pamplona', 23),
(869, 'Pamplonita', 23),
(870, 'Cúcuta', 23),
(871, 'El Carmen', 23),
(872, 'Mocoa', 24),
(873, 'Colón', 24),
(874, 'Orito', 24),
(875, 'Puerto Caicedo', 24),
(876, 'Puerto Guzmán', 24),
(877, 'Leguízamo', 24),
(878, 'Sibundoy', 24),
(879, 'San Francisco', 24),
(880, 'San Miguel', 24),
(881, 'Santiago', 24),
(882, 'Valle de Guamez', 24),
(883, 'Puerto Asís', 24),
(884, 'Villagarzón', 24),
(885, 'Armenia', 25),
(886, 'Buenavista', 25),
(887, 'Circasia', 25),
(888, 'Córdoba', 25),
(889, 'Filandia', 25),
(890, 'La Tebaida', 25),
(891, 'Montenegro', 25),
(892, 'Pijao', 25),
(893, 'Quimbaya', 25),
(894, 'Salento', 25),
(895, 'Calarcá', 25),
(896, 'Génova', 25),
(897, 'Pereira', 26),
(898, 'Apía', 26),
(899, 'Balboa', 26),
(900, 'Dosquebradas', 26),
(901, 'Guática', 26),
(902, 'La Celia', 26),
(903, 'La Virginia', 26),
(904, 'Marsella', 26),
(905, 'Mistrató', 26),
(906, 'Pueblo Rico', 26),
(907, 'Quinchía', 26),
(908, 'Santuario', 26),
(909, 'Santa Rosa de Cabal', 26),
(910, 'Belén de Umbría', 26),
(911, 'Providencia', 27),
(912, 'San Andrés', 27),
(913, 'Puerto Wilches', 28),
(914, 'Puerto Parra', 28),
(915, 'Bucaramanga', 28),
(916, 'Aguada', 28),
(917, 'Albania', 28),
(918, 'Aratoca', 28),
(919, 'Barbosa', 28),
(920, 'Barichara', 28),
(921, 'Barrancabermeja', 28),
(922, 'Betulia', 28),
(923, 'Bolívar', 28),
(924, 'Cabrera', 28),
(925, 'California', 28),
(926, 'Carcasí', 28),
(927, 'Cepitá', 28),
(928, 'Cerrito', 28),
(929, 'Charalá', 28),
(930, 'Charta', 28),
(931, 'Chipatá', 28),
(932, 'Cimitarra', 28),
(933, 'Concepción', 28),
(934, 'Confines', 28),
(935, 'Contratación', 28),
(936, 'Coromoro', 28),
(937, 'Curití', 28),
(938, 'El Guacamayo', 28),
(939, 'El Playón', 28),
(940, 'Encino', 28),
(941, 'Enciso', 28),
(942, 'Florián', 28),
(943, 'Floridablanca', 28),
(944, 'Galán', 28),
(945, 'Gambita', 28),
(946, 'Girón', 28),
(947, 'Guaca', 28),
(948, 'Guadalupe', 28),
(949, 'Guapotá', 28),
(950, 'Guavatá', 28),
(951, 'Güepsa', 28),
(952, 'Jesús María', 28),
(953, 'Jordán', 28),
(954, 'La Belleza', 28),
(955, 'Landázuri', 28),
(956, 'La Paz', 28),
(957, 'Lebríja', 28),
(958, 'Los Santos', 28),
(959, 'Macaravita', 28),
(960, 'Málaga', 28),
(961, 'Matanza', 28),
(962, 'Mogotes', 28),
(963, 'Molagavita', 28),
(964, 'Ocamonte', 28),
(965, 'Oiba', 28),
(966, 'Onzaga', 28),
(967, 'Palmar', 28),
(968, 'Páramo', 28),
(969, 'Piedecuesta', 28),
(970, 'Pinchote', 28),
(971, 'Puente Nacional', 28),
(972, 'Rionegro', 28),
(973, 'San Andrés', 28),
(974, 'San Gil', 28),
(975, 'San Joaquín', 28),
(976, 'San Miguel', 28),
(977, 'Santa Bárbara', 28),
(978, 'Simacota', 28),
(979, 'Socorro', 28),
(980, 'Suaita', 28),
(981, 'Sucre', 28),
(982, 'Suratá', 28),
(983, 'Tona', 28),
(984, 'Vélez', 28),
(985, 'Vetas', 28),
(986, 'Villanueva', 28),
(987, 'Zapatoca', 28),
(988, 'Palmas del Socorro', 28),
(989, 'San Vicente de Chucurí', 28),
(990, 'San José de Miranda', 28),
(991, 'Santa Helena del Opón', 28),
(992, 'Sabana de Torres', 28),
(993, 'El Carmen de Chucurí', 28),
(994, 'Valle de San José', 28),
(995, 'San Benito', 28),
(996, 'Hato', 28),
(997, 'Chimá', 28),
(998, 'Capitanejo', 28),
(999, 'El Peñón', 28),
(1000, 'Sincelejo', 29),
(1001, 'Buenavista', 29),
(1002, 'Caimito', 29),
(1003, 'Coloso', 29),
(1004, 'Coveñas', 29),
(1005, 'Chalán', 29),
(1006, 'El Roble', 29),
(1007, 'Galeras', 29),
(1008, 'Guaranda', 29),
(1009, 'La Unión', 29),
(1010, 'Los Palmitos', 29),
(1011, 'Majagual', 29),
(1012, 'Morroa', 29),
(1013, 'Ovejas', 29),
(1014, 'Palmito', 29),
(1015, 'San Benito Abad', 29),
(1016, 'San Marcos', 29),
(1017, 'San Onofre', 29),
(1018, 'San Pedro', 29),
(1019, 'Sucre', 29),
(1020, 'Tolú Viejo', 29),
(1021, 'San Luis de Sincé', 29),
(1022, 'San Juan de Betulia', 29),
(1023, 'Santiago de Tolú', 29),
(1024, 'Sampués', 29),
(1025, 'Corozal', 29),
(1026, 'Alpujarra', 30),
(1027, 'Alvarado', 30),
(1028, 'Ambalema', 30),
(1029, 'Armero', 30),
(1030, 'Ataco', 30),
(1031, 'Cajamarca', 30),
(1032, 'Chaparral', 30),
(1033, 'Coello', 30),
(1034, 'Coyaima', 30),
(1035, 'Cunday', 30),
(1036, 'Dolores', 30),
(1037, 'Espinal', 30),
(1038, 'Falan', 30),
(1039, 'Flandes', 30),
(1040, 'Fresno', 30),
(1041, 'Guamo', 30),
(1042, 'Herveo', 30),
(1043, 'Honda', 30),
(1044, 'Icononzo', 30),
(1045, 'Mariquita', 30),
(1046, 'Melgar', 30),
(1047, 'Murillo', 30),
(1048, 'Natagaima', 30),
(1049, 'Ortega', 30),
(1050, 'Palocabildo', 30),
(1051, 'Piedras', 30),
(1052, 'Planadas', 30),
(1053, 'Prado', 30),
(1054, 'Purificación', 30),
(1055, 'Rio Blanco', 30),
(1056, 'Roncesvalles', 30),
(1057, 'Rovira', 30),
(1058, 'Saldaña', 30),
(1059, 'Santa Isabel', 30),
(1060, 'Venadillo', 30),
(1061, 'Villahermosa', 30),
(1062, 'Villarrica', 30),
(1063, 'Valle de San Juan', 30),
(1064, 'Carmen de Apicala', 30),
(1065, 'San Luis', 30),
(1066, 'San Antonio', 30),
(1067, 'Casabianca', 30),
(1068, 'Anzoátegui', 30),
(1069, 'Ibagué', 30),
(1070, 'Líbano', 30),
(1071, 'Lérida', 30),
(1072, 'Suárez', 30),
(1073, 'El Dovio', 31),
(1074, 'Roldanillo', 31),
(1075, 'Argelia', 31),
(1076, 'Sevilla', 31),
(1077, 'Zarzal', 31),
(1078, 'El Cerrito', 31),
(1079, 'Cartago', 31),
(1080, 'Caicedonia', 31),
(1081, 'El Cairo', 31),
(1082, 'La Unión', 31),
(1083, 'Restrepo', 31),
(1084, 'Dagua', 31),
(1085, 'Guacarí', 31),
(1086, 'Ansermanuevo', 31),
(1087, 'Bugalagrande', 31),
(1088, 'La Victoria', 31),
(1089, 'Ginebra', 31),
(1090, 'Yumbo', 31),
(1091, 'Obando', 31),
(1092, 'Bolívar', 31),
(1093, 'Cali', 31),
(1094, 'San Pedro', 31),
(1095, 'Guadalajara de Buga', 31),
(1096, 'Calima', 31),
(1097, 'Andalucía', 31),
(1098, 'Pradera', 31),
(1099, 'Yotoco', 31),
(1100, 'Palmira', 31),
(1101, 'Riofrío', 31),
(1102, 'Alcalá', 31),
(1103, 'Versalles', 31),
(1104, 'El Águila', 31),
(1105, 'Toro', 31),
(1106, 'Candelaria', 31),
(1107, 'La Cumbre', 31),
(1108, 'Ulloa', 31),
(1109, 'Trujillo', 31),
(1110, 'Vijes', 31),
(1111, 'Tuluá', 31),
(1112, 'Florida', 31),
(1113, 'Jamundí', 31),
(1114, 'Buenaventura', 31),
(1115, 'Mitú', 32),
(1116, 'Carurú', 32),
(1117, 'Taraira', 32),
(1118, 'Papunahua', 32),
(1119, 'Yavaraté', 32),
(1120, 'Pacoa', 32),
(1121, 'Puerto Carreño', 33),
(1122, 'La Primavera', 33),
(1123, 'Santa Rosalía', 33),
(1124, 'Cumaribo', 33);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `perfil_asociacion`
--

CREATE TABLE `perfil_asociacion` (
  `id_association_profile` bigint(20) NOT NULL,
  `fecha_creacion` datetime(6) DEFAULT NULL,
  `fecha_modificacion` datetime(6) DEFAULT NULL,
  `putuacion_promedio` decimal(38,2) DEFAULT NULL,
  `descripcion_asociacion` varchar(255) DEFAULT NULL,
  `logo_url` varchar(255) NOT NULL,
  `mision` varchar(255) DEFAULT NULL,
  `total_calificaciones` int(11) DEFAULT NULL,
  `fecha_verificacion` datetime(6) DEFAULT NULL,
  `estado_verificacion` varchar(255) DEFAULT NULL,
  `vision` varchar(255) DEFAULT NULL,
  `asociacion_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `perfil_asociacion`
--

INSERT INTO `perfil_asociacion` (`id_association_profile`, `fecha_creacion`, `fecha_modificacion`, `putuacion_promedio`, `descripcion_asociacion`, `logo_url`, `mision`, `total_calificaciones`, `fecha_verificacion`, `estado_verificacion`, `vision`, `asociacion_id`) VALUES
(1, NULL, NULL, 5.00, 'Asociación de empresas tecnológicas dedicadas a la innovación y desarrollo', 'http://example.com/logo1.png', 'Innovar constantemente en soluciones tecnológicas para facilitar la vida cotidiana', 150, '2025-12-10 14:30:00.000000', 'pendiente', 'Ser líderes en tecnología de consumo en América Latina', 1),
(2, NULL, NULL, 4.70, 'Asociación de productos electrónicos ofreciendo calidad y servicio garantizado', 'http://example.com/logo2.png', 'Ofrecer productos electrónicos de la más alta calidad y garantizar la satisfacción del cliente', 200, '2025-12-08 11:45:00.000000', 'pendiente', 'Ser el principal proveedor de tecnología avanzada en el país', 2),
(3, NULL, NULL, 4.20, 'Red de empresas alimenticias enfocadas en productos saludables y naturales', 'http://example.com/logo3.png', 'Promover una alimentación saludable a través de productos naturales y orgánicos', 180, '2025-12-15 09:20:00.000000', 'verificada', 'Expandir nuestra red de productos saludables a nivel nacional e internacional', 3),
(4, NULL, NULL, 3.80, 'Comunidad empresarial dedicada a construcción y materiales de calidad', 'http://example.com/logo4.png', 'Proveer materiales de construcción de alta calidad para proyectos de infraestructura', 120, '2025-11-30 16:50:00.000000', 'verificada', 'Consolidarse como el principal referente en materiales de construcción en el país', 4),
(5, NULL, NULL, 4.90, 'Red de empresas financieras proporcionando servicios de asesoría personalizada', 'http://example.com/logo5.png', 'Brindar soluciones financieras a medida para el crecimiento de nuestros clientes', 250, '2025-12-12 10:10:00.000000', 'verificada', 'Ser una referencia en asesoramiento financiero y servicios bancarios de excelencia', 5),
(6, NULL, NULL, 4.60, 'Asociación de empresas tecnológicas con compromiso en innovación continua', 'http://example.com/logo6.png', 'Desarrollar productos innovadores que mejoren la experiencia tecnológica diaria', 130, '2025-12-05 18:30:00.000000', 'verificada', 'Convertirnos en el referente mundial de gadgets tecnológicos de última generación', 6);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id_rol` bigint(20) NOT NULL,
  `nombre` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id_rol`, `nombre`) VALUES
(1, 'comprador'),
(2, 'vendedor'),
(3, 'administrador');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipos_documento`
--

CREATE TABLE `tipos_documento` (
  `id_tipo` bigint(20) NOT NULL,
  `abreviatura` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipos_documento`
--

INSERT INTO `tipos_documento` (`id_tipo`, `abreviatura`) VALUES
(1, 'CC'),
(2, 'CE'),
(3, 'PAS'),
(4, 'PEP');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_documentos_asociacion`
--

CREATE TABLE `tipo_documentos_asociacion` (
  `id_tipo` bigint(20) NOT NULL,
  `nombre_tipo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipo_documentos_asociacion`
--

INSERT INTO `tipo_documentos_asociacion` (`id_tipo`, `nombre_tipo`) VALUES
(1, 'camara-comercio'),
(2, 'cedula'),
(3, 'certificado-bancario'),
(4, 'rut');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` bigint(20) NOT NULL,
  `fecha_creacion` datetime(6) DEFAULT NULL,
  `fecha_modificacion` datetime(6) DEFAULT NULL,
  `numero_documento` bigint(20) NOT NULL,
  `apellido` varchar(255) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `numero_telefono` varchar(255) NOT NULL,
  `contrasena_hash` varchar(255) NOT NULL,
  `password_reset_token` varchar(255) DEFAULT NULL,
  `password_reset_token_expiration` datetime(6) DEFAULT NULL,
  `correo_usuario` varchar(255) NOT NULL,
  `estado_usuario` varchar(255) NOT NULL,
  `tipo_usuario` varchar(255) NOT NULL,
  `id_tipo_documento` bigint(20) NOT NULL,
  `id_rol` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `fecha_creacion`, `fecha_modificacion`, `numero_documento`, `apellido`, `nombre`, `numero_telefono`, `contrasena_hash`, `password_reset_token`, `password_reset_token_expiration`, `correo_usuario`, `estado_usuario`, `tipo_usuario`, `id_tipo_documento`, `id_rol`) VALUES
(1, '2024-02-10 14:30:00.000000', '2025-12-15 19:35:34.000000', 1002456789, 'Smith', 'Mariana', '3201234567', '$2a$10$blzBNN5jzB0KV9jrTxPJc.m3i0cdMzQ7fNqZFUlaXdTCaBy29iR.6', NULL, NULL, 'mariana.smith@mail.com', 'activo', 'natural', 1, 3),
(2, '2024-03-15 11:45:00.000000', '2025-12-10 10:20:00.000000', 1012547896, 'Lopez', 'Maria', '3009876543', 'hashedpassword2', NULL, NULL, 'maria.lopez@mail.com', 'activo', 'natural', 1, 1),
(3, '2024-04-20 09:20:00.000000', '2025-12-08 14:15:00.000000', 1012547890, 'Perez', 'Jose', '3112345678', 'hashedpassword3', NULL, NULL, 'jose.perez@mail.com', 'activo', 'natural', 1, 1),
(4, '2024-05-05 16:50:00.000000', '2025-12-12 09:45:00.000000', 1019876543, 'Rodriguez', 'Ana', '3148765432', 'hashedpassword4', NULL, NULL, 'ana.rodriguez@mail.com', 'activo', 'natural', 1, 2),
(5, '2024-06-12 10:10:00.000000', '2025-12-05 16:30:00.000000', 1023456789, 'Martinez', 'Luis', '3196543210', 'hashedpassword5', NULL, NULL, 'luis.martinez@mail.com', 'activo', 'natural', 1, 1),
(6, '2024-07-22 18:30:00.000000', '2025-11-28 11:50:00.000000', 1034567890, 'Diaz', 'Elena', '3154321098', 'hashedpassword6', NULL, NULL, 'elena.diaz@mail.com', 'activo', 'natural', 1, 2),
(7, '2024-08-18 12:25:00.000000', '2025-12-01 13:20:00.000000', 1045678901, 'Hernandez', 'Ricardo', '3205678901', 'hashedpassword7', NULL, NULL, 'ricardo.hernandez@mail.com', 'activo', 'natural', 1, 1),
(8, '2024-09-25 08:15:00.000000', '2025-11-30 15:45:00.000000', 1056789012, 'Cruz', 'Patricia', '3108765432', 'hashedpassword8', NULL, NULL, 'patricia.cruz@mail.com', 'activo', 'natural', 1, 2),
(9, '2024-10-05 14:40:00.000000', '2025-12-11 10:15:00.000000', 1067890123, 'Sanchez', 'Eduardo', '3112345678', 'hashedpassword9', NULL, NULL, 'eduardo.sanchez@mail.com', 'activo', 'natural', 1, 1),
(10, '2024-11-11 09:10:00.000000', '2025-12-07 17:30:00.000000', 1078901234, 'Jimenez', 'Juliana', '3123456789', 'hashedpassword10', NULL, NULL, 'juliana.jimenez@mail.com', 'activo', 'natural', 1, 2),
(11, '2024-01-18 16:00:00.000000', '2025-12-03 08:45:00.000000', 8002345678, 'Castro', 'Juan', '3012345678', 'hashedpassword11', NULL, NULL, 'juan.castro@mail.com', 'activo', 'juridica', 1, 1),
(12, '2024-02-28 11:30:00.000000', '2025-11-25 14:20:00.000000', 8001234567, 'Perez', 'Sofia', '3109876543', 'hashedpassword12', NULL, NULL, 'sofia.perez@mail.com', 'activo', 'juridica', 1, 2),
(13, '2024-03-10 13:00:00.000000', '2025-12-09 11:35:00.000000', 9001234567, 'Vargas', 'Carlos', '3208765432', 'hashedpassword13', NULL, NULL, 'carlos.vargas@mail.com', 'activo', 'juridica', 1, 1),
(14, '2024-04-17 17:20:00.000000', '2025-12-02 09:15:00.000000', 9002345678, 'Gonzalez', 'Maria', '3001234567', 'hashedpassword14', NULL, NULL, 'maria.gonzalez@mail.com', 'activo', 'juridica', 1, 2),
(15, '2024-05-21 09:30:00.000000', '2025-11-29 16:50:00.000000', 8003456789, 'Martinez', 'Felipe', '3149876543', 'hashedpassword15', NULL, NULL, 'felipe.martinez@mail.com', 'activo', 'juridica', 1, 1),
(16, '2024-06-05 15:45:00.000000', '2025-12-13 10:25:00.000000', 9003456789, 'Ramirez', 'Lucia', '3101234567', 'hashedpassword16', NULL, NULL, 'lucia.ramirez@mail.com', 'activo', 'juridica', 1, 2),
(17, '2024-07-12 12:00:00.000000', '2025-11-26 13:40:00.000000', 8004567890, 'Lopez', 'Oscar', '3198765432', 'hashedpassword17', NULL, NULL, 'oscar.lopez@mail.com', 'activo', 'juridica', 1, 1),
(18, '2024-08-30 14:10:00.000000', '2025-12-04 15:55:00.000000', 9004567890, 'Paredes', 'Antonio', '3008765432', 'hashedpassword18', NULL, NULL, 'antonio.paredes@mail.com', 'activo', 'juridica', 1, 2),
(19, '2024-09-15 10:50:00.000000', '2025-12-06 12:30:00.000000', 8005678901, 'Martinez', 'Andrea', '3103456789', 'hashedpassword19', NULL, NULL, 'andrea.martinez@mail.com', 'activo', 'juridica', 1, 1),
(20, '2025-11-15 08:30:00.000000', '2025-12-14 11:20:00.000000', 1089012345, 'Gutierrez', 'David', '3145678912', 'hashedpassword20', NULL, NULL, 'david.gutierrez@mail.com', 'activo', 'natural', 1, 1),
(21, '2025-11-18 09:15:00.000000', '2025-12-16 14:35:00.000000', 1090123456, 'Fernandez', 'Isabel', '3156789023', 'hashedpassword21', NULL, NULL, 'isabel.fernandez@mail.com', 'activo', 'natural', 1, 2),
(22, '2025-11-20 10:45:00.000000', '2025-12-18 10:10:00.000000', 1091234567, 'Torres', 'Miguel', '3167890134', 'hashedpassword22', NULL, NULL, 'miguel.torres@mail.com', 'activo', 'natural', 1, 1),
(23, '2025-11-22 13:20:00.000000', '2025-12-19 16:45:00.000000', 1092345678, 'Soto', 'Gabriela', '3178901245', 'hashedpassword23', NULL, NULL, 'gabriela.soto@mail.com', 'activo', 'natural', 1, 2),
(24, '2025-11-25 15:50:00.000000', '2025-12-17 09:30:00.000000', 9005567890, 'Reyes', 'Fernando', '3189012356', 'hashedpassword24', NULL, NULL, 'fernando.reyes@mail.com', 'activo', 'juridica', 1, 1),
(25, '2025-12-01 08:00:00.000000', '2025-12-15 13:45:00.000000', 9006678901, 'Morales', 'Catalina', '3190123467', 'hashedpassword25', NULL, NULL, 'catalina.morales@mail.com', 'activo', 'juridica', 1, 2),
(26, '2025-12-03 11:30:00.000000', '2025-12-20 10:15:00.000000', 1093456789, 'Herrera', 'Daniel', '3201234578', 'hashedpassword26', NULL, NULL, 'daniel.herrera@mail.com', 'activo', 'natural', 1, 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `departamentos`
--
ALTER TABLE `departamentos`
  ADD PRIMARY KEY (`id_departamento`);

--
-- Indices de la tabla `direcciones`
--
ALTER TABLE `direcciones`
  ADD PRIMARY KEY (`direccion_id`),
  ADD KEY `FKsbi0ad8k4nb54grclnkncme9d` (`municipio_id`),
  ADD KEY `FK54oy4k8b4ltgwmoq6kuocwhc7` (`usuario_id`);

--
-- Indices de la tabla `documentos_asociacion`
--
ALTER TABLE `documentos_asociacion`
  ADD PRIMARY KEY (`id_documento`),
  ADD KEY `FK6t34r779notdooqn2gann8tw8` (`asociacion_id`),
  ADD KEY `FKivc9xw0gjnkjxpppl5h7hwofh` (`tipo_documento_id`);

--
-- Indices de la tabla `empresas`
--
ALTER TABLE `empresas`
  ADD PRIMARY KEY (`id_empresa`),
  ADD UNIQUE KEY `UK4gse8ssq7gcpmhuc7i410r35y` (`correo_empresa`),
  ADD KEY `FKbmw6w9by6oeh6vnl7is8qkaei` (`municipio_id`),
  ADD KEY `FK18r3jxa6l8a3wi8dngya6kx9t` (`usuario_id`);

--
-- Indices de la tabla `municipios`
--
ALTER TABLE `municipios`
  ADD PRIMARY KEY (`id_municipios`),
  ADD KEY `FKc2c839fcdfxwfd110ydm64fid` (`departamento_id`);

--
-- Indices de la tabla `perfil_asociacion`
--
ALTER TABLE `perfil_asociacion`
  ADD PRIMARY KEY (`id_association_profile`),
  ADD KEY `FK877r2mans51dfkjkuwppeg9dv` (`asociacion_id`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id_rol`);

--
-- Indices de la tabla `tipos_documento`
--
ALTER TABLE `tipos_documento`
  ADD PRIMARY KEY (`id_tipo`);

--
-- Indices de la tabla `tipo_documentos_asociacion`
--
ALTER TABLE `tipo_documentos_asociacion`
  ADD PRIMARY KEY (`id_tipo`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `uk_email` (`correo_usuario`),
  ADD KEY `idx_email` (`correo_usuario`),
  ADD KEY `FKmwta249ln4bebxek80iqjmouh` (`id_tipo_documento`),
  ADD KEY `FK3kl77pehgupicftwfreqnjkll` (`id_rol`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `direcciones`
--
ALTER TABLE `direcciones`
  MODIFY `direccion_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT de la tabla `documentos_asociacion`
--
ALTER TABLE `documentos_asociacion`
  MODIFY `id_documento` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `perfil_asociacion`
--
ALTER TABLE `perfil_asociacion`
  MODIFY `id_association_profile` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id_rol` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `tipos_documento`
--
ALTER TABLE `tipos_documento`
  MODIFY `id_tipo` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `tipo_documentos_asociacion`
--
ALTER TABLE `tipo_documentos_asociacion`
  MODIFY `id_tipo` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `direcciones`
--
ALTER TABLE `direcciones`
  ADD CONSTRAINT `FK54oy4k8b4ltgwmoq6kuocwhc7` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `FKsbi0ad8k4nb54grclnkncme9d` FOREIGN KEY (`municipio_id`) REFERENCES `municipios` (`id_municipios`);

--
-- Filtros para la tabla `documentos_asociacion`
--
ALTER TABLE `documentos_asociacion`
  ADD CONSTRAINT `FK6t34r779notdooqn2gann8tw8` FOREIGN KEY (`asociacion_id`) REFERENCES `perfil_asociacion` (`id_association_profile`),
  ADD CONSTRAINT `FKivc9xw0gjnkjxpppl5h7hwofh` FOREIGN KEY (`tipo_documento_id`) REFERENCES `tipo_documentos_asociacion` (`id_tipo`);

--
-- Filtros para la tabla `empresas`
--
ALTER TABLE `empresas`
  ADD CONSTRAINT `FK18r3jxa6l8a3wi8dngya6kx9t` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `FKbmw6w9by6oeh6vnl7is8qkaei` FOREIGN KEY (`municipio_id`) REFERENCES `municipios` (`id_municipios`);

--
-- Filtros para la tabla `municipios`
--
ALTER TABLE `municipios`
  ADD CONSTRAINT `FKc2c839fcdfxwfd110ydm64fid` FOREIGN KEY (`departamento_id`) REFERENCES `departamentos` (`id_departamento`);

--
-- Filtros para la tabla `perfil_asociacion`
--
ALTER TABLE `perfil_asociacion`
  ADD CONSTRAINT `FK877r2mans51dfkjkuwppeg9dv` FOREIGN KEY (`asociacion_id`) REFERENCES `empresas` (`id_empresa`);

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `FK3kl77pehgupicftwfreqnjkll` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`),
  ADD CONSTRAINT `FKmwta249ln4bebxek80iqjmouh` FOREIGN KEY (`id_tipo_documento`) REFERENCES `tipos_documento` (`id_tipo`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
