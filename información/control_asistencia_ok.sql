-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 05-01-2024 a las 21:24:04
-- Versión del servidor: 10.4.17-MariaDB
-- Versión de PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `control_asistencia`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asistencia`
--

CREATE TABLE `asistencia` (
  `idasistencia` int(11) NOT NULL,
  `codigo_persona` varchar(20) COLLATE utf8_bin NOT NULL,
  `fecha_hora` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `tipo` varchar(45) COLLATE utf8_bin NOT NULL,
  `fecha` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `departamento`
--

CREATE TABLE `departamento` (
  `iddepartamento` int(11) NOT NULL,
  `nombre` varchar(45) COLLATE utf8_bin NOT NULL,
  `descripcion` varchar(45) COLLATE utf8_bin NOT NULL,
  `fechacreada` datetime NOT NULL,
  `idusuario` varchar(45) COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Volcado de datos para la tabla `departamento`
--

INSERT INTO `departamento` (`iddepartamento`, `nombre`, `descripcion`, `fechacreada`, `idusuario`) VALUES
(1, 'Docente', 'Docente', '2020-01-18 00:00:00', '1'),
(2, 'Directivo', 'Directivo - Coordinador', '2020-01-19 00:15:24', '1'),
(3, 'Administrativo', 'Personal de oficinas', '2020-01-28 21:24:52', '1'),
(4, 'Docente Externo', 'Registro de clases externas', '2020-01-28 21:25:08', '1'),
(5, 'Practicantes', 'Practicas, SS, Programa externo', '2020-01-28 21:25:45', '1'),
(6, 'Limpieza', 'Limpieza', '2020-01-28 21:26:14', '1'),
(7, 'Vigilancia', 'Vigilancia', '2020-01-28 21:26:50', '1');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mensajes`
--

CREATE TABLE `mensajes` (
  `idmensaje` int(11) NOT NULL,
  `idusuariomensaje` int(11) NOT NULL,
  `textomensaje` text COLLATE utf8_bin NOT NULL,
  `estado` tinyint(4) NOT NULL DEFAULT 1,
  `fechamensaje` datetime NOT NULL,
  `fechacreada` datetime NOT NULL,
  `idusuario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipousuario`
--

CREATE TABLE `tipousuario` (
  `idtipousuario` int(11) NOT NULL,
  `nombre` varchar(45) COLLATE utf8_bin NOT NULL,
  `descripcion` varchar(45) COLLATE utf8_bin NOT NULL,
  `fechacreada` datetime NOT NULL,
  `idusuario` varchar(45) COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Volcado de datos para la tabla `tipousuario`
--

INSERT INTO `tipousuario` (`idtipousuario`, `nombre`, `descripcion`, `fechacreada`, `idusuario`) VALUES
(1, 'Administrador', 'Con priviliegios de gestionar todo el sistema', '2020-01-18 00:00:00', '1'),
(2, 'Empleado', 'Registro de checadas', '2020-01-19 00:30:13', 'admin');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `idusuario` int(11) NOT NULL,
  `nombre` varchar(45) COLLATE utf8_bin NOT NULL,
  `apellidos` varchar(45) COLLATE utf8_bin NOT NULL,
  `login` varchar(45) COLLATE utf8_bin NOT NULL,
  `iddepartamento` int(11) NOT NULL,
  `idtipousuario` int(11) NOT NULL,
  `email` varchar(45) COLLATE utf8_bin NOT NULL,
  `password` varchar(64) COLLATE utf8_bin NOT NULL,
  `imagen` varchar(50) COLLATE utf8_bin NOT NULL,
  `estado` tinyint(4) NOT NULL DEFAULT 1,
  `fechacreado` datetime NOT NULL,
  `usuariocreado` varchar(45) COLLATE utf8_bin NOT NULL,
  `codigo_persona` varchar(20) COLLATE utf8_bin DEFAULT NULL,
  `idmensaje` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`idusuario`, `nombre`, `apellidos`, `login`, `iddepartamento`, `idtipousuario`, `email`, `password`, `imagen`, `estado`, `fechacreado`, `usuariocreado`, `codigo_persona`, `idmensaje`) VALUES
(1, 'admin', 'Ramon Tolentino', 'admin', 1, 1, 'ramon.tolentino@cus21.edu.m', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', '1704471377.jpg', 1, '2020-01-18 00:00:00', 'admin', '202401', 1),
(2, 'FLOR DE MARIA ELIZABETH', 'CEBALLOS', 'cesf580105', 1, 2, 'correo@correo.com', '0cd6ea06905a80dff3d15a8e200e26389d29fbb8ba5c57a8de60348d158de7cd', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'FLOR DE MARIA ELIZABETH', 'cesf580105', 1),
(3, 'FRANCISCO', 'CARDONA ESTRADA', 'caef620208', 1, 2, 'correo@correo.com', '585565abcdb781c3584b589a77a843558caa8fac58720a59f62c6fcdfd9e1382', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'FRANCISCO', 'caef620208', 1),
(4, 'GUILLERMO AUSTREBERTO', 'ESPINOZA FUENTES', 'eifg551209', 1, 2, 'correo@correo.com', 'f096d1c62920ebcc37dcd8360e7353beaff439002cac27169745e98a64cf6e5a', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'eifg551209', 1),
(5, 'JUAN CARLOS', 'DIAZ MONTIEL', 'dimj740901', 1, 2, 'correo@correo.com', '6ffd394e6fbf5152f57deeaf7f435032d774c74003b12159ae9df128311fd770', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'dimj740901', 1),
(6, 'CAREP', 'REYES PICASSO', 'repc760122', 1, 2, 'correo@correo.com', 'e6eab9f7369bf1b6edd55d2c7fbc1098ddb9c17fdcdc201b940b98841581cb13', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'CAREP', 'repc760122', 1),
(7, 'MIGUEL ANGEL', 'ESTRADA MENDEZ', 'eamm760103', 1, 2, 'correo@correo.com', 'cdc62dda887529e147b0bfe7c930fe143f63eb41889383a9c03715d0713b4f94', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'eamm760103', 1),
(8, 'MONTSERRAT', 'REYES MACEDO', 'remm851123', 1, 2, 'correo@correo.com', 'a82f49ccc53d6aa67cd5be30662ac9b5618040d77635957b4241976ffd9556d6', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'remm851123', 1),
(9, 'LENNIN', 'CALDERON GARCIA', 'cagl840213', 1, 2, 'correo@correo.com', '2cb358659caeac88c3d760863fab8816a3706747bea037ef23a75217e0914ad0', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'cagl840213', 1),
(10, 'EDITH', 'SEGURA ANAYA', 'seae840102', 1, 2, 'correo@correo.com', '6ef5ec53f544d16f3bd92d5a6d198f9eb02174d05d45e0cb453a2f8bf3eb585c', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'seae840102', 1),
(11, 'JAZMIN ALHELI', 'AGUILAR TORREJON', 'autj840405', 1, 2, 'correo@correo.com', '8b1050b815db1e98f7b54488f2ee2e5da7650a0635565b2c8a209296c49fd257', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'autj840405', 1),
(12, 'ALEJANDRA', 'RAMIREZ VILLALVA', 'rava891121', 1, 2, 'correo@correo.com', '64be383f766ad19282235e8b90608044a18c7158b9577031cb90d5707736b2ea', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'rava891121', 1),
(13, 'JAVIERE', 'JIMENEZ SERAFIN', 'jisj830314', 1, 2, 'correo@correo.com', '11df900a662161879b442dd40e885b56f4613c0a0f0c541058670a561b32d992', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'jisj830314', 1),
(14, 'AURELIO', 'MENDOZA MEDELLIN', 'mema491219', 1, 2, 'correo@correo.com', '617de17bacd25d69a83bafb8ac20b3ac1ff3f0ee7cf5eb0b76857d21e4b1bbc9', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'mema491219', 1),
(15, 'DIANA', 'HERNANDEZ NIETO', 'hend830710', 1, 2, 'correo@correo.com', '9f621e53292e43c04897e8ca8ffc99cbfad413c74fe1ec7bdb3ae3d03243f091', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'hend830710', 1),
(16, 'ISRAEL', 'CALDERON BELLO', 'cab188090', 1, 2, 'correo@correo.com', '5e2d787ceaa6a378a5eddfaa45cf1fbe877803f8ada73db0a37f5821e9bb7034', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'cab188090', 1),
(17, 'JAQUELINE', 'SANCHEZ MONROY', 'samj891219', 1, 2, 'correo@correo.com', '36812f71b20ecc9826d0b57b4354ecafdce8e55993ce9cf8d2084da22d947a3d', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'samj891219', 1),
(18, 'ARGEL', 'BURGOA MARTINEZ', 'buma811009', 1, 2, 'correo@correo.com', '309c2ef2fda53408b1017198b73334efb63fa1ef89c37dd6fc4790bdedc5a64c', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'buma811009', 1),
(19, 'VIRIDIANA', 'ECHENIQUE VAZQUEZ', 'eevv721025', 1, 2, 'correo@correo.com', 'a4206fe444539890fa36d38212558227c8b9c1e5b0503130f2d645f367932970', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'eevv721025', 1),
(20, 'AIDE', 'PEREZ BUITRON', 'peba570905', 1, 2, 'correo@correo.com', '54eec83d4dd2ee46ac08a9b55774d53c8c514b450fa7803d036d584a9200325d', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'peba570905', 1),
(21, 'MARIA DE LOURDEZ', 'MIJANGOS CASTILLO', 'micl550513', 1, 2, 'correo@correo.com', '58968ef948ad76bdc2b26599afa991d8b85447ff753a1886469034531e8bd1e7', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'micl550513', 1),
(22, 'TERESA', 'VILLORDO JIMENEZ', 'vijt830404', 1, 2, 'correo@correo.com', 'f41467d5783b5f07131f3fd6b8db254770257588392bd0456cc11cbbea9087a9', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'vijt830404', 1),
(23, 'ANA LAURA', 'GUADARRAMA LOPEZ', 'gula751119', 1, 2, 'correo@correo.com', 'b2b416f836105acac3afd908617b965dfaecaeab2b428a97adf654c32aa5ff1b', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'gula751119', 1),
(24, 'NANCY', 'GARCIA SOLIS', 'gasn841106', 1, 2, 'correo@correo.com', '1b8a2a328ee8f63ef4744d9577df85dc322adbb58a879e3b1c8b4460ffb4c3ff', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'gasn841106', 1),
(25, 'JOSE GABRIEL', 'MONDOZA DURAN', 'medg590324', 1, 2, 'correo@correo.com', '14b254370f6d5115fbfd16dd931ba848bf4620c628af2e0ff0ccc1bd00cb98ab', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'medg590324', 1),
(26, 'MINERVA BERENICE', 'JUAREZ MEAVEPE?A', 'jumm790622', 1, 2, 'correo@correo.com', '7ab81989639700c7b4b14edd58e3e084922276aa80294a5c1c40e4a163d5ce77', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'jumm790622', 1),
(27, 'EDNA', 'RODRIGUEZ LINAS', 'role730219', 1, 2, 'correo@correo.com', 'dd15a75c6f0ee835ac601d151f96f1faab55c2c02e71acdfb7cfcc33a07250aa', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'role730219', 1),
(28, 'RAUL', 'RIOS SILVA', 'risr880409', 1, 2, 'correo@correo.com', '81a2a811b8e1871e2289b606ddc2c67aeb868ac2a71155fa65ac9cd1bb7ccb01', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'RAUL', 'risr880409', 1),
(29, 'ARIANA', 'NIETO HERNANDEZ', 'niha871204', 1, 2, 'correo@correo.com', '671ea7c0aa3b55bc878a0f64f03cb29617417543e44b37e28cdd193bfa08ab88', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'niha871204', 1),
(30, 'EDGAR', 'LUNA MARTINEZ', 'lume760114', 1, 2, 'correo@correo.com', 'db8431820f8cd2ac49fb0bd651697f080e92ff7bd289adce9f20b4ce3e7ee0b2', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'lume760114', 1),
(31, 'RUBEN DARIO', 'SANCHEZ RODRIGUEZ', 'sarr760113', 1, 2, 'correo@correo.com', 'd1660f2eec96082fbffe5446bd9939c34b006dc62dce63d05e3892b90cc7e552', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'sarr760113', 1),
(32, 'VICTOR MANUEL', 'PEREZ ILAGOR', 'peiv570709', 1, 2, 'correo@correo.com', '8c2229fb80d6e9fc1a771bdec1686da7ef34cef4fc3ab18564e4b0e065b29fda', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'peiv570709', 1),
(33, 'ANA BERTHA ROCIO', 'VALENCIA ROSILLO', 'vara600209', 1, 2, 'correo@correo.com', 'bb279b554647e24ef223aad621f5610dd60d3bc34ed38f13dd0bada0990b35a6', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'admin', 'vara600209', 1),
(34, 'GERARDO', 'ARCE HERNANDEZ', 'aehg640517', 1, 2, 'correo@correo.com', '5271ecf2fe0154fbf61a6251107778fb75530623d4911381ee3112cf1c07019f', '1704471377.jpg', 1, '0000-00-00 00:00:00', 'GERARDO', 'aehg640517', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `asistencia`
--
ALTER TABLE `asistencia`
  ADD PRIMARY KEY (`idasistencia`),
  ADD UNIQUE KEY `idasistencia` (`idasistencia`);

--
-- Indices de la tabla `departamento`
--
ALTER TABLE `departamento`
  ADD PRIMARY KEY (`iddepartamento`);

--
-- Indices de la tabla `mensajes`
--
ALTER TABLE `mensajes`
  ADD PRIMARY KEY (`idmensaje`),
  ADD KEY `idusuario` (`idusuario`);

--
-- Indices de la tabla `tipousuario`
--
ALTER TABLE `tipousuario`
  ADD PRIMARY KEY (`idtipousuario`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`idusuario`),
  ADD UNIQUE KEY `login` (`login`),
  ADD UNIQUE KEY `codigo_persona` (`codigo_persona`),
  ADD KEY `fk_departamento` (`iddepartamento`),
  ADD KEY `fk_tiposusario` (`idtipousuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `asistencia`
--
ALTER TABLE `asistencia`
  MODIFY `idasistencia` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `departamento`
--
ALTER TABLE `departamento`
  MODIFY `iddepartamento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `mensajes`
--
ALTER TABLE `mensajes`
  MODIFY `idmensaje` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `tipousuario`
--
ALTER TABLE `tipousuario`
  MODIFY `idtipousuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `idusuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `mensajes`
--
ALTER TABLE `mensajes`
  ADD CONSTRAINT `mensajes_ibfk_1` FOREIGN KEY (`idusuario`) REFERENCES `usuarios` (`idusuario`);

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`iddepartamento`) REFERENCES `departamento` (`iddepartamento`),
  ADD CONSTRAINT `usuarios_ibfk_2` FOREIGN KEY (`idtipousuario`) REFERENCES `tipousuario` (`idtipousuario`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
