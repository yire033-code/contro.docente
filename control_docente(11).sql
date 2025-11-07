-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 16-01-2025 a las 21:03:14
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `control_docente`
--

DELIMITER $$
--
-- Procedimientos
--
CREATE DEFINER=`root`@`127.0.0.1:33069` PROCEDURE `busca` (IN `search_term` VARCHAR(255))   BEGIN
    DECLARE sql_query TEXT;

    -- Construir la consulta dinámica para buscar en tablas específicas
    SELECT 
        GROUP_CONCAT(
            CONCAT(
                'SELECT ''', c.TABLE_NAME, ''' AS table_name, ''', c.COLUMN_NAME, ''' AS column_name, ', 
                c.COLUMN_NAME, ' AS found_value, ', 
                't.', kcu.COLUMN_NAME, ' AS id_value FROM ', c.TABLE_NAME, ' t WHERE t.', c.COLUMN_NAME, ' LIKE ''%', search_term, '%'''
            )
            SEPARATOR ' UNION ALL '
        ) INTO sql_query
    FROM INFORMATION_SCHEMA.COLUMNS c
    LEFT JOIN INFORMATION_SCHEMA.KEY_COLUMN_USAGE kcu 
        ON c.TABLE_NAME = kcu.TABLE_NAME 
        AND c.TABLE_SCHEMA = kcu.TABLE_SCHEMA
        AND kcu.CONSTRAINT_NAME = 'PRIMARY'
    WHERE c.TABLE_SCHEMA = 'control_docente'
      AND c.TABLE_NAME IN (
          'cat1', 'cat2', 'cat3', 'cat4', 'cat5', 
          'cat6', 'cat7', 'cat8', 'cat9', 'cat10', 'cat11', 'cat12', 
          'cat13', 'cat14', 'cat15'
      )
      AND c.DATA_TYPE IN ('char', 'varchar', 'text', 'tinytext', 'mediumtext', 'longtext');

    -- Verificar si se generó una consulta dinámica
    IF sql_query IS NOT NULL AND sql_query != '' THEN
        -- Preparar y ejecutar la consulta dinámica
        SET @sql = sql_query;
        PREPARE stmt FROM @sql;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;
    ELSE
        -- Mostrar mensaje si no hay coincidencias
        SELECT 'No se encontraron coincidencias en las tablas especificadas' AS message;
    END IF;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asistencia`
--

CREATE TABLE `asistencia` (
  `idasistencia` int(11) NOT NULL,
  `codigo_persona` varchar(20) NOT NULL,
  `fecha_hora` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `tipo` varchar(45) NOT NULL,
  `fecha` date NOT NULL,
  `Tema` varchar(100) DEFAULT NULL,
  `Grupo` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Volcado de datos para la tabla `asistencia`
--

INSERT INTO `asistencia` (`idasistencia`, `codigo_persona`, `fecha_hora`, `tipo`, `fecha`, `Tema`, `Grupo`) VALUES
(1, '202401', '2024-02-23 23:01:20', 'Entrada', '2024-02-23', 'Nada', 0),
(2, '202401', '2024-02-23 23:01:30', 'Salida', '2024-02-23', 'Nada', 0),
(3, 'micl550513', '2024-02-26 13:04:29', 'Entrada', '2024-02-26', 'TASAS DE INCIDENCIA', 107),
(4, 'aehg640517', '2024-02-26 13:06:08', 'Entrada', '2024-02-26', 'organizaciones', 204),
(5, 'jisj830314', '2024-02-26 13:08:08', 'Entrada', '2024-02-26', 'BIOQUIMICA ACIDOS GRASOS', 102),
(6, 'caef620208', '2024-02-26 13:11:45', 'Entrada', '2024-02-26', 'RUH', 604),
(7, 'lume760114', '2024-02-26 13:14:45', 'Entrada', '2024-02-26', 'CIRUGÍA UNIDAD 3 REPASO', 203),
(8, 'eamm760103', '2024-02-26 13:59:47', 'Entrada', '2024-02-26', 'musculos de la mano y plexo braquial', 101),
(9, 'micl550513', '2024-02-26 14:05:43', 'Salida', '2024-02-26', 'TASAS DE INCIDENCIA', 107),
(10, '', '2024-02-26 14:06:01', 'Entrada', '2024-02-26', 'Nada', 0),
(11, 'lume760114', '2024-02-26 14:06:20', 'Salida', '2024-02-26', 'CIRUGÍA UNIDAD 3 REPASO', 203),
(12, 'micl550513', '2024-02-26 14:07:24', 'Entrada', '2024-02-26', 'Población general y pirámide', 107),
(13, 'lume760114', '2024-02-26 14:27:37', 'Entrada', '2024-02-26', 'estado de choque', 202),
(14, 'caef620208', '2024-02-26 14:33:58', 'Salida', '2024-02-26', 'RUH', 604),
(15, 'jumm790622', '2024-02-26 14:51:58', 'Entrada', '2024-02-26', 'respuesta inmune a microorganismos', 201),
(16, 'jisj830314', '2024-02-26 14:58:07', 'Salida', '2024-02-26', 'BIOQUIMICA ACIDOS GRASOS', 102),
(18, 'micl550513', '2024-02-26 15:03:11', 'Salida', '2024-02-26', 'Población general y pirámide', 107),
(19, 'micl550513', '2024-02-26 15:05:07', 'Entrada', '2024-02-26', 'Diagnóstico comunitario de salud', 105),
(20, 'niha871204', '2024-02-26 15:07:55', 'Entrada', '2024-02-26', 'Micotoxicosis y Micetismo', 205),
(21, 'autj840405', '2024-02-26 15:09:03', 'Entrada', '2024-02-26', 'Actinomicosis y Nocardiosis', 203),
(22, '202401', '2024-02-26 15:34:11', 'Entrada', '2024-02-26', 'Nada', 0),
(23, '202401', '2024-02-26 15:34:23', 'Salida', '2024-02-26', 'Nada', 0),
(24, 'cesf580105', '2024-02-26 15:36:06', 'Entrada', '2024-02-26', 'Historia', 606),
(25, 'cesf580105', '2024-02-26 15:36:13', 'Salida', '2024-02-26', 'Historia', 606),
(26, 'eamm760103', '2024-02-26 16:00:31', 'Salida', '2024-02-26', 'musculos de la mano y plexo braquial', 101),
(27, 'eamm760103', '2024-02-26 16:00:59', 'Entrada', '2024-02-26', 'musculos de la mano', 107),
(28, 'seae840102', '2024-02-26 16:51:35', 'Entrada', '2024-02-26', 'Sistema tegumentario', 103),
(29, 'seae840102', '2024-02-26 16:52:02', 'Salida', '2024-02-26', 'Sistema tegumentario', 103),
(30, 'seae840102', '2024-02-26 16:52:50', 'Entrada', '2024-02-26', 'Sistema tegumentario', 102),
(31, 'seae840102', '2024-02-26 16:53:02', 'Salida', '2024-02-26', 'Sistema tegumentario', 102),
(32, 'jumm790622', '2024-02-26 16:53:31', 'Salida', '2024-02-26', 'respuesta inmune a microorganismos', 201),
(33, 'jumm790622', '2024-02-26 16:54:09', 'Entrada', '2024-02-26', 'Revison de tareas', 205),
(34, 'micl550513', '2024-02-26 16:54:37', 'Salida', '2024-02-26', 'Diagnóstico comunitario de salud', 105),
(35, 'micl550513', '2024-02-26 16:55:13', 'Entrada', '2024-02-26', 'Unidad 3 de Repaso', 203),
(36, 'niha871204', '2024-02-26 16:55:46', 'Salida', '2024-02-26', 'Micotoxicosis y Micetismo', 205),
(37, 'autj840405', '2024-02-26 17:00:19', 'Salida', '2024-02-26', 'Actinomicosis y Nocardiosis', 203),
(38, 'autj840405', '2024-02-26 17:00:47', 'Entrada', '2024-02-26', 'Insuficiencia Renal Aguda', 105),
(39, 'mema491219', '2024-02-26 17:02:39', 'Entrada', '2024-02-26', 'leptina', 101),
(40, 'eamm760103', '2024-02-26 17:02:59', 'Salida', '2024-02-26', 'musculos de la mano', 107),
(41, 'eamm760103', '2024-02-26 17:03:28', 'Entrada', '2024-02-26', 'musculos de la mano y plexo braquial', 102),
(43, 'jisj830314', '2024-02-26 17:06:38', 'Entrada', '2024-02-26', 'FARMACOLOGIA-QUIMIOTERAPIA ANTIMICROBIANA', 201),
(44, 'buma811009', '2024-02-26 17:24:59', 'Entrada', '2024-02-26', 'SUEÑO PATOLOGICO', 104),
(45, 'buma811009', '2024-02-26 17:26:17', 'Salida', '2024-02-26', 'SUEÑO PATOLOGICO', 104),
(46, 'buma811009', '2024-02-26 18:37:16', 'Entrada', '2024-02-26', 'Patología de sueño /sueños', 106103),
(47, 'buma811009', '2024-02-26 18:37:37', 'Salida', '2024-02-26', 'Patología de sueño /sueños', 106103),
(48, 'buma811009', '2024-02-26 18:38:06', 'Entrada', '2024-02-26', 'Sueño', 104107),
(49, 'buma811009', '2024-02-26 18:38:18', 'Salida', '2024-02-26', 'Sueño', 104107),
(50, 'micl550513', '2024-02-26 18:44:56', 'Salida', '2024-02-26', 'Unidad 3 de Repaso', 203),
(51, 'jisj830314', '2024-02-26 18:48:53', 'Salida', '2024-02-26', 'FARMACOLOGIA-QUIMIOTERAPIA ANTIMICROBIANA', 201),
(52, 'mema491219', '2024-02-26 18:57:03', 'Salida', '2024-02-26', 'leptina', 101),
(53, 'autj840405', '2024-02-26 18:58:13', 'Salida', '2024-02-26', 'Insuficiencia Renal Aguda', 105),
(54, 'autj840405', '2024-02-26 18:58:34', 'Entrada', '2024-02-26', 'Insuficiencia Renal Aguda', 106),
(55, 'eamm760103', '2024-02-26 19:00:34', 'Salida', '2024-02-26', 'musculos de la mano y plexo braquial', 102),
(56, 'eamm760103', '2024-02-26 19:01:11', 'Entrada', '2024-02-26', 'musculos de la mano', 104),
(57, 'jumm790622', '2024-02-26 19:03:11', 'Salida', '2024-02-26', 'Revison de tareas', 205),
(58, 'niha871204', '2024-02-26 19:04:46', 'Entrada', '2024-02-26', 'Micotoxicosis y micetismo', 203),
(59, 'rava891121', '2024-02-26 19:05:17', 'Entrada', '2024-02-26', 'infecciones respiratorias agudas', 107),
(60, 'aehg640517', '2024-02-26 19:15:11', 'Salida', '2024-02-26', 'organizaciones', 204),
(61, 'aehg640517', '2024-02-26 19:15:51', 'Entrada', '2024-02-26', 'organizacion yu liderazgo', 205),
(62, 'buma811009', '2024-02-26 19:56:56', 'Entrada', '2024-02-26', 'trastornos del sueño(reposición)', 102),
(63, 'buma811009', '2024-02-26 19:57:08', 'Salida', '2024-02-26', 'trastornos del sueño(reposición)', 102),
(64, 'eamm760103', '2024-02-26 19:59:28', 'Salida', '2024-02-26', 'musculos de la mano', 104),
(65, 'lume760114', '2024-02-26 20:01:41', 'Salida', '2024-02-26', 'estado de choque', 202),
(66, 'lume760114', '2024-02-26 20:02:22', 'Entrada', '2024-02-26', 'indicadores definicion y ejemplos', -1),
(67, 'niha871204', '2024-02-26 20:55:09', 'Salida', '2024-02-26', 'Micotoxicosis y micetismo', 203),
(68, 'rava891121', '2024-02-26 20:57:36', 'Salida', '2024-02-26', 'infecciones respiratorias agudas', 107),
(69, 'autj840405', '2024-02-26 20:57:54', 'Salida', '2024-02-26', 'Insuficiencia Renal Aguda', 106),
(70, 'aehg640517', '2024-02-26 21:00:45', 'Salida', '2024-02-26', 'organizacion yu liderazgo', 205),
(71, 'lume760114', '2024-02-26 21:04:26', 'Salida', '2024-02-26', 'indicadores definicion y ejemplos', -1),
(79, 'rava891121', '2024-02-27 12:58:51', 'Entrada', '2024-02-27', 'Hipersensibilidad alimentaria', 106),
(80, 'micl550513', '2024-02-27 13:03:22', 'Entrada', '2024-02-27', 'Tasas de incidencia, prevalencia y mortalidad', 101),
(81, 'lume760114', '2024-02-27 13:13:04', 'Entrada', '2024-02-27', 'estado de choque', 1),
(82, 'jisj830314', '2024-02-27 13:24:02', 'Entrada', '2024-02-27', 'bioquimica emulsificacion de grasas', 104),
(83, 'seae840102', '2024-02-27 13:52:39', 'Entrada', '2024-02-27', 'Práctica laboratorio respiratorio', 105),
(84, 'eamm760103', '2024-02-27 13:56:48', 'Entrada', '2024-02-27', 'plexo braquial', 107),
(85, 'lume760114', '2024-02-27 14:17:40', 'Salida', '2024-02-27', 'estado de choque', 1),
(86, 'caef620208', '2024-02-27 14:49:50', 'Entrada', '2024-02-27', 'repaso', 105),
(87, 'micl550513', '2024-02-27 14:50:51', 'Salida', '2024-02-27', 'Tasas de incidencia, prevalencia y mortalidad', 101),
(88, 'rava891121', '2024-02-27 14:51:28', 'Salida', '2024-02-27', 'Hipersensibilidad alimentaria', 106),
(89, 'eamm760103', '2024-02-27 15:00:48', 'Salida', '2024-02-27', 'plexo braquial', 107),
(90, 'eamm760103', '2024-02-27 15:01:15', 'Entrada', '2024-02-27', 'plexo braquial e irrigacion de Ms Toracicos', 104),
(91, 'vijt830430', '2024-02-27 15:04:01', 'Entrada', '2024-02-27', 'control de la ventilacion', 202),
(92, 'seae840102', '2024-02-27 15:04:26', 'Salida', '2024-02-27', 'Práctica laboratorio respiratorio', 105),
(93, 'seae840102', '2024-02-27 15:04:59', 'Entrada', '2024-02-27', 'Práctica laboratorio respiratorio', 103),
(94, 'autj840405', '2024-02-27 15:05:25', 'Entrada', '2024-02-27', 'Micosis raras', 203),
(95, 'jisj830314', '2024-02-27 15:14:03', 'Salida', '2024-02-27', 'bioquimica emulsificacion de grasas', 104),
(96, 'jisj830314', '2024-02-27 15:15:22', 'Entrada', '2024-02-27', 'farmacologia- quimioterapia antimicrobiana restistencia  y sensibilidad de antibioticos', 201),
(97, 'role730219', '2024-02-27 15:16:01', 'Entrada', '2024-02-27', 'farmacologia ginecologia', 205),
(98, 'risr880409', '2024-02-27 15:23:51', 'Entrada', '2024-02-27', 'escala', 204),
(99, 'cabi880908', '2024-02-27 15:24:28', 'Entrada', '2024-02-27', 'circulacion fetal', 102),
(100, 'cabi880908', '2024-02-27 15:24:48', 'Salida', '2024-02-27', 'circulacion fetal', 102),
(101, 'cabi880908', '2024-02-27 15:25:05', 'Entrada', '2024-02-27', 'placenta', 106),
(102, 'caef620208', '2024-02-27 15:50:53', 'Salida', '2024-02-27', 'repaso', 105),
(103, 'medg590324', '2024-02-27 15:58:37', 'Entrada', '2024-02-27', 'repaso', 205),
(104, '', '2024-02-27 16:05:04', 'Salida', '2024-02-27', 'Nada', 0),
(105, 'role730219', '2024-02-27 16:08:53', 'Salida', '2024-02-27', 'farmacologia ginecologia', 205),
(106, 'repc760126', '2024-02-27 16:09:33', 'Entrada', '2024-02-27', 'repaso', 105),
(107, 'buma811009', '2024-02-27 16:19:04', 'Entrada', '2024-02-27', 'Sueños', 101102),
(108, 'vijt830430', '2024-02-27 16:33:09', 'Salida', '2024-02-27', 'control de la ventilacion', 202),
(109, 'vijt830430', '2024-02-27 16:35:29', 'Entrada', '2024-02-27', 'me equivoque de boton', 0),
(110, 'jumm790622', '2024-02-27 16:49:22', 'Entrada', '2024-02-27', 'respuesta inmune a miccroorganismos', 202),
(111, 'buma811009', '2024-02-27 16:52:51', 'Salida', '2024-02-27', 'Sueños', 101102),
(112, 'buma811009', '2024-02-27 16:53:21', 'Entrada', '2024-02-27', 'Revisión trabajo integrador', 107),
(113, 'caef620208', '2024-02-27 16:55:48', 'Entrada', '2024-02-27', 'repaso y escalas', 104),
(114, 'seae840102', '2024-02-27 16:56:55', 'Salida', '2024-02-27', 'Práctica laboratorio respiratorio', 103),
(115, 'eamm760103', '2024-02-27 16:59:55', 'Salida', '2024-02-27', 'plexo braquial e irrigacion de Ms Toracicos', 104),
(116, 'eamm760103', '2024-02-27 17:00:16', 'Entrada', '2024-02-27', 'plexo braquial', 106),
(117, 'cabi880908', '2024-02-27 17:00:29', 'Salida', '2024-02-27', 'placenta', 106),
(118, 'cabi880908', '2024-02-27 17:00:57', 'Entrada', '2024-02-27', 'placenta', 101),
(119, 'mema491219', '2024-02-27 17:02:10', 'Entrada', '2024-02-27', 'leptina', 103),
(120, 'risr880409', '2024-02-27 17:06:35', 'Salida', '2024-02-27', 'escala', 204),
(121, 'jisj830314', '2024-02-27 17:12:49', 'Salida', '2024-02-27', 'farmacologia- quimioterapia antimicrobiana restistencia  y sensibilidad de antibioticos', 201),
(122, 'jisj830314', '2024-02-27 17:13:42', 'Entrada', '2024-02-27', 'bioquimica - emulsion de grasas', 102),
(123, 'autj840405', '2024-02-27 17:13:56', 'Salida', '2024-02-27', 'Micosis raras', 203),
(124, 'autj840405', '2024-02-27 17:14:24', 'Entrada', '2024-02-27', 'IRA parte II', 105),
(125, 'role730219', '2024-02-27 17:14:58', 'Entrada', '2024-02-27', 'micosis oportunistas', 201),
(126, '202401', '2024-02-27 17:21:20', 'Entrada', '2024-02-27', 'Nada', 0),
(127, '202401', '2024-02-27 17:21:48', 'Salida', '2024-02-27', 'Nada', 0),
(128, '202401', '2024-02-27 17:21:48', 'Entrada', '2024-02-27', 'Nada', 0),
(129, '202401', '2024-02-27 17:21:48', 'Salida', '2024-02-27', 'Nada', 0),
(130, '202401', '2024-02-27 17:21:49', 'Entrada', '2024-02-27', 'Nada', 0),
(131, '202401', '2024-02-27 17:21:49', 'Salida', '2024-02-27', 'Nada', 0),
(132, 'repc760126', '2024-02-27 17:25:24', 'Salida', '2024-02-27', 'repaso', 105),
(133, '202401', '2024-02-27 17:49:48', 'Entrada', '2024-02-27', 'Nada', 0),
(134, 'caef620208', '2024-02-27 17:54:31', 'Salida', '2024-02-27', 'repaso y escalas', 104),
(135, 'caef620208', '2024-02-27 17:55:25', 'Entrada', '2024-02-27', 'repaso y firma de escalas', 204),
(136, 'medg590324', '2024-02-27 18:04:39', 'Salida', '2024-02-27', 'repaso', 205),
(137, 'medg590324', '2024-02-27 18:05:21', 'Entrada', '2024-02-27', 'obesidad', 805),
(138, 'peiv570709', '2024-02-27 18:43:36', 'Entrada', '2024-02-27', 'curso de vida', 202),
(139, 'jisj830314', '2024-02-27 18:48:31', 'Salida', '2024-02-27', 'bioquimica - emulsion de grasas', 102),
(140, 'jumm790622', '2024-02-27 18:48:48', 'Salida', '2024-02-27', 'respuesta inmune a miccroorganismos', 202),
(141, 'rava891121', '2024-02-27 18:49:35', 'Entrada', '2024-02-27', 'Practica de lab. Tolerancia a la glucosa', 107),
(142, 'cabi880908', '2024-02-27 18:52:48', 'Salida', '2024-02-27', 'placenta', 101),
(143, 'buma811009', '2024-02-27 18:55:04', 'Salida', '2024-02-27', 'Revisión trabajo integrador', 107),
(144, 'caef620208', '2024-02-27 18:58:43', 'Salida', '2024-02-27', 'repaso y firma de escalas', 204),
(145, 'eamm760103', '2024-02-27 19:00:29', 'Salida', '2024-02-27', 'plexo braquial', 106),
(146, 'eamm760103', '2024-02-27 19:01:03', 'Entrada', '2024-02-27', 'irrigacion miembros toracicos', 102),
(147, 'autj840405', '2024-02-27 19:03:38', 'Salida', '2024-02-27', 'IRA parte II', 105),
(148, 'autj840405', '2024-02-27 19:04:07', 'Entrada', '2024-02-27', 'IRA parte II', 106),
(149, 'role730219', '2024-02-27 19:05:38', 'Salida', '2024-02-27', 'micosis oportunistas', 201),
(150, 'role730219', '2024-02-27 19:06:08', 'Entrada', '2024-02-27', 'farmacologia  en gineco', 203),
(151, 'repc760126', '2024-02-27 19:06:53', 'Entrada', '2024-02-27', 'mano', 103),
(152, 'mema491219', '2024-02-27 19:07:54', 'Salida', '2024-02-27', 'leptina', 103),
(153, 'iima800920', '2024-02-27 19:10:58', 'Entrada', '2024-02-27', 'Nada', 0),
(154, 'dims620805', '2024-02-27 19:55:07', 'Entrada', '2024-02-27', 'repaso', 601),
(155, 'caef620208', '2024-02-27 20:02:18', 'Entrada', '2024-02-27', 'repaso', 102),
(156, 'eamm760103', '2024-02-27 20:02:31', 'Salida', '2024-02-27', 'irrigacion miembros toracicos', 102),
(157, 'caef620208', '2024-02-27 20:34:24', 'Salida', '2024-02-27', 'repaso', 102),
(158, 'peiv570709', '2024-02-27 20:39:57', 'Salida', '2024-02-27', 'curso de vida', 202),
(159, 'iima800920', '2024-02-27 20:56:50', 'Salida', '2024-02-27', 'Nada', 0),
(160, 'iima800920', '2024-02-27 20:57:43', 'Entrada', '2024-02-27', 'PICO PUBMED GPC', 105),
(161, 'autj840405', '2024-02-27 20:58:04', 'Salida', '2024-02-27', 'IRA parte II', 106),
(162, 'role730219', '2024-02-27 20:59:26', 'Salida', '2024-02-27', 'farmacologia  en gineco', 203),
(163, 'role730219', '2024-02-27 21:00:50', 'Entrada', '2024-02-27', 'FARMA ANTICONCEPTIVOS', 205),
(164, 'repc760126', '2024-02-27 21:08:53', 'Salida', '2024-02-27', 'mano', 103),
(165, 'buma811009', '2024-02-27 21:14:50', 'Entrada', '2024-02-27', 'TRASTORNOS DEL SUEÑO', 101107),
(166, 'dims620805', '2024-02-27 21:54:24', 'Salida', '2024-02-27', 'repaso', 601),
(167, 'rava891121', '2024-02-27 21:55:41', 'Salida', '2024-02-27', 'Practica de lab. Tolerancia a la glucosa', 107),
(168, 'iima800920', '2024-02-27 22:58:38', 'Salida', '2024-02-27', 'PICO PUBMED GPC', 105),
(169, 'buma811009', '2024-02-27 23:51:42', 'Salida', '2024-02-27', 'TRASTORNOS DEL SUEÑO', 101107),
(170, 'rava891121', '2024-02-28 12:59:53', 'Entrada', '2024-02-28', 'insuficiencia renal cronica', 107),
(171, 'repc760126', '2024-02-28 13:00:32', 'Entrada', '2024-02-28', 'repaso', 103),
(172, 'peiv570709', '2024-02-28 13:01:14', 'Entrada', '2024-02-28', 'curso de vida', 205),
(173, 'niha871204', '2024-02-28 13:04:54', 'Entrada', '2024-02-28', 'Micotoxicosis y micetismo', 201),
(174, 'seae840102', '2024-02-28 13:10:10', 'Entrada', '2024-02-28', 'Piel', 101),
(175, 'vijt830430', '2024-02-28 13:10:37', 'Salida', '2024-02-28', 'me equivoque de boton', 0),
(176, 'vijt830430', '2024-02-28 13:10:59', 'Entrada', '2024-02-28', 'nefrologia', 204),
(177, 'lume760114', '2024-02-28 13:14:31', 'Entrada', '2024-02-28', 'choque', 2),
(178, 'jisj830314', '2024-02-28 13:46:17', 'Entrada', '2024-02-28', 'LABORATORIO PRACTICA - EMULSION DE GRASAS', 102),
(179, 'eamm760103', '2024-02-28 13:59:19', 'Entrada', '2024-02-28', 'IRRIGACION DE EXTREMIDAD SUPERIOR', 104),
(180, 'jumm790622', '2024-02-28 14:38:15', 'Entrada', '2024-02-28', 'INMUNIDAD A MICROBIOS', 203),
(181, 'rava891121', '2024-02-28 14:41:54', 'Salida', '2024-02-28', 'insuficiencia renal cronica', 107),
(182, 'repc760126', '2024-02-28 14:55:03', 'Salida', '2024-02-28', 'repaso', 103),
(183, 'seae840102', '2024-02-28 14:55:20', 'Salida', '2024-02-28', 'Piel', 101),
(184, 'seae840102', '2024-02-28 14:55:56', 'Entrada', '2024-02-28', 'Piel', 105),
(185, 'niha871204', '2024-02-28 14:59:01', 'Salida', '2024-02-28', 'Micotoxicosis y micetismo', 201),
(186, 'eamm760103', '2024-02-28 14:59:19', 'Salida', '2024-02-28', 'IRRIGACION DE EXTREMIDAD SUPERIOR', 104),
(187, 'eamm760103', '2024-02-28 14:59:55', 'Entrada', '2024-02-28', 'diseccion de extremidad superior (anfiteatro)', 106),
(188, 'lume760114', '2024-02-28 15:00:12', 'Salida', '2024-02-28', 'choque', 2),
(189, 'lume760114', '2024-02-28 15:00:32', 'Entrada', '2024-02-28', 'choque', 1),
(190, 'vijt830430', '2024-02-28 15:00:46', 'Salida', '2024-02-28', 'nefrologia', 204),
(191, 'vijt830430', '2024-02-28 15:01:09', 'Entrada', '2024-02-28', 'sistema urinario', 202),
(192, 'buma811009', '2024-02-28 15:05:56', 'Entrada', '2024-02-28', 'revision trabajo integrador', 101103),
(193, 'role730219', '2024-02-28 15:06:11', 'Salida', '2024-02-28', 'FARMA ANTICONCEPTIVOS', 205),
(194, 'role730219', '2024-02-28 15:06:33', 'Entrada', '2024-02-28', 'farma digestiva', 205),
(195, 'peiv570709', '2024-02-28 15:19:46', 'Salida', '2024-02-28', 'curso de vida', 205),
(196, 'jumm790622', '2024-02-28 15:55:21', 'Salida', '2024-02-28', 'INMUNIDAD A MICROBIOS', 203),
(197, 'jumm790622', '2024-02-28 15:55:50', 'Entrada', '2024-02-28', 'HS', 204),
(198, 'civv810404', '2024-02-28 16:18:06', 'Entrada', '2024-02-28', 'pericarditis', 603),
(199, 'civv810404', '2024-02-28 16:18:45', 'Salida', '2024-02-28', 'pericarditis', 603),
(200, 'lume760114', '2024-02-28 16:18:59', 'Salida', '2024-02-28', 'choque', 1),
(201, 'jisj830314', '2024-02-28 16:50:25', 'Salida', '2024-02-28', 'LABORATORIO PRACTICA - EMULSION DE GRASAS', 102),
(202, 'jisj830314', '2024-02-28 16:51:11', 'Entrada', '2024-02-28', 'PRACTICA LABORATORIO EMULSIFICACION DE LAS GRASAS', 104),
(203, 'vijt830430', '2024-02-28 16:51:53', 'Salida', '2024-02-28', 'sistema urinario', 202),
(204, 'seae840102', '2024-02-28 16:54:26', 'Salida', '2024-02-28', 'Piel', 105),
(205, 'eamm760103', '2024-02-28 16:57:31', 'Salida', '2024-02-28', 'diseccion de extremidad superior (anfiteatro)', 106),
(206, 'mema491219', '2024-02-28 17:02:37', 'Entrada', '2024-02-28', 'LITIASIS BILIAR', 101),
(207, 'niha871204', '2024-02-28 17:03:58', 'Entrada', '2024-02-28', 'Micotoxicosis y micetismo', 203),
(208, 'buma811009', '2024-02-28 17:05:48', 'Salida', '2024-02-28', 'revision trabajo integrador', 101103),
(209, 'buma811009', '2024-02-28 17:06:21', 'Entrada', '2024-02-28', 'Revisión trabajo integrador', 106102),
(210, 'role730219', '2024-02-28 17:20:31', 'Salida', '2024-02-28', 'farma digestiva', 205),
(211, 'role730219', '2024-02-28 17:20:51', 'Entrada', '2024-02-28', 'micosis oportunistas', 202),
(212, 'gasn841106', '2024-02-28 17:28:51', 'Entrada', '2024-02-28', 'Filtración glomerular', 201),
(213, 'medg590324', '2024-02-28 17:34:40', 'Salida', '2024-02-28', 'obesidad', 805),
(214, 'medg590324', '2024-02-28 17:35:20', 'Entrada', '2024-02-28', 'infecciones vias aereas', 803),
(215, 'autj840405', '2024-02-28 18:02:28', 'Entrada', '2024-02-28', 'Micosis raras', 204),
(216, 'jumm790622', '2024-02-28 18:02:42', 'Salida', '2024-02-28', 'HS', 204),
(217, 'jumm790622', '2024-02-28 18:03:07', 'Entrada', '2024-02-28', 'examen', 205),
(218, 'buma811009', '2024-02-28 18:56:16', 'Salida', '2024-02-28', 'Revisión trabajo integrador', 106102),
(219, 'mema491219', '2024-02-28 18:57:12', 'Salida', '2024-02-28', 'LITIASIS BILIAR', 101),
(220, 'eamm760103', '2024-02-28 18:58:53', 'Entrada', '2024-02-28', 'irrigacion de extremidades superiores', 101),
(221, 'gasn841106', '2024-02-28 18:59:06', 'Salida', '2024-02-28', 'Filtración glomerular', 201),
(222, 'gasn841106', '2024-02-28 18:59:37', 'Entrada', '2024-02-28', 'Filtración glomerular', 203),
(223, 'niha871204', '2024-02-28 19:00:09', 'Salida', '2024-02-28', 'Micotoxicosis y micetismo', 203),
(224, 'niha871204', '2024-02-28 19:00:52', 'Entrada', '2024-02-28', 'Micotoxicosis y micetismo', 202),
(225, 'iima800920', '2024-02-28 19:05:54', 'Entrada', '2024-02-28', 'pico pubmed', 107),
(226, 'role730219', '2024-02-28 19:07:32', 'Salida', '2024-02-28', 'micosis oportunistas', 202),
(227, 'meld560915', '2024-02-28 19:41:38', 'Entrada', '2024-02-28', 'trombosis', 602),
(228, 'jumm790622', '2024-02-28 19:48:09', 'Salida', '2024-02-28', 'examen', 205),
(229, 'dims620805', '2024-02-28 19:49:48', 'Entrada', '2024-02-28', 'Repaso', 604),
(230, 'jisj830314', '2024-02-28 19:55:25', 'Salida', '2024-02-28', 'PRACTICA LABORATORIO EMULSIFICACION DE LAS GRASAS', 104),
(231, 'autj840405', '2024-02-28 19:57:39', 'Salida', '2024-02-28', 'Micosis raras', 204),
(232, 'autj840405', '2024-02-28 19:58:13', 'Entrada', '2024-02-28', 'Práctica Lab: Urea y creatinina en suero', 105),
(233, 'eamm760103', '2024-02-28 20:01:52', 'Salida', '2024-02-28', 'irrigacion de extremidades superiores', 101),
(234, 'dupa840414', '2024-02-28 20:49:32', 'Entrada', '2024-02-28', 'bradiarritmias y taquiaritmias', 601),
(235, 'gasn841106', '2024-02-28 20:52:43', 'Salida', '2024-02-28', 'Filtración glomerular', 203),
(236, 'iima800920', '2024-02-28 20:56:38', 'Salida', '2024-02-28', 'pico pubmed', 107),
(237, 'hend830710', '2024-02-28 20:57:24', 'Entrada', '2024-02-28', 'musculoesqueletico', 104),
(238, 'hend830710', '2024-02-28 20:57:33', 'Salida', '2024-02-28', 'musculoesqueletico', 104),
(239, 'niha871204', '2024-02-28 20:59:35', 'Salida', '2024-02-28', 'Micotoxicosis y micetismo', 202),
(240, 'niha871204', '2024-02-28 21:00:26', 'Entrada', '2024-02-28', 'Micotoxicosis y micetismo', 204),
(241, 'dims620805', '2024-02-28 21:46:40', 'Salida', '2024-02-28', 'Repaso', 604),
(242, 'autj840405', '2024-02-28 22:49:17', 'Salida', '2024-02-28', 'Práctica Lab: Urea y creatinina en suero', 105),
(243, 'niha871204', '2024-02-28 22:53:59', 'Salida', '2024-02-28', 'Micotoxicosis y micetismo', 204),
(244, 'dupa840414', '2024-02-28 23:45:04', 'Salida', '2024-02-28', 'bradiarritmias y taquiaritmias', 601),
(245, 'micl550513', '2024-02-29 12:53:41', 'Entrada', '2024-02-29', 'Tasas de morbilidad y mortalidad del dx de salud comunitario', 103),
(246, 'caef620208', '2024-02-29 12:58:13', 'Entrada', '2024-02-29', 'repaso y firma de escala', 602),
(247, 'vijt830430', '2024-02-29 13:06:30', 'Entrada', '2024-02-29', 'nefrologia', 202),
(248, 'seae840102', '2024-02-29 13:11:50', 'Entrada', '2024-02-29', 'Dermis y glándulas', 105),
(249, 'gula751119', '2024-02-29 13:15:00', 'Entrada', '2024-02-29', 'Manejom renal de  K, Ca y Mg', 205),
(250, 'cabi880908', '2024-02-29 13:25:31', 'Entrada', '2024-02-29', 'placenta', 101),
(251, 'risr880409', '2024-02-29 13:30:02', 'Entrada', '2024-02-29', 'entrega de escala y m,initemas', 204),
(252, 'jisj830314', '2024-02-29 13:35:22', 'Entrada', '2024-02-29', 'FARMACOLOGIA - HIPOMOTILIDAD INTESTINAL', 201),
(253, 'eamm760103', '2024-02-29 13:38:35', 'Entrada', '2024-02-29', 'IRRIGACION DE EXTREMIDAD SUPERIOR', 107),
(254, 'iima800920', '2024-02-29 14:17:48', 'Entrada', '2024-02-29', 'PICO PUBMED', 102),
(255, 'micl550513', '2024-02-29 14:49:13', 'Salida', '2024-02-29', 'Tasas de morbilidad y mortalidad del dx de salud comunitario', 103),
(256, 'caef620208', '2024-02-29 14:49:33', 'Salida', '2024-02-29', 'repaso y firma de escala', 602),
(257, 'caef620208', '2024-02-29 14:50:01', 'Entrada', '2024-02-29', 'repaso y escalas', 106),
(258, 'cabi880908', '2024-02-29 14:51:19', 'Salida', '2024-02-29', 'placenta', 101),
(259, 'cabi880908', '2024-02-29 14:51:42', 'Entrada', '2024-02-29', 'placenta', 103),
(260, 'seae840102', '2024-02-29 14:51:58', 'Salida', '2024-02-29', 'Dermis y glándulas', 105),
(261, 'seae840102', '2024-02-29 14:52:27', 'Entrada', '2024-02-29', 'Dermis', 101),
(262, 'gula751119', '2024-02-29 14:52:37', 'Salida', '2024-02-29', 'Manejom renal de  K, Ca y Mg', 205),
(263, 'jumm790622', '2024-02-29 14:59:08', 'Entrada', '2024-02-29', 'Caso clinico asma rinitis', 201),
(264, 'risr880409', '2024-02-29 14:59:42', 'Salida', '2024-02-29', 'entrega de escala y m,initemas', 204),
(265, 'risr880409', '2024-02-29 15:00:10', 'Entrada', '2024-02-29', 'pericarditis', 602),
(266, 'eamm760103', '2024-02-29 15:03:14', 'Salida', '2024-02-29', 'IRRIGACION DE EXTREMIDAD SUPERIOR', 107),
(267, 'eamm760103', '2024-02-29 15:03:36', 'Entrada', '2024-02-29', 'disecvcion de extrermidad superior', 104),
(268, 'buma811009', '2024-02-29 15:05:41', 'Entrada', '2024-02-29', 'genética del comportamiento', 102),
(269, 'vijt830430', '2024-02-29 15:09:55', 'Salida', '2024-02-29', 'nefrologia', 202),
(270, 'vijt830430', '2024-02-29 15:10:20', 'Entrada', '2024-02-29', 'nefrologia', 204),
(271, 'role730219', '2024-02-29 15:12:06', 'Entrada', '2024-02-29', 'farma digestivo', 205),
(272, 'jisj830314', '2024-02-29 15:14:11', 'Salida', '2024-02-29', 'FARMACOLOGIA - HIPOMOTILIDAD INTESTINAL', 201),
(273, 'jisj830314', '2024-02-29 15:14:50', 'Entrada', '2024-02-29', 'FARMACOLOGIA- HIPOMOTILIDAD', 202),
(274, 'teti771011', '2024-02-29 15:49:35', 'Entrada', '2024-02-29', 'parto pretermino, preeclampsia', 802),
(275, 'teti771011', '2024-02-29 15:49:49', 'Salida', '2024-02-29', 'parto pretermino, preeclampsia', 802),
(276, 'caef620208', '2024-02-29 15:50:51', 'Salida', '2024-02-29', 'repaso y escalas', 106),
(277, 'caef620208', '2024-02-29 15:51:10', 'Entrada', '2024-02-29', 'repaso', 101),
(278, 'medg590324', '2024-02-29 15:58:16', 'Salida', '2024-02-29', 'infecciones vias aereas', 803),
(279, 'medg590324', '2024-02-29 15:58:44', 'Entrada', '2024-02-29', 'repaso', 205),
(280, 'role730219', '2024-02-29 16:02:15', 'Salida', '2024-02-29', 'farma digestivo', 205),
(281, 'vijt830430', '2024-02-29 16:30:52', 'Salida', '2024-02-29', 'nefrologia', 204),
(282, 'civv810404', '2024-02-29 16:31:52', 'Entrada', '2024-02-29', 'repaso caso clinico', 603),
(283, 'civv810404', '2024-02-29 16:32:15', 'Salida', '2024-02-29', 'repaso caso clinico', 603),
(284, 'autj840405', '2024-02-29 16:34:25', 'Entrada', '2024-02-29', 'Laboratorio Urea y creatinina en suero', 106),
(285, 'seae840102', '2024-02-29 16:44:01', 'Salida', '2024-02-29', 'Dermis', 101),
(286, 'risr880409', '2024-02-29 16:54:19', 'Salida', '2024-02-29', 'pericarditis', 602),
(287, 'jumm790622', '2024-02-29 16:55:19', 'Salida', '2024-02-29', 'Caso clinico asma rinitis', 201),
(288, 'jumm790622', '2024-02-29 16:55:54', 'Entrada', '2024-02-29', 'hs caso clinico', 202),
(289, 'cabi880908', '2024-02-29 16:55:59', 'Salida', '2024-02-29', 'placenta', 103),
(290, 'repc760126', '2024-02-29 16:56:24', 'Entrada', '2024-02-29', 'repaso', 105),
(291, 'cabi880908', '2024-02-29 16:56:36', 'Entrada', '2024-02-29', 'placenta', 102),
(292, 'caef620208', '2024-02-29 16:56:40', 'Salida', '2024-02-29', 'repaso', 101),
(293, 'caef620208', '2024-02-29 16:57:03', 'Entrada', '2024-02-29', 'repaso', 107),
(294, 'seae840102', '2024-02-29 17:01:11', 'Entrada', '2024-02-29', 'Dermis', 102),
(295, 'seae840102', '2024-02-29 17:01:17', 'Salida', '2024-02-29', 'Dermis', 102),
(296, 'mema491219', '2024-02-29 17:02:20', 'Entrada', '2024-02-29', 'litiasis biliar', 103),
(297, 'eamm760103', '2024-02-29 17:02:49', 'Salida', '2024-02-29', 'disecvcion de extrermidad superior', 104),
(298, 'eamm760103', '2024-02-29 17:03:30', 'Entrada', '2024-02-29', 'irrigacion de extremidad superior y diseccion (anfiteatro)', 101),
(299, 'cagl840213', '2024-02-29 17:04:32', 'Entrada', '2024-02-29', 'Sistema inmunitario', 107),
(300, 'cagl840213', '2024-02-29 17:04:55', 'Salida', '2024-02-29', 'Sistema inmunitario', 107),
(301, 'niha871204', '2024-02-29 17:07:19', 'Entrada', '2024-02-29', 'Micotoxicosis y micetismo', 204),
(302, 'role730219', '2024-02-29 17:10:00', 'Entrada', '2024-02-29', 'micosis oport', 201),
(303, 'buma811009', '2024-02-29 17:14:53', 'Salida', '2024-02-29', 'genética del comportamiento', 102),
(304, 'buma811009', '2024-02-29 17:15:17', 'Entrada', '2024-02-29', 'Revisión avances integrador', 104),
(305, 'gasn841106', '2024-02-29 17:27:27', 'Entrada', '2024-02-29', 'filtración renal', 203),
(306, 'jisj830314', '2024-02-29 17:27:36', 'Salida', '2024-02-29', 'FARMACOLOGIA- HIPOMOTILIDAD', 202),
(307, 'iima800920', '2024-02-29 17:27:49', 'Salida', '2024-02-29', 'PICO PUBMED', 102),
(308, 'dims620805', '2024-02-29 17:50:22', 'Entrada', '2024-02-29', 'Repaso', 605),
(309, 'medg590324', '2024-02-29 17:51:00', 'Salida', '2024-02-29', 'repaso', 205),
(310, 'medg590324', '2024-02-29 17:51:57', 'Entrada', '2024-02-29', 'infecciones vias aereas', 805),
(311, 'hend830710', '2024-02-29 17:55:05', 'Entrada', '2024-02-29', 'extremidades', 107),
(312, 'caef620208', '2024-02-29 17:55:51', 'Salida', '2024-02-29', 'repaso', 107),
(313, 'jisj830314', '2024-02-29 18:04:14', 'Entrada', '2024-02-29', 'neumologia. neumonias virales', 602),
(314, 'buma811009', '2024-02-29 18:17:15', 'Salida', '2024-02-29', 'Revisión avances integrador', 104),
(315, 'caef620208', '2024-02-29 18:52:59', 'Entrada', '2024-02-29', 'repaso', 203),
(316, 'role730219', '2024-02-29 18:53:18', 'Salida', '2024-02-29', 'micosis oport', 201),
(317, 'role730219', '2024-02-29 18:53:42', 'Entrada', '2024-02-29', 'farma gastro', 205),
(318, 'repc760126', '2024-02-29 18:56:10', 'Salida', '2024-02-29', 'repaso', 105),
(319, 'repc760126', '2024-02-29 18:56:31', 'Entrada', '2024-02-29', 'repaso', 103),
(320, 'jumm790622', '2024-02-29 18:58:08', 'Salida', '2024-02-29', 'hs caso clinico', 202),
(321, 'mema491219', '2024-02-29 18:58:42', 'Salida', '2024-02-29', 'litiasis biliar', 103),
(322, 'dims620805', '2024-02-29 19:02:05', 'Salida', '2024-02-29', 'Repaso', 605),
(323, 'niha871204', '2024-02-29 19:03:21', 'Salida', '2024-02-29', 'Micotoxicosis y micetismo', 204),
(324, 'niha871204', '2024-02-29 19:04:12', 'Entrada', '2024-02-29', 'Micotoxicosis y micetismo', 202),
(325, 'autj840405', '2024-02-29 19:04:24', 'Salida', '2024-02-29', 'Laboratorio Urea y creatinina en suero', 106),
(326, 'autj840405', '2024-02-29 19:04:47', 'Entrada', '2024-02-29', 'Escalas', 203),
(327, 'gasn841106', '2024-02-29 19:08:05', 'Salida', '2024-02-29', 'filtración renal', 203),
(328, 'gasn841106', '2024-02-29 19:08:38', 'Entrada', '2024-02-29', 'filtración glomerular', 201),
(329, 'cabi880908', '2024-02-29 19:09:12', 'Salida', '2024-02-29', 'placenta', 102),
(330, 'cabi880908', '2024-02-29 19:09:33', 'Entrada', '2024-02-29', 'placenta', 106),
(331, 'jisj830314', '2024-02-29 19:36:45', 'Salida', '2024-02-29', 'neumologia. neumonias virales', 602),
(332, 'hend830710', '2024-02-29 19:53:44', 'Salida', '2024-02-29', 'extremidades', 107),
(333, 'caef620208', '2024-02-29 19:57:18', 'Salida', '2024-02-29', 'repaso', 203),
(334, 'caef620208', '2024-02-29 19:57:38', 'Entrada', '2024-02-29', 'repaso', 103),
(335, 'medg590324', '2024-02-29 19:58:07', 'Salida', '2024-02-29', 'infecciones vias aereas', 805),
(336, 'autj840405', '2024-02-29 19:59:46', 'Salida', '2024-02-29', 'Escalas', 203),
(337, 'eamm760103', '2024-02-29 20:02:19', 'Salida', '2024-02-29', 'irrigacion de extremidad superior y diseccion (anfiteatro)', 101),
(338, 'cabi880908', '2024-02-29 20:42:17', 'Salida', '2024-02-29', 'placenta', 106),
(339, 'niha871204', '2024-02-29 20:59:26', 'Salida', '2024-02-29', 'Micotoxicosis y micetismo', 202),
(340, 'niha871204', '2024-02-29 20:59:58', 'Entrada', '2024-02-29', 'Micotoxicosis y micetismo', 205),
(341, 'eamm760103', '2024-02-29 21:25:34', 'Entrada', '2024-02-29', 'diseccion extremidad superior', 107),
(342, 'role730219', '2024-02-29 21:40:28', 'Salida', '2024-02-29', 'farma gastro', 205),
(343, 'dupa840414', '2024-02-29 22:43:43', 'Entrada', '2024-02-29', 'derrame pericardico/repaso de taquiarritmias, primer parcial', 604),
(344, 'niha871204', '2024-02-29 22:54:56', 'Salida', '2024-02-29', 'Micotoxicosis y micetismo', 205),
(345, 'lume760114', '2024-03-01 13:00:38', 'Entrada', '2024-03-01', 'indicadores ern calidad', -1),
(346, 'gasn841106', '2024-03-01 13:00:54', 'Salida', '2024-03-01', 'filtración glomerular', 201),
(347, 'gasn841106', '2024-03-01 13:01:26', 'Entrada', '2024-03-01', 'Reabsorción tubular', 201),
(348, 'hend830710', '2024-03-01 13:01:58', 'Entrada', '2024-03-01', 'repaso 3parcial', 104),
(349, 'mema491219', '2024-03-01 13:02:40', 'Entrada', '2024-03-01', 'infarto', 101),
(350, 'caef620208', '2024-03-01 13:02:51', 'Salida', '2024-03-01', 'repaso', 103),
(351, 'caef620208', '2024-03-01 13:03:20', 'Entrada', '2024-03-01', 'repaso', 601),
(352, 'buma811009', '2024-03-01 13:08:27', 'Entrada', '2024-03-01', 'Revisión trabajo integrador', 105),
(353, 'gula751119', '2024-03-01 13:16:17', 'Entrada', '2024-03-01', 'REPASO', 205),
(354, 'jisj830314', '2024-03-01 13:32:34', 'Entrada', '2024-03-01', 'FARMACOLOGIA - DIARREAS', 202),
(355, 'eamm760103', '2024-03-01 13:57:24', 'Salida', '2024-03-01', 'diseccion extremidad superior', 107),
(356, 'eamm760103', '2024-03-01 13:58:21', 'Entrada', '2024-03-01', 'IRRIGACION DE EXTREMIDAD SUPERIOR', 107),
(357, 'seae840102', '2024-03-01 13:59:28', 'Entrada', '2024-03-01', 'Dermis y glándulas', 103),
(358, 'lume760114', '2024-03-01 14:03:13', 'Salida', '2024-03-01', 'indicadores ern calidad', -1),
(359, 'cabi880908', '2024-03-01 14:14:25', 'Entrada', '2024-03-01', 'Preeclampsia y Hemorragia', 803),
(360, 'jumm790622', '2024-03-01 14:19:46', 'Entrada', '2024-03-01', 'respuesta a microbios', 204),
(361, 'caef620208', '2024-03-01 14:26:25', 'Salida', '2024-03-01', 'repaso', 601),
(362, 'hend830710', '2024-03-01 14:57:00', 'Salida', '2024-03-01', 'repaso 3parcial', 104),
(363, 'hend830710', '2024-03-01 14:57:24', 'Entrada', '2024-03-01', 'REPASO 3 PARCIAL', 105),
(364, 'peba570905', '2024-03-01 15:01:47', 'Entrada', '2024-03-01', 'salud publica', 106),
(365, 'eamm760103', '2024-03-01 15:02:04', 'Salida', '2024-03-01', 'IRRIGACION DE EXTREMIDAD SUPERIOR', 107),
(366, 'eamm760103', '2024-03-01 15:02:56', 'Entrada', '2024-03-01', 'diseccion de extremidad superior (anfiteatro) e irrigacion de extremidad superior (aula)', 102),
(367, 'jisj830314', '2024-03-01 15:04:15', 'Salida', '2024-03-01', 'FARMACOLOGIA - DIARREAS', 202),
(368, 'jisj830314', '2024-03-01 15:04:38', 'Entrada', '2024-03-01', 'FARMACOLOGIA. CEFALOSPORINAS', 201),
(369, 'gasn841106', '2024-03-01 15:04:49', 'Salida', '2024-03-01', 'Reabsorción tubular', 201),
(370, 'gasn841106', '2024-03-01 15:05:15', 'Entrada', '2024-03-01', 'REABSORCION TUBULAR', 203),
(371, 'buma811009', '2024-03-01 15:08:11', 'Salida', '2024-03-01', 'Revisión trabajo integrador', 105),
(372, 'buma811009', '2024-03-01 15:08:42', 'Entrada', '2024-03-01', 'TRASTORNOS DEL ESATDO DE ANIMO', 602),
(373, 'gula751119', '2024-03-01 15:35:03', 'Salida', '2024-03-01', 'REPASO', 205),
(374, 'cabi880908', '2024-03-01 15:46:36', 'Salida', '2024-03-01', 'Preeclampsia y Hemorragia', 803),
(375, 'seae840102', '2024-03-01 15:59:35', 'Salida', '2024-03-01', 'Dermis y glándulas', 103),
(376, 'seae840102', '2024-03-01 16:00:03', 'Entrada', '2024-03-01', 'Glándulas y uña', 101),
(377, 'risr880409', '2024-03-01 16:00:34', 'Entrada', '2024-03-01', 'repaso', 204),
(378, 'jumm790622', '2024-03-01 16:01:58', 'Salida', '2024-03-01', 'respuesta a microbios', 204),
(379, 'role730219', '2024-03-01 16:08:07', 'Entrada', '2024-03-01', 'FARMA DIGESTIVO', 205),
(380, 'mema491219', '2024-03-01 16:10:45', 'Salida', '2024-03-01', 'infarto', 101),
(381, 'mema491219', '2024-03-01 16:11:11', 'Entrada', '2024-03-01', 'INFARTO', 103),
(382, 'samj891219', '2024-03-01 16:17:28', 'Entrada', '2024-03-01', 'Parto prematuro', 803),
(383, 'buma811009', '2024-03-01 16:47:11', 'Salida', '2024-03-01', 'TRASTORNOS DEL ESATDO DE ANIMO', 602),
(384, 'hend830710', '2024-03-01 16:48:53', 'Salida', '2024-03-01', 'REPASO 3 PARCIAL', 105),
(385, 'peba570905', '2024-03-01 16:49:40', 'Salida', '2024-03-01', 'salud publica', 106),
(386, 'peba570905', '2024-03-01 16:50:40', 'Entrada', '2024-03-01', 'Hipotesis', 106),
(387, 'peba570905', '2024-03-01 16:51:40', 'Salida', '2024-03-01', 'Hipotesis', 106),
(388, 'gasn841106', '2024-03-01 16:51:57', 'Salida', '2024-03-01', 'REABSORCION TUBULAR', 203),
(389, 'peiv570709', '2024-03-01 16:52:54', 'Entrada', '2024-03-01', 'curso de vida', 202),
(390, 'dims620805', '2024-03-01 16:54:12', 'Entrada', '2024-03-01', 'repaso', 201),
(391, 'jumm790622', '2024-03-01 17:01:25', 'Entrada', '2024-03-01', 'hs', 203),
(392, 'repc760126', '2024-03-01 17:05:11', 'Salida', '2024-03-01', 'repaso', 103),
(393, 'repc760126', '2024-03-01 17:05:35', 'Entrada', '2024-03-01', 'repaso', 105),
(394, 'samj891219', '2024-03-01 17:53:56', 'Salida', '2024-03-01', 'Parto prematuro', 803),
(395, 'samj891219', '2024-03-01 17:54:18', 'Entrada', '2024-03-01', 'Parto prematuro', 801),
(396, 'peba570905', '2024-03-01 17:55:07', 'Entrada', '2024-03-01', 'Hipotesis  cientofica', 104),
(397, 'risr880409', '2024-03-01 17:57:15', 'Salida', '2024-03-01', 'repaso', 204),
(398, 'eamm760103', '2024-03-01 17:58:08', 'Salida', '2024-03-01', 'diseccion de extremidad superior (anfiteatro) e irrigacion de extremidad superior (aula)', 102),
(399, 'eamm760103', '2024-03-01 17:58:30', 'Entrada', '2024-03-01', 'irrigacion de extremidad superior', 106),
(400, 'dims620805', '2024-03-01 17:59:39', 'Salida', '2024-03-01', 'repaso', 201),
(401, 'seae840102', '2024-03-01 18:02:15', 'Salida', '2024-03-01', 'Glándulas y uña', 101),
(402, 'seae840102', '2024-03-01 18:02:41', 'Entrada', '2024-03-01', 'Glándulas y uña', 102),
(403, 'jisj830314', '2024-03-01 18:35:56', 'Salida', '2024-03-01', 'FARMACOLOGIA. CEFALOSPORINAS', 201),
(404, 'jisj830314', '2024-03-01 18:37:07', 'Entrada', '2024-03-01', 'FARMACOLOGIA DIARREAS', 202),
(405, 'role730219', '2024-03-01 18:37:20', 'Salida', '2024-03-01', 'FARMA DIGESTIVO', 205),
(406, 'role730219', '2024-03-01 18:37:39', 'Entrada', '2024-03-01', 'TERAPEUTICA ANGINA', 603),
(407, 'mema491219', '2024-03-01 18:47:05', 'Salida', '2024-03-01', 'INFARTO', 103),
(408, 'dims620805', '2024-03-01 18:53:30', 'Entrada', '2024-03-01', 'repaso', 202),
(409, 'peiv570709', '2024-03-01 18:55:23', 'Salida', '2024-03-01', 'curso de vida', 202),
(410, 'peiv570709', '2024-03-01 18:56:04', 'Entrada', '2024-03-01', 'curso de vida', 204),
(411, 'jumm790622', '2024-03-01 19:03:50', 'Salida', '2024-03-01', 'hs', 203),
(412, 'iima800920', '2024-03-01 19:09:04', 'Entrada', '2024-03-01', 'pico pubmed', 103),
(413, 'repc760126', '2024-03-01 19:09:33', 'Salida', '2024-03-01', 'repaso', 105),
(414, 'cagl840213', '2024-03-01 19:16:25', 'Entrada', '2024-03-01', 'Sistema tegumentario', 107),
(415, 'cagl840213', '2024-03-01 19:16:33', 'Salida', '2024-03-01', 'Sistema tegumentario', 107),
(416, 'samj891219', '2024-03-01 19:46:37', 'Salida', '2024-03-01', 'Parto prematuro', 801),
(417, 'peba570905', '2024-03-01 19:49:52', 'Salida', '2024-03-01', 'Hipotesis  cientofica', 104),
(418, 'seae840102', '2024-03-01 19:50:44', 'Salida', '2024-03-01', 'Glándulas y uña', 102),
(419, 'role730219', '2024-03-01 19:57:20', 'Salida', '2024-03-01', 'TERAPEUTICA ANGINA', 603),
(420, 'role730219', '2024-03-01 19:57:40', 'Entrada', '2024-03-01', 'farma gastro', 203),
(421, 'dims620805', '2024-03-01 19:57:59', 'Salida', '2024-03-01', 'repaso', 202),
(422, 'peba570905', '2024-03-01 19:59:19', 'Entrada', '2024-03-01', 'Hipotesis cientifica', 102),
(423, 'eamm760103', '2024-03-01 20:06:28', 'Salida', '2024-03-01', 'irrigacion de extremidad superior', 106),
(424, 'peiv570709', '2024-03-01 20:45:50', 'Salida', '2024-03-01', 'curso de vida', 204),
(425, 'iima800920', '2024-03-01 20:55:08', 'Salida', '2024-03-01', 'pico pubmed', 103),
(426, 'role730219', '2024-03-01 21:40:53', 'Salida', '2024-03-01', 'farma gastro', 203),
(427, 'dims620805', '2024-03-01 21:43:40', 'Entrada', '2024-03-01', 'repaso', 604),
(428, 'peba570905', '2024-03-01 21:48:35', 'Salida', '2024-03-01', 'Hipotesis cientifica', 102),
(429, 'jisj830314', '2024-03-02 15:50:41', 'Salida', '2024-03-02', 'FARMACOLOGIA DIARREAS', 202),
(430, 'jisj830314', '2024-03-02 15:51:14', 'Entrada', '2024-03-02', 'farmacologia hipomotolidad', 202),
(431, 'jisj830314', '2024-03-02 15:51:20', 'Salida', '2024-03-02', 'farmacologia hipomotolidad', 202),
(432, 'buma811009', '2024-03-02 15:52:13', 'Entrada', '2024-03-02', 'trastorno por consumo de sustancias (Reposición)', 602),
(433, 'buma811009', '2024-03-02 15:52:23', 'Salida', '2024-03-02', 'trastorno por consumo de sustancias (Reposición)', 602),
(434, 'jisj830314', '2024-03-02 16:22:16', 'Entrada', '2024-03-02', 'NEUMOLOGIA- ESPIROMETRIA Y REP. DE NEUMONIAS VIRALES', 602),
(435, 'jisj830314', '2024-03-02 17:42:22', 'Salida', '2024-03-02', 'NEUMOLOGIA- ESPIROMETRIA Y REP. DE NEUMONIAS VIRALES', 602),
(436, 'jisj830314', '2024-03-02 18:16:24', 'Entrada', '2024-03-02', 'farmacologia terapeutica- icc', 604),
(437, 'folm630802', '2024-03-02 19:04:43', 'Entrada', '2024-03-02', 'Intoxicacion por solventes y metales pesados', 801),
(438, 'folm630802', '2024-03-02 19:04:50', 'Salida', '2024-03-02', 'Intoxicacion por solventes y metales pesados', 801),
(439, 'folm630802', '2024-03-02 19:05:56', 'Entrada', '2024-03-02', 'Intoxicacion por solventes y metales pesados', 802),
(440, 'folm630802', '2024-03-02 19:06:08', 'Salida', '2024-03-02', 'Intoxicacion por solventes y metales pesados', 802),
(441, 'folm630802', '2024-03-02 19:06:37', 'Entrada', '2024-03-02', 'Intoxicaicon por solventes y por metales pesados', 803),
(442, 'folm630802', '2024-03-02 19:06:46', 'Salida', '2024-03-02', 'Intoxicaicon por solventes y por metales pesados', 803),
(443, 'jisj830314', '2024-03-02 19:44:06', 'Salida', '2024-03-02', 'farmacologia terapeutica- icc', 604),
(444, 'micl550513', '2024-03-04 12:56:57', 'Entrada', '2024-03-04', 'Salud pública y la medicina científica', 107),
(445, 'caef620208', '2024-03-04 12:59:12', 'Entrada', '2024-03-04', 'cardio', 604),
(446, 'jisj830314', '2024-03-04 12:59:56', 'Entrada', '2024-03-04', 'bioquimica - obesidad', 102),
(447, 'aehg640517', '2024-03-04 13:06:16', 'Entrada', '2024-03-04', 'organizacion, liderazgo y calidad en la atención', 205),
(448, 'vijt830430', '2024-03-04 13:07:13', 'Entrada', '2024-03-04', 'nefrologiua', 202),
(449, 'niha871204', '2024-03-04 13:07:39', 'Entrada', '2024-03-04', 'Casos clinicos', 201),
(450, 'lume760114', '2024-03-04 13:08:09', 'Entrada', '2024-03-04', 'examen practico', 203),
(451, 'risr880409', '2024-03-04 13:31:45', 'Entrada', '2024-03-04', 'repaso', 602),
(452, 'teti771011', '2024-03-04 13:46:13', 'Entrada', '2024-03-04', 'ruptura de membranas', 802),
(453, 'eamm760103', '2024-03-04 13:46:59', 'Entrada', '2024-03-04', 'repaso extremidad superior', 101),
(454, 'seae840102', '2024-03-04 14:12:53', 'Entrada', '2024-03-04', 'examen piel', 103),
(455, 'caef620208', '2024-03-04 14:49:47', 'Salida', '2024-03-04', 'cardio', 604),
(456, 'seae840102', '2024-03-04 14:52:33', 'Salida', '2024-03-04', 'examen piel', 103),
(457, 'micl550513', '2024-03-04 14:52:49', 'Salida', '2024-03-04', 'Salud pública y la medicina científica', 107),
(458, 'micl550513', '2024-03-04 14:53:48', 'Entrada', '2024-03-04', 'Repaso APS', 105),
(459, 'lume760114', '2024-03-04 14:54:13', 'Salida', '2024-03-04', 'examen practico', 203),
(460, 'lume760114', '2024-03-04 14:54:41', 'Entrada', '2024-03-04', 'examen practico', 202),
(461, 'aehg640517', '2024-03-04 14:57:53', 'Salida', '2024-03-04', 'organizacion, liderazgo y calidad en la atención', 205),
(462, 'niha871204', '2024-03-04 15:00:53', 'Salida', '2024-03-04', 'Casos clinicos', 201),
(463, 'niha871204', '2024-03-04 15:01:21', 'Entrada', '2024-03-04', 'Casos clinicos', 205),
(464, 'vijt830430', '2024-03-04 15:01:42', 'Salida', '2024-03-04', 'nefrologiua', 202),
(465, 'seae840102', '2024-03-04 15:02:23', 'Entrada', '2024-03-04', 'Examen Piel/repaso', 102),
(466, 'risr880409', '2024-03-04 15:03:47', 'Salida', '2024-03-04', 'repaso', 602),
(467, 'risr880409', '2024-03-04 15:04:07', 'Entrada', '2024-03-04', 'repaso', 204),
(468, 'autj840405', '2024-03-04 15:05:39', 'Entrada', '2024-03-04', 'Escalas', 203),
(469, 'jisj830314', '2024-03-04 15:06:21', 'Salida', '2024-03-04', 'bioquimica - obesidad', 102),
(470, 'jisj830314', '2024-03-04 15:07:24', 'Entrada', '2024-03-04', 'quimica obesidad', 104),
(471, 'jumm790622', '2024-03-04 15:07:59', 'Entrada', '2024-03-04', 'examen, escalas', 201),
(472, 'buma811009', '2024-03-04 15:09:13', 'Entrada', '2024-03-04', 'Entrega y firma de escalas', 103106),
(473, 'teti771011', '2024-03-04 15:43:33', 'Salida', '2024-03-04', 'ruptura de membranas', 802),
(474, 'aall860913', '2024-03-04 15:44:40', 'Entrada', '2024-03-04', 'Bioética: Personalismo', 802),
(475, 'bala860520', '2024-03-04 15:49:54', 'Entrada', '2024-03-04', 'oido', 601),
(476, 'eamm760103', '2024-03-04 16:02:06', 'Salida', '2024-03-04', 'repaso extremidad superior', 101),
(477, 'eamm760103', '2024-03-04 16:02:36', 'Entrada', '2024-03-04', 'repaso irrigacion extremidades superiores', 107),
(478, 'samj891219', '2024-03-04 16:12:29', 'Entrada', '2024-03-04', 'Preeclampsia', 803),
(479, 'lume760114', '2024-03-04 16:23:28', 'Salida', '2024-03-04', 'examen practico', 202),
(480, 'buma811009', '2024-03-04 16:39:35', 'Salida', '2024-03-04', 'Entrega y firma de escalas', 103106),
(481, 'seae840102', '2024-03-04 16:42:02', 'Salida', '2024-03-04', 'Examen Piel/repaso', 102),
(482, 'buma811009', '2024-03-04 16:55:39', 'Entrada', '2024-03-04', 'revisión integrador / firma escalas', 104107),
(483, 'vijt830430', '2024-03-04 16:58:06', 'Entrada', '2024-03-04', 'nefrologia', 204),
(484, 'risr880409', '2024-03-04 17:01:06', 'Salida', '2024-03-04', 'repaso', 204),
(485, 'autj840405', '2024-03-04 17:01:34', 'Salida', '2024-03-04', 'Escalas', 203),
(486, 'autj840405', '2024-03-04 17:02:05', 'Entrada', '2024-03-04', 'Repaso Carbohidratos', 105),
(487, 'niha871204', '2024-03-04 17:02:17', 'Salida', '2024-03-04', 'Casos clinicos', 205),
(488, 'mema491219', '2024-03-04 17:02:53', 'Entrada', '2024-03-04', 'lipólisis', 101),
(489, 'iima800920', '2024-03-04 17:04:13', 'Entrada', '2024-03-04', 'pubmed', 106),
(490, 'jumm790622', '2024-03-04 17:04:27', 'Salida', '2024-03-04', 'examen, escalas', 201),
(491, 'jumm790622', '2024-03-04 17:05:11', 'Entrada', '2024-03-04', 'examen', 205),
(492, 'eamm760103', '2024-03-04 17:05:22', 'Salida', '2024-03-04', 'repaso irrigacion extremidades superiores', 107),
(493, 'eamm760103', '2024-03-04 17:05:47', 'Entrada', '2024-03-04', 'repaso extremidades superiores', 102),
(494, 'micl550513', '2024-03-04 17:06:08', 'Salida', '2024-03-04', 'Repaso APS', 105),
(495, 'micl550513', '2024-03-04 17:07:04', 'Entrada', '2024-03-04', 'Repaso Unidad 3 Determinantes y factores de riesgo', 203),
(496, 'jisj830314', '2024-03-04 17:09:48', 'Salida', '2024-03-04', 'quimica obesidad', 104),
(497, 'jisj830314', '2024-03-04 17:11:10', 'Entrada', '2024-03-04', 'FARMACOLGIA ESCALAS DE 3ER EXAMEN', 201),
(498, 'aall860913', '2024-03-04 17:33:09', 'Salida', '2024-03-04', 'Bioética: Personalismo', 802),
(499, 'bala860520', '2024-03-04 17:54:42', 'Salida', '2024-03-04', 'oido', 601),
(500, 'bala860520', '2024-03-04 17:55:24', 'Entrada', '2024-03-04', 'oido', 603),
(501, 'samj891219', '2024-03-04 17:58:14', 'Salida', '2024-03-04', 'Preeclampsia', 803),
(502, 'samj891219', '2024-03-04 17:58:51', 'Entrada', '2024-03-04', 'Preeclampsia', 801),
(503, 'cabi880908', '2024-03-04 18:15:05', 'Entrada', '2024-03-04', 'placenta', 103),
(504, 'buma811009', '2024-03-04 18:46:32', 'Salida', '2024-03-04', 'revisión integrador / firma escalas', 104107),
(505, 'buma811009', '2024-03-04 18:47:06', 'Entrada', '2024-03-04', 'firma de escala (Reposición)', 102),
(506, 'autj840405', '2024-03-04 18:50:08', 'Salida', '2024-03-04', 'Repaso Carbohidratos', 105),
(507, 'autj840405', '2024-03-04 18:51:50', 'Entrada', '2024-03-04', 'Repaso de Carbohidratos', 106),
(508, 'mema491219', '2024-03-04 18:52:35', 'Salida', '2024-03-04', 'lipólisis', 101),
(509, 'micl550513', '2024-03-04 18:52:57', 'Salida', '2024-03-04', 'Repaso Unidad 3 Determinantes y factores de riesgo', 203),
(510, 'eifg551208', '2024-03-04 18:58:46', 'Entrada', '2024-03-04', 'Cx glucemico y apoyo familiar', 105),
(511, 'rava891121', '2024-03-04 19:00:10', 'Entrada', '2024-03-04', 'Repaso carbohidratos', 107),
(512, 'eamm760103', '2024-03-04 19:01:09', 'Salida', '2024-03-04', 'repaso extremidades superiores', 102),
(513, 'eamm760103', '2024-03-04 19:01:33', 'Entrada', '2024-03-04', 'repaso irrigacion extremidad superior', 104),
(514, 'buma811009', '2024-03-04 19:02:06', 'Salida', '2024-03-04', 'firma de escala (Reposición)', 102),
(515, 'niha871204', '2024-03-04 19:03:25', 'Entrada', '2024-03-04', 'Casos clinicos', 203),
(516, 'vijt830430', '2024-03-04 19:03:42', 'Salida', '2024-03-04', 'nefrologia', 204),
(517, 'jisj830314', '2024-03-04 19:04:18', 'Salida', '2024-03-04', 'FARMACOLGIA ESCALAS DE 3ER EXAMEN', 201),
(518, 'role730219', '2024-03-04 19:05:45', 'Entrada', '2024-03-04', 'micosis oportunistas', 202),
(519, 'aehg640517', '2024-03-04 19:06:57', 'Entrada', '2024-03-04', 'Organización y Liderazgo en la atención mé3dica', 205),
(520, 'jumm790622', '2024-03-04 19:16:47', 'Salida', '2024-03-04', 'examen', 205),
(521, 'iima800920', '2024-03-04 19:29:33', 'Salida', '2024-03-04', 'pubmed', 106),
(522, 'bala860520', '2024-03-04 19:33:15', 'Salida', '2024-03-04', 'oido', 603),
(523, 'samj891219', '2024-03-04 19:47:54', 'Salida', '2024-03-04', 'Preeclampsia', 801),
(524, 'cabi880908', '2024-03-04 20:01:12', 'Salida', '2024-03-04', 'placenta', 103),
(525, 'cabi880908', '2024-03-04 20:01:43', 'Entrada', '2024-03-04', 'Exploración ginecológica y mamaria', 801),
(526, 'lume760114', '2024-03-04 20:04:31', 'Entrada', '2024-03-04', 'indicadores', 1),
(527, 'eamm760103', '2024-03-04 20:19:12', 'Salida', '2024-03-04', 'repaso irrigacion extremidad superior', 104),
(528, 'iima800920', '2024-03-04 20:22:46', 'Entrada', '2024-03-04', 'Simuladores', 104),
(529, 'lume760114', '2024-03-04 20:28:33', 'Salida', '2024-03-04', 'indicadores', 1),
(530, 'rava891121', '2024-03-04 20:54:31', 'Salida', '2024-03-04', 'Repaso carbohidratos', 107),
(531, 'aehg640517', '2024-03-04 21:00:27', 'Salida', '2024-03-04', 'Organización y Liderazgo en la atención mé3dica', 205),
(532, 'niha871204', '2024-03-04 21:01:08', 'Salida', '2024-03-04', 'Casos clinicos', 203),
(533, 'role730219', '2024-03-04 21:05:04', 'Salida', '2024-03-04', 'micosis oportunistas', 202);
INSERT INTO `asistencia` (`idasistencia`, `codigo_persona`, `fecha_hora`, `tipo`, `fecha`, `Tema`, `Grupo`) VALUES
(534, 'role730219', '2024-03-04 21:05:30', 'Entrada', '2024-03-04', 'repáso examen', 203),
(535, 'eifg551208', '2024-03-04 21:05:58', 'Salida', '2024-03-04', 'Cx glucemico y apoyo familiar', 105),
(536, 'eifg551208', '2024-03-04 21:06:45', 'Entrada', '2024-03-04', 'cx nglicemico', 105),
(537, 'cabi880908', '2024-03-04 21:42:04', 'Salida', '2024-03-04', 'Exploración ginecológica y mamaria', 801),
(538, 'iima800920', '2024-03-04 22:33:54', 'Salida', '2024-03-04', 'Simuladores', 104),
(539, 'dupa840414', '2024-03-04 22:34:15', 'Salida', '2024-03-04', 'derrame pericardico/repaso de taquiarritmias, primer parcial', 604),
(540, 'dupa840414', '2024-03-04 22:34:50', 'Entrada', '2024-03-04', 'insuficiencia cardiaca', 601),
(541, 'remm851123', '2024-03-04 22:35:41', 'Entrada', '2024-03-04', 'SISTEMA DIGESTIVO, I', 106),
(542, 'dupa840414', '2024-03-04 22:38:57', 'Salida', '2024-03-04', 'insuficiencia cardiaca', 601),
(543, 'dupa840414', '2024-03-04 22:39:32', 'Entrada', '2024-03-04', 'insuficiencia cardiaca cronica', 601),
(544, 'micl550513', '2024-03-05 12:56:10', 'Entrada', '2024-03-05', 'Escalas', 101),
(545, 'rava891121', '2024-03-05 12:59:53', 'Entrada', '2024-03-05', 'Repaso general', 106),
(546, 'vijt830430', '2024-03-05 13:03:55', 'Entrada', '2024-03-05', 'nefrologia', 204),
(547, 'lume760114', '2024-03-05 13:05:33', 'Entrada', '2024-03-05', 'examen preactico', 1),
(548, 'risr880409', '2024-03-05 13:29:31', 'Entrada', '2024-03-05', 'repaso', 204),
(549, 'risr880409', '2024-03-05 13:30:03', 'Salida', '2024-03-05', 'repaso', 204),
(550, 'risr880409', '2024-03-05 13:30:24', 'Entrada', '2024-03-05', 'repaso', 602),
(551, 'cabi880908', '2024-03-05 13:31:16', 'Entrada', '2024-03-05', 'placenta', 102),
(552, 'jisj830314', '2024-03-05 13:35:45', 'Entrada', '2024-03-05', 'bioquimica lipolisis', 104),
(553, 'teti771011', '2024-03-05 13:56:46', 'Entrada', '2024-03-05', 'diabetes gestacional y rciu', 802),
(554, 'eamm760103', '2024-03-05 13:57:53', 'Entrada', '2024-03-05', 'escalas', 107),
(555, 'seae840102', '2024-03-05 14:16:15', 'Entrada', '2024-03-05', 'examen Piel', 105),
(556, 'lume760114', '2024-03-05 14:37:18', 'Salida', '2024-03-05', 'examen preactico', 1),
(557, 'cabi880908', '2024-03-05 14:50:06', 'Salida', '2024-03-05', 'placenta', 102),
(558, 'cabi880908', '2024-03-05 14:50:27', 'Entrada', '2024-03-05', 'placenta', 106),
(559, 'seae840102', '2024-03-05 14:55:24', 'Salida', '2024-03-05', 'examen Piel', 105),
(560, 'seae840102', '2024-03-05 14:57:39', 'Entrada', '2024-03-05', 'Repaso/ Examen Anatomía', 103),
(561, 'eamm760103', '2024-03-05 15:00:48', 'Salida', '2024-03-05', 'escalas', 107),
(562, 'eamm760103', '2024-03-05 15:01:04', 'Entrada', '2024-03-05', 'escalas y examen', 104),
(563, 'risr880409', '2024-03-05 15:01:39', 'Salida', '2024-03-05', 'repaso', 602),
(564, 'risr880409', '2024-03-05 15:02:13', 'Entrada', '2024-03-05', 'examen cardio t farma cobntinuidasd repaso', 204),
(565, 'jisj830314', '2024-03-05 15:03:36', 'Salida', '2024-03-05', 'bioquimica lipolisis', 104),
(566, 'jisj830314', '2024-03-05 15:04:00', 'Entrada', '2024-03-05', 'bqm - lipolisis', 104),
(567, 'autj840405', '2024-03-05 15:04:29', 'Salida', '2024-03-05', 'Repaso de Carbohidratos', 106),
(568, 'buma811009', '2024-03-05 15:05:06', 'Entrada', '2024-03-05', 'Firma de escalas', 101102),
(569, 'micl550513', '2024-03-05 15:06:28', 'Salida', '2024-03-05', 'Escalas', 101),
(570, 'rava891121', '2024-03-05 15:07:02', 'Salida', '2024-03-05', 'Repaso general', 106),
(571, 'vijt830430', '2024-03-05 15:08:08', 'Salida', '2024-03-05', 'nefrologia', 204),
(572, 'vijt830430', '2024-03-05 15:08:31', 'Entrada', '2024-03-05', 'nefrologia', 204),
(573, 'autj840405', '2024-03-05 15:09:27', 'Entrada', '2024-03-05', 'Escalas', 203),
(574, 'role730219', '2024-03-05 15:11:01', 'Salida', '2024-03-05', 'repáso examen', 203),
(575, 'role730219', '2024-03-05 15:11:31', 'Entrada', '2024-03-05', 'revision', 205),
(576, 'caef620208', '2024-03-05 15:22:41', 'Entrada', '2024-03-05', 'tarde porque me hice unos estudios , avise', 105),
(577, 'teti771011', '2024-03-05 15:55:23', 'Salida', '2024-03-05', 'diabetes gestacional y rciu', 802),
(578, 'caef620208', '2024-03-05 15:58:30', 'Salida', '2024-03-05', 'tarde porque me hice unos estudios , avise', 105),
(579, 'repc760126', '2024-03-05 16:01:01', 'Entrada', '2024-03-05', 'examen', 105),
(580, 'jagy800714', '2024-03-05 16:01:56', 'Entrada', '2024-03-05', 'asma', 802),
(581, 'medg590324', '2024-03-05 16:07:14', 'Entrada', '2024-03-05', 'examen', 205),
(582, 'role730219', '2024-03-05 16:10:08', 'Salida', '2024-03-05', 'revision', 205),
(583, 'seae840102', '2024-03-05 16:20:40', 'Salida', '2024-03-05', 'Repaso/ Examen Anatomía', 103),
(584, 'buma811009', '2024-03-05 16:24:43', 'Salida', '2024-03-05', 'Firma de escalas', 101102),
(585, 'buma811009', '2024-03-05 16:25:07', 'Entrada', '2024-03-05', 'Examen depertamental', 107),
(586, 'civv810404', '2024-03-05 16:31:07', 'Entrada', '2024-03-05', 'examen cardiologia', 603),
(587, 'civv810404', '2024-03-05 16:31:15', 'Salida', '2024-03-05', 'examen cardiologia', 603),
(588, 'caef620208', '2024-03-05 16:55:40', 'Entrada', '2024-03-05', 'repaso', 104),
(589, 'autj840405', '2024-03-05 16:56:53', 'Salida', '2024-03-05', 'Escalas', 203),
(590, 'autj840405', '2024-03-05 16:57:32', 'Entrada', '2024-03-05', 'Examen parcial', 105),
(591, 'mema491219', '2024-03-05 17:04:56', 'Entrada', '2024-03-05', 'lipólisis', 103),
(592, 'eamm760103', '2024-03-05 17:05:06', 'Salida', '2024-03-05', 'escalas y examen', 104),
(593, 'eamm760103', '2024-03-05 17:05:33', 'Entrada', '2024-03-05', 'examen y escalas', 106),
(594, 'jumm790622', '2024-03-05 17:06:11', 'Entrada', '2024-03-05', 'examen departamental', 202),
(595, 'cabi880908', '2024-03-05 17:07:08', 'Salida', '2024-03-05', 'placenta', 106),
(596, 'cabi880908', '2024-03-05 17:07:28', 'Entrada', '2024-03-05', 'placenta', 101),
(597, 'jisj830314', '2024-03-05 17:07:43', 'Salida', '2024-03-05', 'bqm - lipolisis', 104),
(598, 'jisj830314', '2024-03-05 17:08:17', 'Entrada', '2024-03-05', 'farmacologia examen', 201),
(599, 'vijt830430', '2024-03-05 17:09:10', 'Salida', '2024-03-05', 'nefrologia', 204),
(600, 'role730219', '2024-03-05 17:09:57', 'Entrada', '2024-03-05', 'micosis opor', 201),
(601, 'risr880409', '2024-03-05 17:12:48', 'Salida', '2024-03-05', 'examen cardio t farma cobntinuidasd repaso', 204),
(602, 'gasn841106', '2024-03-05 17:18:50', 'Entrada', '2024-03-05', 'Reabsorción tubular', 203),
(603, 'caef620208', '2024-03-05 17:54:24', 'Salida', '2024-03-05', 'repaso', 104),
(604, 'caef620208', '2024-03-05 17:54:58', 'Entrada', '2024-03-05', 'repaso', 204),
(605, 'medg590324', '2024-03-05 17:57:18', 'Salida', '2024-03-05', 'examen', 205),
(606, 'medg590324', '2024-03-05 17:57:56', 'Entrada', '2024-03-05', 'Infecciones respiratorias', 803),
(607, 'jagy800714', '2024-03-05 18:02:09', 'Salida', '2024-03-05', 'asma', 802),
(608, 'buma811009', '2024-03-05 18:09:51', 'Salida', '2024-03-05', 'Examen depertamental', 107),
(609, 'buma811009', '2024-03-05 18:10:07', 'Entrada', '2024-03-05', 'entrega escalas', 104),
(610, 'zeaj581231', '2024-03-05 18:46:12', 'Entrada', '2024-03-05', 'rinitis alérgica, asma, y reflujo gastresofágico', 801),
(611, 'peiv570709', '2024-03-05 18:50:44', 'Entrada', '2024-03-05', 'ciclo de vida', 202),
(612, 'jumm790622', '2024-03-05 18:52:40', 'Salida', '2024-03-05', 'examen departamental', 202),
(613, 'caef620208', '2024-03-05 18:56:16', 'Salida', '2024-03-05', 'repaso', 204),
(614, 'cabi880908', '2024-03-05 18:57:33', 'Salida', '2024-03-05', 'placenta', 101),
(615, 'rava891121', '2024-03-05 18:57:58', 'Entrada', '2024-03-05', 'REPASO DE LIPIDOS', 107),
(616, 'role730219', '2024-03-05 19:00:59', 'Salida', '2024-03-05', 'micosis opor', 201),
(617, 'role730219', '2024-03-05 19:01:18', 'Entrada', '2024-03-05', 'revision farma', 203),
(618, 'buma811009', '2024-03-05 19:03:09', 'Salida', '2024-03-05', 'entrega escalas', 104),
(619, 'autj840405', '2024-03-05 19:03:23', 'Salida', '2024-03-05', 'Examen parcial', 105),
(620, 'autj840405', '2024-03-05 19:03:42', 'Entrada', '2024-03-05', 'Repaso lipidos', 106),
(621, 'jisj830314', '2024-03-05 19:04:09', 'Salida', '2024-03-05', 'farmacologia examen', 201),
(622, 'mema491219', '2024-03-05 19:06:38', 'Salida', '2024-03-05', 'lipólisis', 103),
(623, 'eamm760103', '2024-03-05 19:10:40', 'Salida', '2024-03-05', 'examen y escalas', 106),
(624, 'eamm760103', '2024-03-05 19:10:56', 'Entrada', '2024-03-05', 'escalas', 102),
(625, 'repc760126', '2024-03-05 19:12:40', 'Salida', '2024-03-05', 'examen', 105),
(626, 'repc760126', '2024-03-05 19:13:01', 'Entrada', '2024-03-05', 'revision', 103),
(627, 'gasn841106', '2024-03-05 19:21:27', 'Salida', '2024-03-05', 'Reabsorción tubular', 203),
(628, 'gasn841106', '2024-03-05 19:21:58', 'Entrada', '2024-03-05', 'reabsorcion tubular', 201),
(629, 'saja910222', '2024-03-05 19:26:31', 'Entrada', '2024-03-05', 'Nada', 0),
(630, 'dims620805', '2024-03-05 19:47:40', 'Salida', '2024-03-05', 'repaso', 604),
(631, 'dims620805', '2024-03-05 19:48:22', 'Entrada', '2024-03-05', 'repaso', 601),
(632, 'medg590324', '2024-03-05 19:51:41', 'Salida', '2024-03-05', 'Infecciones respiratorias', 803),
(633, 'caef620208', '2024-03-05 19:55:24', 'Entrada', '2024-03-05', 'repaso', 102),
(634, 'eamm760103', '2024-03-05 19:56:10', 'Salida', '2024-03-05', 'escalas', 102),
(635, 'peiv570709', '2024-03-05 20:44:27', 'Salida', '2024-03-05', 'ciclo de vida', 202),
(636, 'caef620208', '2024-03-05 20:44:43', 'Salida', '2024-03-05', 'repaso', 102),
(637, 'autj840405', '2024-03-05 20:46:00', 'Salida', '2024-03-05', 'Repaso lipidos', 106),
(638, 'gasn841106', '2024-03-05 20:50:39', 'Salida', '2024-03-05', 'reabsorcion tubular', 201),
(639, 'zeaj581231', '2024-03-05 20:56:30', 'Salida', '2024-03-05', 'rinitis alérgica, asma, y reflujo gastresofágico', 801),
(640, 'iima800920', '2024-03-05 21:05:10', 'Entrada', '2024-03-05', 'simulación', 105),
(641, 'role730219', '2024-03-05 21:07:11', 'Salida', '2024-03-05', 'revision farma', 203),
(642, 'remm851123', '2024-03-05 21:19:18', 'Salida', '2024-03-05', 'SISTEMA DIGESTIVO, I', 106),
(643, 'remm851123', '2024-03-05 21:19:55', 'Entrada', '2024-03-05', 'Sistema digestivo I', 104),
(644, 'dims620805', '2024-03-05 21:28:44', 'Salida', '2024-03-05', 'repaso', 601),
(645, 'rava891121', '2024-03-05 21:56:56', 'Salida', '2024-03-05', 'REPASO DE LIPIDOS', 107),
(646, 'dupa840414', '2024-03-05 22:41:47', 'Salida', '2024-03-05', 'insuficiencia cardiaca cronica', 601),
(647, 'dupa840414', '2024-03-05 22:42:16', 'Entrada', '2024-03-05', 'insuficiencia cardiaca cronica', 604),
(648, 'rava891121', '2024-03-06 12:59:39', 'Entrada', '2024-03-06', 'Entrega de rubricas. Repaso general', 107),
(649, 'vijt830430', '2024-03-06 13:01:59', 'Entrada', '2024-03-06', 'nefrologia', 204),
(650, 'peiv570709', '2024-03-06 13:02:34', 'Entrada', '2024-03-06', 'ciclo de vida', 205),
(651, 'buma811009', '2024-03-06 13:08:26', 'Entrada', '2024-03-06', 'entrega de escalas', 105),
(652, 'repc760126', '2024-03-06 13:08:42', 'Salida', '2024-03-06', 'revision', 103),
(653, 'repc760126', '2024-03-06 13:09:10', 'Entrada', '2024-03-06', 'revision', 103),
(654, 'lume760114', '2024-03-06 13:11:48', 'Entrada', '2024-03-06', 'exmane practico', 2),
(655, 'niha871204', '2024-03-06 13:12:46', 'Entrada', '2024-03-06', 'revisión de escala', 201),
(656, 'seae840102', '2024-03-06 13:15:26', 'Entrada', '2024-03-06', 'examen piel/repaso', 101),
(657, 'jisj830314', '2024-03-06 13:42:25', 'Entrada', '2024-03-06', 'bqm examen  tematico', 102),
(658, 'eamm760103', '2024-03-06 14:00:02', 'Entrada', '2024-03-06', 'revision de examen', 104),
(659, 'lume760114', '2024-03-06 14:39:42', 'Salida', '2024-03-06', 'exmane practico', 2),
(660, 'lume760114', '2024-03-06 14:40:19', 'Entrada', '2024-03-06', 'examen practico', 1),
(661, 'rava891121', '2024-03-06 14:40:33', 'Salida', '2024-03-06', 'Entrega de rubricas. Repaso general', 107),
(662, 'repc760126', '2024-03-06 14:50:19', 'Salida', '2024-03-06', 'revision', 103),
(663, 'buma811009', '2024-03-06 14:51:27', 'Salida', '2024-03-06', 'entrega de escalas', 105),
(664, 'buma811009', '2024-03-06 14:52:04', 'Entrada', '2024-03-06', 'Repaso 5 y 6 unidad', 101103),
(665, 'peiv570709', '2024-03-06 14:58:09', 'Salida', '2024-03-06', 'ciclo de vida', 205),
(666, 'eamm760103', '2024-03-06 15:00:34', 'Salida', '2024-03-06', 'revision de examen', 104),
(667, 'eamm760103', '2024-03-06 15:00:53', 'Entrada', '2024-03-06', 'revision examen', 106),
(668, 'seae840102', '2024-03-06 15:02:32', 'Salida', '2024-03-06', 'examen piel/repaso', 101),
(669, 'seae840102', '2024-03-06 15:03:06', 'Entrada', '2024-03-06', 'Repaso/Examen IBC', 105),
(670, 'niha871204', '2024-03-06 15:04:46', 'Salida', '2024-03-06', 'revisión de escala', 201),
(671, 'vijt830430', '2024-03-06 15:05:54', 'Salida', '2024-03-06', 'nefrologia', 204),
(672, 'vijt830430', '2024-03-06 15:06:14', 'Entrada', '2024-03-06', 'nefrologia', 202),
(673, 'role730219', '2024-03-06 15:07:11', 'Entrada', '2024-03-06', 'escalas examen', 205),
(674, 'hend830710', '2024-03-06 15:11:08', 'Entrada', '2024-03-06', 'repaso placnta', 107),
(675, 'civv810404', '2024-03-06 15:53:54', 'Entrada', '2024-03-06', 'repaso teorico', 603),
(676, 'civv810404', '2024-03-06 15:54:23', 'Salida', '2024-03-06', 'repaso teorico', 603),
(677, 'samj891219', '2024-03-06 16:13:48', 'Entrada', '2024-03-06', 'FIRMA DE ESCALAS', 803),
(678, 'jumm790622', '2024-03-06 16:29:16', 'Entrada', '2024-03-06', 'escalas', 204),
(679, 'lume760114', '2024-03-06 16:30:26', 'Salida', '2024-03-06', 'examen practico', 1),
(680, 'seae840102', '2024-03-06 16:37:58', 'Salida', '2024-03-06', 'Repaso/Examen IBC', 105),
(681, 'jisj830314', '2024-03-06 16:47:35', 'Salida', '2024-03-06', 'bqm examen  tematico', 102),
(682, 'jisj830314', '2024-03-06 16:48:02', 'Entrada', '2024-03-06', 'BQM - EXAMEN TEMATICO. ESCALAS', 104),
(683, 'role730219', '2024-03-06 16:57:53', 'Salida', '2024-03-06', 'escalas examen', 205),
(684, 'role730219', '2024-03-06 16:58:15', 'Entrada', '2024-03-06', 'EXAMEN', 202),
(685, 'buma811009', '2024-03-06 17:00:13', 'Salida', '2024-03-06', 'Repaso 5 y 6 unidad', 101103),
(686, 'buma811009', '2024-03-06 17:00:40', 'Entrada', '2024-03-06', 'REPASO UNIDAD 5 Y 6', 102106),
(687, 'hend830710', '2024-03-06 17:02:36', 'Salida', '2024-03-06', 'repaso placnta', 107),
(688, 'hend830710', '2024-03-06 17:03:02', 'Entrada', '2024-03-06', 'REPASO PLACNTA', 105),
(689, 'mema491219', '2024-03-06 17:03:49', 'Entrada', '2024-03-06', 'CUERPOS CETÓNICOS', 101),
(690, 'jagy800714', '2024-03-06 17:04:17', 'Entrada', '2024-03-06', 'TRAMITESD', 802),
(691, 'niha871204', '2024-03-06 17:05:12', 'Entrada', '2024-03-06', 'Revisión escála', 203),
(692, 'vijt830430', '2024-03-06 17:05:28', 'Salida', '2024-03-06', 'nefrologia', 202),
(693, 'eamm760103', '2024-03-06 17:06:56', 'Salida', '2024-03-06', 'revision examen', 106),
(694, 'jumm790622', '2024-03-06 17:08:07', 'Salida', '2024-03-06', 'escalas', 204),
(695, 'jumm790622', '2024-03-06 17:08:55', 'Entrada', '2024-03-06', 'departamental', 204),
(696, 'gasn841106', '2024-03-06 17:20:11', 'Entrada', '2024-03-06', 'Reabsorción tubular', 201),
(697, 'medg590324', '2024-03-06 17:42:38', 'Entrada', '2024-03-06', 'infecciones respiratorias', 803),
(698, 'autj840405', '2024-03-06 17:49:07', 'Entrada', '2024-03-06', 'Escalas', 204),
(699, 'jumm790622', '2024-03-06 17:57:58', 'Salida', '2024-03-06', 'departamental', 204),
(700, 'jumm790622', '2024-03-06 17:58:23', 'Entrada', '2024-03-06', 'repaso', 205),
(701, 'jagy800714', '2024-03-06 18:00:59', 'Salida', '2024-03-06', 'TRAMITESD', 802),
(702, 'jisj830314', '2024-03-06 18:03:00', 'Salida', '2024-03-06', 'BQM - EXAMEN TEMATICO. ESCALAS', 104),
(703, 'samj891219', '2024-03-06 18:03:40', 'Salida', '2024-03-06', 'FIRMA DE ESCALAS', 803),
(704, 'samj891219', '2024-03-06 18:03:59', 'Entrada', '2024-03-06', 'ESCALAS', 801),
(705, 'meld560915', '2024-03-06 18:04:38', 'Salida', '2024-03-06', 'trombosis', 602),
(706, 'meld560915', '2024-03-06 18:05:13', 'Entrada', '2024-03-06', 'LEUCEMIAS', 602),
(707, 'rosm820510', '2024-03-06 18:18:26', 'Entrada', '2024-03-06', 'Insuficiencia cardiaca farmacologia', 601),
(708, 'buma811009', '2024-03-06 18:47:29', 'Salida', '2024-03-06', 'REPASO UNIDAD 5 Y 6', 102106),
(709, 'gasn841106', '2024-03-06 19:00:18', 'Salida', '2024-03-06', 'Reabsorción tubular', 201),
(710, 'gasn841106', '2024-03-06 19:00:41', 'Entrada', '2024-03-06', 'Reabsorcion tubular', 203),
(711, 'mema491219', '2024-03-06 19:01:13', 'Salida', '2024-03-06', 'CUERPOS CETÓNICOS', 101),
(712, 'eamm760103', '2024-03-06 19:01:45', 'Entrada', '2024-03-06', 'revision de examen', 101),
(713, 'hend830710', '2024-03-06 19:02:02', 'Salida', '2024-03-06', 'REPASO PLACNTA', 105),
(714, 'hend830710', '2024-03-06 19:02:25', 'Entrada', '2024-03-06', 'repaso placnta', 104),
(715, 'niha871204', '2024-03-06 19:05:50', 'Salida', '2024-03-06', 'Revisión escála', 203),
(716, 'niha871204', '2024-03-06 19:06:28', 'Entrada', '2024-03-06', 'Casos clinicos', 202),
(717, 'role730219', '2024-03-06 19:08:32', 'Salida', '2024-03-06', 'EXAMEN', 202),
(718, 'meld560915', '2024-03-06 19:40:20', 'Salida', '2024-03-06', 'LEUCEMIAS', 602),
(719, 'zeaj581231', '2024-03-06 19:44:14', 'Entrada', '2024-03-06', 'reflujo gastroesofágico enf. ácido péptica y constipación', 801),
(720, 'samj891219', '2024-03-06 19:47:57', 'Salida', '2024-03-06', 'ESCALAS', 801),
(721, 'jumm790622', '2024-03-06 19:56:09', 'Salida', '2024-03-06', 'repaso', 205),
(722, 'eamm760103', '2024-03-06 19:56:51', 'Salida', '2024-03-06', 'revision de examen', 101),
(723, 'medg590324', '2024-03-06 20:01:46', 'Salida', '2024-03-06', 'infecciones respiratorias', 803),
(724, 'autj840405', '2024-03-06 20:03:02', 'Salida', '2024-03-06', 'Escalas', 204),
(725, 'autj840405', '2024-03-06 20:03:26', 'Entrada', '2024-03-06', 'Repaso función renal', 105),
(726, 'gasn841106', '2024-03-06 20:49:18', 'Salida', '2024-03-06', 'Reabsorcion tubular', 203),
(727, 'hend830710', '2024-03-06 20:53:46', 'Salida', '2024-03-06', 'repaso placnta', 104),
(728, 'dupa840414', '2024-03-06 20:59:44', 'Salida', '2024-03-06', 'insuficiencia cardiaca cronica', 604),
(729, 'dupa840414', '2024-03-06 21:00:07', 'Entrada', '2024-03-06', 'endocarditis infecciosa', 601),
(730, 'niha871204', '2024-03-06 21:04:04', 'Salida', '2024-03-06', 'Casos clinicos', 202),
(731, 'niha871204', '2024-03-06 21:04:45', 'Entrada', '2024-03-06', 'casos clinicos', 204),
(732, 'role730219', '2024-03-06 22:03:31', 'Entrada', '2024-03-06', 'angina de pecho', 602),
(733, 'zeaj581231', '2024-03-06 22:13:27', 'Salida', '2024-03-06', 'reflujo gastroesofágico enf. ácido péptica y constipación', 801),
(734, 'autj840405', '2024-03-06 22:52:58', 'Salida', '2024-03-06', 'Repaso función renal', 105),
(735, 'niha871204', '2024-03-06 22:53:52', 'Salida', '2024-03-06', 'casos clinicos', 204),
(736, 'role730219', '2024-03-06 23:35:05', 'Salida', '2024-03-06', 'angina de pecho', 602),
(737, 'micl550513', '2024-03-07 13:00:50', 'Entrada', '2024-03-07', 'Escalas', 103),
(738, 'caef620208', '2024-03-07 13:01:37', 'Entrada', '2024-03-07', 'Repaso', 602),
(739, 'seae840102', '2024-03-07 13:02:34', 'Entrada', '2024-03-07', 'Escala', 105),
(740, 'vijt830430', '2024-03-07 13:04:51', 'Entrada', '2024-03-07', 'nefrologia', 202),
(741, 'gula751119', '2024-03-07 13:15:11', 'Entrada', '2024-03-07', 'repaso circulatorio 1', 205),
(742, 'cabi880908', '2024-03-07 13:29:58', 'Entrada', '2024-03-07', 'placenta', 101),
(743, 'risr880409', '2024-03-07 13:36:45', 'Entrada', '2024-03-07', 'quimiioteraspia antimicro', 204),
(744, 'eamm760103', '2024-03-07 13:37:44', 'Entrada', '2024-03-07', 'pared abdominal', 107),
(745, 'jisj830314', '2024-03-07 13:47:52', 'Entrada', '2024-03-07', 'FARMA REV EXAMEN DPTL', 201),
(746, 'lume760114', '2024-03-07 14:33:05', 'Entrada', '2024-03-07', 'EXAMEN PRACTICO', 3),
(747, 'gula751119', '2024-03-07 14:46:26', 'Salida', '2024-03-07', 'repaso circulatorio 1', 205),
(748, 'seae840102', '2024-03-07 14:52:57', 'Salida', '2024-03-07', 'Escala', 105),
(749, 'seae840102', '2024-03-07 14:53:42', 'Entrada', '2024-03-07', 'Escalas', 101),
(750, 'caef620208', '2024-03-07 14:53:52', 'Salida', '2024-03-07', 'Repaso', 602),
(751, 'caef620208', '2024-03-07 14:54:14', 'Entrada', '2024-03-07', 'control prenatal', 106),
(752, 'buma811009', '2024-03-07 14:57:17', 'Entrada', '2024-03-07', 'Repaso relación médico paciente', 205),
(753, 'vijt830430', '2024-03-07 14:58:03', 'Salida', '2024-03-07', 'nefrologia', 202),
(754, 'vijt830430', '2024-03-07 14:58:23', 'Entrada', '2024-03-07', 'nefrologia', 204),
(755, 'cagl840213', '2024-03-07 14:59:25', 'Entrada', '2024-03-07', 'Repaso para examen', 107),
(756, 'eamm760103', '2024-03-07 15:02:36', 'Salida', '2024-03-07', 'pared abdominal', 107),
(757, 'eamm760103', '2024-03-07 15:02:58', 'Entrada', '2024-03-07', 'pared abdominal y examen de histologia', 104),
(758, 'jumm790622', '2024-03-07 15:04:14', 'Entrada', '2024-03-07', 'escalas', 201),
(759, 'risr880409', '2024-03-07 15:05:22', 'Salida', '2024-03-07', 'quimiioteraspia antimicro', 204),
(760, 'risr880409', '2024-03-07 15:05:54', 'Entrada', '2024-03-07', 'examen y ICC', 602),
(761, 'cabi880908', '2024-03-07 15:07:50', 'Salida', '2024-03-07', 'placenta', 101),
(762, 'cabi880908', '2024-03-07 15:08:09', 'Entrada', '2024-03-07', 'Repaso placenta', 103),
(763, 'role730219', '2024-03-07 15:11:26', 'Entrada', '2024-03-07', 'revision examen', 205),
(764, 'medg590324', '2024-03-07 15:50:21', 'Entrada', '2024-03-07', 'examen', 205),
(765, 'tasa600325', '2024-03-07 15:56:53', 'Entrada', '2024-03-07', 'relacionn medico conindustria fdarmaceutica, inicio de vida', 803),
(766, 'autj840405', '2024-03-07 15:57:41', 'Entrada', '2024-03-07', 'Examen parcial de histología', 106),
(767, 'civv810404', '2024-03-07 15:58:11', 'Entrada', '2024-03-07', 'examen parcial ORL', 603),
(768, 'civv810404', '2024-03-07 15:58:24', 'Salida', '2024-03-07', 'examen parcial ORL', 603),
(769, 'caef620208', '2024-03-07 15:59:23', 'Salida', '2024-03-07', 'control prenatal', 106),
(770, 'caef620208', '2024-03-07 15:59:46', 'Entrada', '2024-03-07', 'control prenatal', 101),
(771, 'role730219', '2024-03-07 16:05:10', 'Salida', '2024-03-07', 'revision examen', 205),
(772, 'jagy800714', '2024-03-07 16:05:47', 'Entrada', '2024-03-07', 'REPASO', 802),
(773, 'seae840102', '2024-03-07 16:09:44', 'Salida', '2024-03-07', 'Escalas', 101),
(774, 'lume760114', '2024-03-07 16:13:40', 'Salida', '2024-03-07', 'EXAMEN PRACTICO', 3),
(775, 'risr880409', '2024-03-07 16:40:45', 'Salida', '2024-03-07', 'examen y ICC', 602),
(776, 'role730219', '2024-03-07 16:54:04', 'Entrada', '2024-03-07', 'micetismo', 201),
(777, 'repc760126', '2024-03-07 16:55:52', 'Entrada', '2024-03-07', 'abdomen', 105),
(778, 'vijt830430', '2024-03-07 16:57:25', 'Salida', '2024-03-07', 'nefrologia', 204),
(779, 'jumm790622', '2024-03-07 16:57:56', 'Salida', '2024-03-07', 'escalas', 201),
(780, 'jumm790622', '2024-03-07 16:58:25', 'Entrada', '2024-03-07', 'departamental', 202),
(781, 'cabi880908', '2024-03-07 16:58:34', 'Salida', '2024-03-07', 'Repaso placenta', 103),
(782, 'cabi880908', '2024-03-07 16:58:55', 'Entrada', '2024-03-07', 'repaso general', 102),
(783, 'caef620208', '2024-03-07 17:00:22', 'Salida', '2024-03-07', 'control prenatal', 101),
(784, 'caef620208', '2024-03-07 17:00:46', 'Entrada', '2024-03-07', 'control prenatal', 107),
(785, 'mema491219', '2024-03-07 17:02:05', 'Entrada', '2024-03-07', 'cuerpos cetonicos', 103),
(786, 'eamm760103', '2024-03-07 17:02:43', 'Salida', '2024-03-07', 'pared abdominal y examen de histologia', 104),
(787, 'eamm760103', '2024-03-07 17:03:02', 'Entrada', '2024-03-07', 'pared abdominal', 101),
(788, 'niha871204', '2024-03-07 17:04:44', 'Entrada', '2024-03-07', 'Revisión de escala', 204),
(789, 'jisj830314', '2024-03-07 17:07:06', 'Salida', '2024-03-07', 'FARMA REV EXAMEN DPTL', 201),
(790, 'jisj830314', '2024-03-07 17:07:35', 'Entrada', '2024-03-07', 'farmacologia - rev examen', 202),
(791, 'buma811009', '2024-03-07 17:20:06', 'Salida', '2024-03-07', 'Repaso relación médico paciente', 205),
(792, 'buma811009', '2024-03-07 17:20:54', 'Entrada', '2024-03-07', 'repaso aclaración dudas (examen histología)', 104),
(793, 'gasn841106', '2024-03-07 17:24:20', 'Entrada', '2024-03-07', 'Examen', 203),
(794, 'cagl840213', '2024-03-07 17:26:23', 'Salida', '2024-03-07', 'Repaso para examen', 107),
(795, 'dims620805', '2024-03-07 17:57:39', 'Entrada', '2024-03-07', 'repaso', 205),
(796, 'dims620805', '2024-03-07 17:58:20', 'Salida', '2024-03-07', 'repaso', 205),
(797, 'dims620805', '2024-03-07 17:58:45', 'Entrada', '2024-03-07', 'examern', 205),
(798, 'teti771011', '2024-03-07 18:00:24', 'Entrada', '2024-03-07', 'examen', 802),
(799, 'medg590324', '2024-03-07 18:02:00', 'Salida', '2024-03-07', 'examen', 205),
(800, 'medg590324', '2024-03-07 18:02:25', 'Entrada', '2024-03-07', 'examen', 803),
(801, 'jagy800714', '2024-03-07 18:05:14', 'Salida', '2024-03-07', 'REPASO', 802),
(802, 'hend830710', '2024-03-07 18:10:16', 'Entrada', '2024-03-07', 'entrega escalas', 107),
(803, 'caef620208', '2024-03-07 18:12:23', 'Salida', '2024-03-07', 'control prenatal', 107),
(804, 'buma811009', '2024-03-07 18:42:01', 'Salida', '2024-03-07', 'repaso aclaración dudas (examen histología)', 104),
(805, 'zeaj581231', '2024-03-07 18:45:02', 'Entrada', '2024-03-07', 'enfermedad acido péptica y constipación', 801),
(806, 'jisj830314', '2024-03-07 18:47:40', 'Salida', '2024-03-07', 'farmacologia - rev examen', 202),
(807, 'jisj830314', '2024-03-07 18:48:01', 'Entrada', '2024-03-07', 'rev examen', 602),
(808, 'tasa600325', '2024-03-07 18:48:16', 'Salida', '2024-03-07', 'relacionn medico conindustria fdarmaceutica, inicio de vida', 803),
(809, 'gasn841106', '2024-03-07 18:53:27', 'Salida', '2024-03-07', 'Examen', 203),
(810, 'gasn841106', '2024-03-07 18:53:57', 'Entrada', '2024-03-07', 'mecanismo contrracorriente', 201),
(811, 'jumm790622', '2024-03-07 18:54:10', 'Salida', '2024-03-07', 'departamental', 202),
(812, 'cabi880908', '2024-03-07 18:54:20', 'Salida', '2024-03-07', 'repaso general', 102),
(813, 'cabi880908', '2024-03-07 18:54:43', 'Entrada', '2024-03-07', 'Repaso general', 106),
(814, 'repc760126', '2024-03-07 18:56:00', 'Salida', '2024-03-07', 'abdomen', 105),
(815, 'repc760126', '2024-03-07 18:56:22', 'Entrada', '2024-03-07', 'abdomen', 103),
(816, 'jisj830314', '2024-03-07 18:59:59', 'Salida', '2024-03-07', 'rev examen', 602),
(817, 'caef620208', '2024-03-07 19:00:36', 'Entrada', '2024-03-07', 'gineco', 203),
(818, 'niha871204', '2024-03-07 19:02:09', 'Salida', '2024-03-07', 'Revisión de escala', 204),
(819, 'niha871204', '2024-03-07 19:03:11', 'Entrada', '2024-03-07', 'Revisión de escala', 202),
(820, 'autj840405', '2024-03-07 19:03:27', 'Salida', '2024-03-07', 'Examen parcial de histología', 106),
(821, 'autj840405', '2024-03-07 19:04:01', 'Entrada', '2024-03-07', 'Escalas', 204),
(822, 'mema491219', '2024-03-07 19:04:44', 'Salida', '2024-03-07', 'cuerpos cetonicos', 103),
(823, 'role730219', '2024-03-07 19:05:31', 'Salida', '2024-03-07', 'micetismo', 201),
(824, 'role730219', '2024-03-07 19:05:52', 'Entrada', '2024-03-07', 'revision', 205),
(825, 'teti771011', '2024-03-07 19:47:30', 'Salida', '2024-03-07', 'examen', 802),
(826, 'eamm760103', '2024-03-07 19:47:38', 'Salida', '2024-03-07', 'pared abdominal', 101),
(827, 'caef620208', '2024-03-07 19:56:54', 'Salida', '2024-03-07', 'gineco', 203),
(828, 'caef620208', '2024-03-07 19:57:14', 'Entrada', '2024-03-07', 'gineco', 103),
(829, 'repc760126', '2024-03-07 19:57:27', 'Salida', '2024-03-07', 'abdomen', 103),
(830, 'role730219', '2024-03-07 20:02:47', 'Salida', '2024-03-07', 'revision', 205),
(831, 'role730219', '2024-03-07 20:03:21', 'Entrada', '2024-03-07', 'revision examen', 203),
(832, 'hend830710', '2024-03-07 20:20:39', 'Salida', '2024-03-07', 'entrega escalas', 107),
(833, 'autj840405', '2024-03-07 20:38:09', 'Salida', '2024-03-07', 'Escalas', 204),
(834, 'cabi880908', '2024-03-07 20:44:33', 'Salida', '2024-03-07', 'Repaso general', 106),
(835, 'caef620208', '2024-03-07 20:47:18', 'Salida', '2024-03-07', 'gineco', 103),
(836, 'niha871204', '2024-03-07 21:06:20', 'Salida', '2024-03-07', 'Revisión de escala', 202),
(837, 'niha871204', '2024-03-07 21:07:00', 'Entrada', '2024-03-07', 'Revisión escala', 205),
(838, 'zeaj581231', '2024-03-07 21:10:59', 'Salida', '2024-03-07', 'enfermedad acido péptica y constipación', 801),
(839, 'role730219', '2024-03-07 21:37:49', 'Salida', '2024-03-07', 'revision examen', 203),
(840, 'dupa840414', '2024-03-07 22:26:43', 'Salida', '2024-03-07', 'endocarditis infecciosa', 601),
(841, 'dupa840414', '2024-03-07 22:27:07', 'Entrada', '2024-03-07', 'miocarditis,endocarditis', 604),
(842, 'niha871204', '2024-03-07 22:57:02', 'Salida', '2024-03-07', 'Revisión escala', 205),
(843, 'remm851123', '2024-03-07 23:08:58', 'Salida', '2024-03-07', 'Sistema digestivo I', 104),
(844, 'remm851123', '2024-03-07 23:09:28', 'Entrada', '2024-03-07', 'SISTEMA DIGESTIVO I', 106),
(845, 'remm851123', '2024-03-07 23:09:38', 'Salida', '2024-03-07', 'SISTEMA DIGESTIVO I', 106),
(846, 'gasn841106', '2024-03-08 12:58:15', 'Salida', '2024-03-08', 'mecanismo contrracorriente', 201),
(847, 'gasn841106', '2024-03-08 12:58:35', 'Entrada', '2024-03-08', 'Renal', 201),
(848, 'mema491219', '2024-03-08 13:03:05', 'Entrada', '2024-03-08', 'escala', 101),
(849, 'lume760114', '2024-03-08 13:06:22', 'Entrada', '2024-03-08', 'repaso examen calidad', 3),
(850, 'caef620208', '2024-03-08 13:08:41', 'Entrada', '2024-03-08', 'sallud', 601),
(851, 'hend830710', '2024-03-08 13:15:47', 'Entrada', '2024-03-08', 'revision de escalas', 104),
(852, 'buma811009', '2024-03-08 13:21:48', 'Entrada', '2024-03-08', 'repaso 6a unidad', 105),
(853, 'eamm760103', '2024-03-08 13:38:33', 'Entrada', '2024-03-08', 'pared abdominal', 107),
(854, 'jumm790622', '2024-03-08 14:07:23', 'Entrada', '2024-03-08', 'escalas', 204),
(855, 'seae840102', '2024-03-08 14:12:30', 'Entrada', '2024-03-08', 'Escalas', 103),
(856, 'cabi880908', '2024-03-08 14:15:53', 'Entrada', '2024-03-08', 'Exploracion mamaria y ginecologica', 803),
(857, 'lume760114', '2024-03-08 14:31:21', 'Salida', '2024-03-08', 'repaso examen calidad', 3),
(858, 'peba570905', '2024-03-08 14:54:12', 'Entrada', '2024-03-08', 'Resumen trimestral de APS. PS INVESTIGACIO', 106),
(859, 'eamm760103', '2024-03-08 14:59:59', 'Salida', '2024-03-08', 'pared abdominal', 107),
(860, 'caef620208', '2024-03-08 15:01:18', 'Salida', '2024-03-08', 'sallud', 601),
(861, 'gasn841106', '2024-03-08 15:01:50', 'Salida', '2024-03-08', 'Renal', 201),
(862, 'gasn841106', '2024-03-08 15:02:14', 'Entrada', '2024-03-08', 'reegulacion renal de iones', 203),
(863, 'jisj830314', '2024-03-08 15:02:56', 'Entrada', '2024-03-08', 'farma. asesoria func renal', 202),
(864, 'buma811009', '2024-03-08 15:04:05', 'Salida', '2024-03-08', 'repaso 6a unidad', 105),
(865, 'buma811009', '2024-03-08 15:04:28', 'Entrada', '2024-03-08', 'examen departamental', 602),
(866, 'cagl840213', '2024-03-08 15:12:30', 'Entrada', '2024-03-08', 'Revisión de examen', 107),
(867, 'vara600209', '2024-03-08 15:18:05', 'Entrada', '2024-03-08', 'unidad iv', 202),
(868, 'jisj830314', '2024-03-08 15:21:00', 'Salida', '2024-03-08', 'farma. asesoria func renal', 202),
(869, 'jisj830314', '2024-03-08 15:21:25', 'Entrada', '2024-03-08', 'cefalosporinas', 201),
(870, 'seae840102', '2024-03-08 15:53:34', 'Salida', '2024-03-08', 'Escalas', 103),
(871, 'seae840102', '2024-03-08 15:54:01', 'Entrada', '2024-03-08', 'Examen departamental', 102),
(872, 'risr880409', '2024-03-08 15:54:48', 'Entrada', '2024-03-08', 'quimiotrpia antimicrobiana y examen c gral', 204),
(873, 'cabi880908', '2024-03-08 15:57:49', 'Salida', '2024-03-08', 'Exploracion mamaria y ginecologica', 803),
(874, 'aall860913', '2024-03-08 15:58:35', 'Entrada', '2024-03-08', 'Repaso general del curso', 802),
(875, 'jumm790622', '2024-03-08 15:59:09', 'Salida', '2024-03-08', 'escalas', 204),
(876, 'mema491219', '2024-03-08 16:04:54', 'Salida', '2024-03-08', 'escala', 101),
(877, 'mema491219', '2024-03-08 16:05:24', 'Entrada', '2024-03-08', 'escala', 103),
(878, 'role730219', '2024-03-08 16:08:00', 'Entrada', '2024-03-08', 'introduccion ala antibioticoterapia', 205),
(879, 'hend830710', '2024-03-08 16:10:56', 'Salida', '2024-03-08', 'revision de escalas', 104),
(880, 'gasn841106', '2024-03-08 16:51:01', 'Salida', '2024-03-08', 'reegulacion renal de iones', 203),
(881, 'peiv570709', '2024-03-08 16:56:13', 'Entrada', '2024-03-08', 'repaso', 201),
(882, 'dims620805', '2024-03-08 16:59:17', 'Salida', '2024-03-08', 'examern', 205),
(883, 'dims620805', '2024-03-08 16:59:50', 'Entrada', '2024-03-08', 'repaso', 201),
(884, 'jisj830314', '2024-03-08 17:00:48', 'Salida', '2024-03-08', 'cefalosporinas', 201),
(885, 'peba570905', '2024-03-08 17:01:24', 'Salida', '2024-03-08', 'Resumen trimestral de APS. PS INVESTIGACIO', 106),
(886, 'jumm790622', '2024-03-08 17:03:42', 'Entrada', '2024-03-08', 'escalas', 203),
(887, 'vara600209', '2024-03-08 17:06:13', 'Salida', '2024-03-08', 'unidad iv', 202),
(888, 'hend830710', '2024-03-08 17:09:08', 'Entrada', '2024-03-08', 'examen', 105),
(889, 'hend830710', '2024-03-08 17:09:22', 'Salida', '2024-03-08', 'examen', 105),
(890, 'buma811009', '2024-03-08 17:13:42', 'Salida', '2024-03-08', 'examen departamental', 602),
(891, 'repc760126', '2024-03-08 17:21:34', 'Entrada', '2024-03-08', 'abdomen', 105),
(892, 'calo800521', '2024-03-08 17:30:49', 'Entrada', '2024-03-08', 'TAMIZAJE', 802),
(893, 'cagl840213', '2024-03-08 17:34:25', 'Salida', '2024-03-08', 'Revisión de examen', 107),
(894, 'aall860913', '2024-03-08 17:56:51', 'Salida', '2024-03-08', 'Repaso general del curso', 802),
(895, 'aall860913', '2024-03-08 17:57:21', 'Entrada', '2024-03-08', 'Aplicación de examen y repaso general del curso', 803),
(896, 'peba570905', '2024-03-08 17:59:14', 'Entrada', '2024-03-08', 'Resumen del trimestre APS, PROMOCIÓN DE LA SALUD, INVESTIGACION', 104),
(897, 'eamm760103', '2024-03-08 18:00:56', 'Entrada', '2024-03-08', 'PARED ABDOMINAL', 106),
(898, 'seae840102', '2024-03-08 18:01:13', 'Salida', '2024-03-08', 'Examen departamental', 102),
(899, 'seae840102', '2024-03-08 18:01:39', 'Entrada', '2024-03-08', 'Escalas', 102),
(900, 'role730219', '2024-03-08 18:03:56', 'Salida', '2024-03-08', 'introduccion ala antibioticoterapia', 205),
(901, 'role730219', '2024-03-08 18:04:15', 'Entrada', '2024-03-08', 'terapeutica ICC', 603),
(902, 'samj891219', '2024-03-08 18:07:46', 'Entrada', '2024-03-08', 'examen', 801),
(903, 'jisj830314', '2024-03-08 18:21:15', 'Entrada', '2024-03-08', 'FARMA - CEFALOSPORINAS', 201),
(904, 'mema491219', '2024-03-08 18:51:57', 'Salida', '2024-03-08', 'escala', 103),
(905, 'jisj830314', '2024-03-08 18:53:39', 'Salida', '2024-03-08', 'FARMA - CEFALOSPORINAS', 201),
(906, 'dims620805', '2024-03-08 18:55:57', 'Salida', '2024-03-08', 'repaso', 201),
(907, 'dims620805', '2024-03-08 18:56:31', 'Entrada', '2024-03-08', 'REPASO', 202),
(908, 'peiv570709', '2024-03-08 18:58:04', 'Salida', '2024-03-08', 'repaso', 201),
(909, 'peiv570709', '2024-03-08 18:58:36', 'Entrada', '2024-03-08', 'EXAMEN', 204),
(910, 'samj891219', '2024-03-08 19:04:57', 'Salida', '2024-03-08', 'examen', 801),
(911, 'seae840102', '2024-03-08 19:33:04', 'Salida', '2024-03-08', 'Escalas', 102),
(912, 'repc760126', '2024-03-08 19:50:58', 'Salida', '2024-03-08', 'abdomen', 105),
(913, 'dims620805', '2024-03-08 19:53:59', 'Salida', '2024-03-08', 'REPASO', 202),
(914, 'dims620805', '2024-03-08 19:55:23', 'Entrada', '2024-03-08', 'repaso', 604),
(915, 'eamm760103', '2024-03-08 19:58:33', 'Salida', '2024-03-08', 'PARED ABDOMINAL', 106),
(916, 'role730219', '2024-03-08 20:02:05', 'Salida', '2024-03-08', 'terapeutica ICC', 603),
(917, 'role730219', '2024-03-08 20:02:29', 'Entrada', '2024-03-08', 'introduccion microbiana', 203),
(918, 'aall860913', '2024-03-08 20:04:27', 'Salida', '2024-03-08', 'Aplicación de examen y repaso general del curso', 803),
(919, 'aall860913', '2024-03-08 20:04:53', 'Entrada', '2024-03-08', 'Repaso general del curso', 801),
(920, 'peba570905', '2024-03-08 20:17:49', 'Salida', '2024-03-08', 'Resumen del trimestre APS, PROMOCIÓN DE LA SALUD, INVESTIGACION', 104),
(921, 'peba570905', '2024-03-08 20:19:37', 'Entrada', '2024-03-08', 'Resumen trimestral APS, PREVENCIION A LA SALUD INVESTIGACION', 102),
(922, 'peba570905', '2024-03-08 21:01:07', 'Salida', '2024-03-08', 'Resumen trimestral APS, PREVENCIION A LA SALUD INVESTIGACION', 102),
(923, 'dims620805', '2024-03-08 21:06:27', 'Salida', '2024-03-08', 'repaso', 604),
(924, 'role730219', '2024-03-08 21:39:12', 'Salida', '2024-03-08', 'introduccion microbiana', 203),
(925, 'remm851123', '2024-03-08 23:08:02', 'Entrada', '2024-03-08', 'SISTEMA DIGESTIVO I', 104),
(926, 'remm851123', '2024-03-08 23:08:21', 'Salida', '2024-03-08', 'SISTEMA DIGESTIVO I', 104),
(927, 'micl550513', '2024-03-11 12:56:57', 'Salida', '2024-03-11', 'Escalas', 103),
(928, 'micl550513', '2024-03-11 12:58:16', 'Entrada', '2024-03-11', 'APS-PS-Dx de salud', 107),
(929, 'caef620208', '2024-03-11 12:58:39', 'Entrada', '2024-03-11', 'cardiologia', 604),
(930, 'niha871204', '2024-03-11 13:01:27', 'Entrada', '2024-03-11', 'Introducción a la parasitología', 201),
(931, 'jisj830314', '2024-03-11 13:02:45', 'Entrada', '2024-03-11', 'bqm repaso lipidos', 102),
(932, 'aehg640517', '2024-03-11 13:05:17', 'Entrada', '2024-03-11', 'repaso 4 ud', 204),
(933, 'lume760114', '2024-03-11 13:16:50', 'Entrada', '2024-03-11', 'repaso examen', 3),
(934, 'risr880409', '2024-03-11 13:28:30', 'Salida', '2024-03-11', 'quimiotrpia antimicrobiana y examen c gral', 204),
(935, 'risr880409', '2024-03-11 13:28:57', 'Entrada', '2024-03-11', 'icc', 602),
(936, 'teti771011', '2024-03-11 13:58:26', 'Entrada', '2024-03-11', 'isoinmunizacion, cardiopatias y embarazo', 802),
(937, 'eamm760103', '2024-03-11 13:58:54', 'Entrada', '2024-03-11', 'pared abdominal', 101),
(938, 'seae840102', '2024-03-11 14:22:12', 'Entrada', '2024-03-11', 'revisión examen', 103),
(939, 'caef620208', '2024-03-11 14:46:11', 'Salida', '2024-03-11', 'cardiologia', 604),
(940, 'lume760114', '2024-03-11 14:47:11', 'Salida', '2024-03-11', 'repaso examen', 3),
(941, 'lume760114', '2024-03-11 14:47:33', 'Entrada', '2024-03-11', 'repaso examen', 2),
(942, 'micl550513', '2024-03-11 14:51:48', 'Salida', '2024-03-11', 'APS-PS-Dx de salud', 107),
(943, 'seae840102', '2024-03-11 14:54:06', 'Salida', '2024-03-11', 'revisión examen', 103),
(944, 'jisj830314', '2024-03-11 14:54:48', 'Salida', '2024-03-11', 'bqm repaso lipidos', 102),
(945, 'jisj830314', '2024-03-11 14:55:28', 'Entrada', '2024-03-11', 'bqm repaso lipidos', 104),
(946, 'seae840102', '2024-03-11 14:56:01', 'Entrada', '2024-03-11', 'Revisión examen/Examen Bioquímica', 102),
(947, 'micl550513', '2024-03-11 15:01:24', 'Entrada', '2024-03-11', 'Repaso APS-PS-Dx de salud', 105),
(948, 'risr880409', '2024-03-11 15:01:41', 'Salida', '2024-03-11', 'icc', 602),
(949, 'risr880409', '2024-03-11 15:02:07', 'Entrada', '2024-03-11', 'antimicrobianmos', 204),
(950, 'autj840405', '2024-03-11 15:02:37', 'Entrada', '2024-03-11', 'entrega de escalas pendientes', 203),
(951, 'jumm790622', '2024-03-11 15:04:46', 'Salida', '2024-03-11', 'escalas', 203),
(952, 'jumm790622', '2024-03-11 15:05:24', 'Entrada', '2024-03-11', 'acuerdos de bloque', 201),
(953, 'niha871204', '2024-03-11 15:05:57', 'Salida', '2024-03-11', 'Introducción a la parasitología', 201),
(954, 'niha871204', '2024-03-11 15:06:36', 'Entrada', '2024-03-11', 'Introducción a la parasitología', 205),
(955, 'buma811009', '2024-03-11 15:08:15', 'Entrada', '2024-03-11', 'violencia aspectos biológicos', 106103),
(956, 'aehg640517', '2024-03-11 15:27:21', 'Salida', '2024-03-11', 'repaso 4 ud', 204),
(957, 'teti771011', '2024-03-11 15:41:09', 'Salida', '2024-03-11', 'isoinmunizacion, cardiopatias y embarazo', 802),
(958, 'eamm760103', '2024-03-11 15:41:15', 'Salida', '2024-03-11', 'pared abdominal', 101),
(959, 'eamm760103', '2024-03-11 15:41:41', 'Entrada', '2024-03-11', 'examen de bioquimica', 107),
(960, 'oecm771008', '2024-03-11 15:45:45', 'Entrada', '2024-03-11', 'examen', 601),
(961, 'oecm771008', '2024-03-11 15:46:30', 'Salida', '2024-03-11', 'examen', 601),
(962, 'bala860520', '2024-03-11 15:50:52', 'Entrada', '2024-03-11', 'oido', 601),
(963, 'oecm771008', '2024-03-11 15:52:06', 'Entrada', '2024-03-11', 'Revisión de examen', 602),
(964, 'aall860913', '2024-03-11 15:58:55', 'Salida', '2024-03-11', 'Repaso general del curso', 801),
(965, 'aall860913', '2024-03-11 15:59:53', 'Entrada', '2024-03-11', 'Repaso general del curso', 802),
(966, 'seae840102', '2024-03-11 16:01:34', 'Salida', '2024-03-11', 'Revisión examen/Examen Bioquímica', 102),
(967, 'jisj830314', '2024-03-11 16:12:23', 'Salida', '2024-03-11', 'bqm repaso lipidos', 104),
(968, 'iima800920', '2024-03-11 16:52:28', 'Salida', '2024-03-11', 'simulación', 105),
(969, 'micl550513', '2024-03-11 16:52:55', 'Salida', '2024-03-11', 'Repaso APS-PS-Dx de salud', 105),
(970, 'micl550513', '2024-03-11 16:54:09', 'Entrada', '2024-03-11', 'Revisión de examen y firma de escalas', 203),
(971, 'risr880409', '2024-03-11 16:55:26', 'Salida', '2024-03-11', 'antimicrobianmos', 204),
(972, 'jumm790622', '2024-03-11 16:55:50', 'Salida', '2024-03-11', 'acuerdos de bloque', 201),
(973, 'jumm790622', '2024-03-11 16:56:31', 'Entrada', '2024-03-11', 'acuerdos de clase departamental', 205),
(974, 'niha871204', '2024-03-11 16:56:52', 'Salida', '2024-03-11', 'Introducción a la parasitología', 205),
(975, 'eamm760103', '2024-03-11 16:57:53', 'Salida', '2024-03-11', 'examen de bioquimica', 107),
(976, 'eamm760103', '2024-03-11 16:58:13', 'Entrada', '2024-03-11', 'pared abdominal', 102),
(977, 'autj840405', '2024-03-11 17:00:14', 'Salida', '2024-03-11', 'entrega de escalas pendientes', 203),
(978, 'autj840405', '2024-03-11 17:01:00', 'Entrada', '2024-03-11', 'examen parcial', 105),
(979, 'mema491219', '2024-03-11 17:02:37', 'Entrada', '2024-03-11', 'digestión proteinas', 101),
(980, 'buma811009', '2024-03-11 17:26:01', 'Salida', '2024-03-11', 'violencia aspectos biológicos', 106103),
(981, 'buma811009', '2024-03-11 17:26:45', 'Entrada', '2024-03-11', 'examen departamental/ aspectos biológicos violencia', 104107),
(982, 'bala860520', '2024-03-11 17:48:03', 'Salida', '2024-03-11', 'oido', 601),
(983, 'bala860520', '2024-03-11 17:48:21', 'Entrada', '2024-03-11', 'oido', 603),
(984, 'aall860913', '2024-03-11 18:01:05', 'Salida', '2024-03-11', 'Repaso general del curso', 802),
(985, 'jisj830314', '2024-03-11 18:03:07', 'Entrada', '2024-03-11', 'FARMA EXAMEN FISIOLOGIA', 201),
(986, 'meld560915', '2024-03-11 18:07:45', 'Entrada', '2024-03-11', 'trombosis', 601),
(987, 'samj891219', '2024-03-11 18:09:47', 'Entrada', '2024-03-11', 'Ruptura prematura de membranas', 801),
(988, 'cabi880908', '2024-03-11 18:16:34', 'Entrada', '2024-03-11', 'Repaso temas', 103),
(989, 'jisj830314', '2024-03-11 18:32:02', 'Salida', '2024-03-11', 'FARMA EXAMEN FISIOLOGIA', 201),
(990, 'micl550513', '2024-03-11 18:37:34', 'Salida', '2024-03-11', 'Revisión de examen y firma de escalas', 203),
(991, 'buma811009', '2024-03-11 18:43:35', 'Salida', '2024-03-11', 'examen departamental/ aspectos biológicos violencia', 104107),
(992, 'rava891121', '2024-03-11 18:48:29', 'Entrada', '2024-03-11', 'Entrega de rubricas. Acidos nucleicos.', 107),
(993, 'jumm790622', '2024-03-11 18:49:22', 'Salida', '2024-03-11', 'acuerdos de clase departamental', 205),
(994, 'eifg551208', '2024-03-11 18:53:13', 'Salida', '2024-03-11', 'cx nglicemico', 105),
(995, 'mema491219', '2024-03-11 18:53:58', 'Salida', '2024-03-11', 'digestión proteinas', 101),
(996, 'autj840405', '2024-03-11 18:57:46', 'Salida', '2024-03-11', 'examen parcial', 105),
(997, 'autj840405', '2024-03-11 18:58:12', 'Entrada', '2024-03-11', 'revisión de examen', 106),
(998, 'eamm760103', '2024-03-11 18:59:17', 'Salida', '2024-03-11', 'pared abdominal', 102),
(999, 'eamm760103', '2024-03-11 18:59:33', 'Entrada', '2024-03-11', 'pared abdominal', 104),
(1000, 'niha871204', '2024-03-11 19:04:46', 'Entrada', '2024-03-11', 'Introducción a la parasitología', 203),
(1001, 'role730219', '2024-03-11 19:08:27', 'Entrada', '2024-03-11', 'revision escalas', 202),
(1002, 'vijt830430', '2024-03-11 19:09:55', 'Entrada', '2024-03-11', 'examen modulkar', 202),
(1003, 'vijt830430', '2024-03-11 19:10:03', 'Salida', '2024-03-11', 'examen modulkar', 202),
(1004, 'vijt830430', '2024-03-11 19:10:27', 'Entrada', '2024-03-11', 'examen modular', 204),
(1005, 'vijt830430', '2024-03-11 19:10:36', 'Salida', '2024-03-11', 'examen modular', 204),
(1006, 'aehg640517', '2024-03-11 19:11:31', 'Entrada', '2024-03-11', 'Repaso 4 unidades', 205),
(1007, 'meld560915', '2024-03-11 19:32:52', 'Salida', '2024-03-11', 'trombosis', 601),
(1008, 'bala860520', '2024-03-11 19:34:37', 'Salida', '2024-03-11', 'oido', 603),
(1009, 'samj891219', '2024-03-11 19:43:52', 'Salida', '2024-03-11', 'Ruptura prematura de membranas', 801),
(1010, 'dims620805', '2024-03-11 19:48:21', 'Entrada', '2024-03-11', 'asma', 601),
(1011, 'cabi880908', '2024-03-11 19:55:14', 'Salida', '2024-03-11', 'Repaso temas', 103),
(1012, 'cabi880908', '2024-03-11 19:55:43', 'Entrada', '2024-03-11', 'Papanicolaou y DIU', 801),
(1013, 'eamm760103', '2024-03-11 19:56:13', 'Salida', '2024-03-11', 'pared abdominal', 104),
(1014, 'lume760114', '2024-03-11 20:03:35', 'Salida', '2024-03-11', 'repaso examen', 2),
(1015, 'lume760114', '2024-03-11 20:03:57', 'Entrada', '2024-03-11', 'revision examen', 1),
(1016, 'lume760114', '2024-03-11 20:30:19', 'Salida', '2024-03-11', 'revision examen', 1),
(1017, 'niha871204', '2024-03-11 20:50:52', 'Salida', '2024-03-11', 'Introducción a la parasitología', 203),
(1018, 'role730219', '2024-03-11 20:57:29', 'Salida', '2024-03-11', 'revision escalas', 202),
(1019, 'role730219', '2024-03-11 20:57:56', 'Entrada', '2024-03-11', 'introduccion ala mico', 203),
(1020, 'autj840405', '2024-03-11 21:00:36', 'Salida', '2024-03-11', 'revisión de examen', 106),
(1021, 'aehg640517', '2024-03-11 21:07:18', 'Salida', '2024-03-11', 'Repaso 4 unidades', 205),
(1022, 'cabi880908', '2024-03-11 21:20:30', 'Salida', '2024-03-11', 'Papanicolaou y DIU', 801),
(1023, 'rava891121', '2024-03-11 21:42:05', 'Salida', '2024-03-11', 'Entrega de rubricas. Acidos nucleicos.', 107),
(1024, 'dupa840414', '2024-03-11 22:28:11', 'Salida', '2024-03-11', 'miocarditis,endocarditis', 604),
(1025, 'dupa840414', '2024-03-11 22:28:34', 'Entrada', '2024-03-11', 'miocarditis aguda', 601),
(1026, 'role730219', '2024-03-11 22:34:24', 'Salida', '2024-03-11', 'introduccion ala mico', 203),
(1027, 'lume760114', '2024-03-12 13:01:33', 'Entrada', '2024-03-12', 'postoperatorio', 1),
(1028, 'rava891121', '2024-03-12 13:04:38', 'Entrada', '2024-03-12', 'Entrega de rubricas', 106),
(1029, 'cabi880908', '2024-03-12 13:23:37', 'Entrada', '2024-03-12', 'Repaso', 102),
(1030, 'risr880409', '2024-03-12 13:32:43', 'Entrada', '2024-03-12', 'icc', 602),
(1031, 'eamm760103', '2024-03-12 13:35:42', 'Entrada', '2024-03-12', 'pared abdominal', 107),
(1032, 'seae840102', '2024-03-12 14:04:01', 'Entrada', '2024-03-12', 'Revisión examen', 105),
(1033, 'teti771011', '2024-03-12 14:06:14', 'Entrada', '2024-03-12', 'embarazo multiple, infecciones y emvbarazo', 802),
(1034, 'lume760114', '2024-03-12 14:10:12', 'Salida', '2024-03-12', 'postoperatorio', 1),
(1035, 'civv810404', '2024-03-12 14:11:00', 'Entrada', '2024-03-12', 'repaso y examen de nefrologi', 603),
(1036, 'civv810404', '2024-03-12 14:11:16', 'Salida', '2024-03-12', 'repaso y examen de nefrologi', 603),
(1037, 'cabi880908', '2024-03-12 14:42:14', 'Salida', '2024-03-12', 'Repaso', 102),
(1038, 'cabi880908', '2024-03-12 14:42:43', 'Entrada', '2024-03-12', 'Repaso y examen departamental', 106),
(1039, 'seae840102', '2024-03-12 14:48:57', 'Salida', '2024-03-12', 'Revisión examen', 105),
(1040, 'seae840102', '2024-03-12 14:49:23', 'Entrada', '2024-03-12', 'Sistema endocrino/Examen departamental', 103),
(1041, 'caef620208', '2024-03-12 14:50:51', 'Entrada', '2024-03-12', 'control prenatal', 105),
(1042, 'rava891121', '2024-03-12 14:55:21', 'Salida', '2024-03-12', 'Entrega de rubricas', 106),
(1043, 'eamm760103', '2024-03-12 14:56:53', 'Salida', '2024-03-12', 'pared abdominal', 107),
(1044, 'eamm760103', '2024-03-12 14:57:22', 'Entrada', '2024-03-12', 'PARED ABDOMINAL Y EXAMEN DE SALUD MENTAL', 104),
(1045, 'buma811009', '2024-03-12 15:04:13', 'Entrada', '2024-03-12', 'EXAM DEARTAMENTAL', 101102),
(1046, 'risr880409', '2024-03-12 15:05:04', 'Salida', '2024-03-12', 'icc', 602),
(1047, 'risr880409', '2024-03-12 15:05:27', 'Entrada', '2024-03-12', 'ANTIMICROBIANOS', 204),
(1048, 'autj840405', '2024-03-12 15:06:38', 'Entrada', '2024-03-12', 'Organización de actividades para cuarto parcial', 203),
(1049, 'jisj830314', '2024-03-12 15:09:55', 'Entrada', '2024-03-12', 'bqm firma de escalas', 104),
(1050, 'jisj830314', '2024-03-12 15:10:14', 'Salida', '2024-03-12', 'bqm firma de escalas', 104),
(1051, 'jisj830314', '2024-03-12 15:10:38', 'Entrada', '2024-03-12', 'farma firma de escalas', 201),
(1052, 'ripa780511', '2024-03-12 15:14:10', 'Entrada', '2024-03-12', 'estudios auditivos', 602),
(1053, 'teti771011', '2024-03-12 15:33:05', 'Salida', '2024-03-12', 'embarazo multiple, infecciones y emvbarazo', 802),
(1054, 'jagy800714', '2024-03-12 15:56:10', 'Entrada', '2024-03-12', 'asma', 802),
(1055, 'medg590324', '2024-03-12 15:56:36', 'Salida', '2024-03-12', 'examen', 803),
(1056, 'medg590324', '2024-03-12 15:57:02', 'Entrada', '2024-03-12', 'examen', 205),
(1057, 'caef620208', '2024-03-12 15:57:14', 'Salida', '2024-03-12', 'control prenatal', 105),
(1058, 'repc760126', '2024-03-12 15:58:13', 'Entrada', '2024-03-12', 'abdomen', 105),
(1059, 'repc760126', '2024-03-12 16:50:23', 'Salida', '2024-03-12', 'abdomen', 105),
(1060, 'risr880409', '2024-03-12 16:50:53', 'Salida', '2024-03-12', 'ANTIMICROBIANOS', 204),
(1061, 'cabi880908', '2024-03-12 16:57:36', 'Salida', '2024-03-12', 'Repaso y examen departamental', 106),
(1062, 'cabi880908', '2024-03-12 16:57:55', 'Entrada', '2024-03-12', 'repaso', 101),
(1063, 'caef620208', '2024-03-12 16:59:33', 'Entrada', '2024-03-12', 'control prenatal', 104),
(1064, 'seae840102', '2024-03-12 16:59:39', 'Salida', '2024-03-12', 'Sistema endocrino/Examen departamental', 103),
(1065, 'mema491219', '2024-03-12 17:01:45', 'Entrada', '2024-03-12', 'digestion de proteinas', 103),
(1066, 'eamm760103', '2024-03-12 17:02:08', 'Salida', '2024-03-12', 'PARED ABDOMINAL Y EXAMEN DE SALUD MENTAL', 104),
(1067, 'eamm760103', '2024-03-12 17:02:24', 'Entrada', '2024-03-12', 'pared abdominal', 106),
(1068, 'jumm790622', '2024-03-12 17:03:07', 'Entrada', '2024-03-12', '202', 202),
(1069, 'buma811009', '2024-03-12 17:03:29', 'Salida', '2024-03-12', 'EXAM DEARTAMENTAL', 101102);
INSERT INTO `asistencia` (`idasistencia`, `codigo_persona`, `fecha_hora`, `tipo`, `fecha`, `Tema`, `Grupo`) VALUES
(1070, 'buma811009', '2024-03-12 17:04:43', 'Entrada', '2024-03-12', 'revisión examen/clasificación violencia', 107),
(1071, 'ripa780511', '2024-03-12 17:05:15', 'Salida', '2024-03-12', 'estudios auditivos', 602),
(1072, 'ripa780511', '2024-03-12 17:05:46', 'Entrada', '2024-03-12', 'estudios  auditivos', 604),
(1073, 'jisj830314', '2024-03-12 17:11:07', 'Salida', '2024-03-12', 'farma firma de escalas', 201),
(1074, 'jisj830314', '2024-03-12 17:11:30', 'Entrada', '2024-03-12', 'BQM ESCALAS FIRMA', 104),
(1075, 'gasn841106', '2024-03-12 17:22:24', 'Entrada', '2024-03-12', 'EXAMEWN', 203),
(1076, 'autj840405', '2024-03-12 17:30:07', 'Salida', '2024-03-12', 'Organización de actividades para cuarto parcial', 203),
(1077, 'autj840405', '2024-03-12 17:30:33', 'Entrada', '2024-03-12', 'REVISION de examen', 105),
(1078, 'role730219', '2024-03-12 17:31:01', 'Entrada', '2024-03-12', 'examen deptal', 201),
(1079, 'medg590324', '2024-03-12 18:00:26', 'Salida', '2024-03-12', 'examen', 205),
(1080, 'medg590324', '2024-03-12 18:01:03', 'Entrada', '2024-03-12', 'examen', 805),
(1081, 'jagy800714', '2024-03-12 18:01:21', 'Salida', '2024-03-12', 'asma', 802),
(1082, 'caef620208', '2024-03-12 18:01:57', 'Salida', '2024-03-12', 'control prenatal', 104),
(1083, 'caef620208', '2024-03-12 18:02:22', 'Entrada', '2024-03-12', 'ginecologia', 204),
(1084, 'zeaj581231', '2024-03-12 18:50:14', 'Entrada', '2024-03-12', 'sindrome3 diarreico agudo', 801),
(1085, 'cabi880908', '2024-03-12 18:50:38', 'Salida', '2024-03-12', 'repaso', 101),
(1086, 'repc760126', '2024-03-12 18:52:29', 'Entrada', '2024-03-12', 'aorta', 103),
(1087, 'jisj830314', '2024-03-12 18:52:50', 'Salida', '2024-03-12', 'BQM ESCALAS FIRMA', 104),
(1088, 'mema491219', '2024-03-12 18:55:09', 'Salida', '2024-03-12', 'digestion de proteinas', 103),
(1089, 'ripa780511', '2024-03-12 18:55:38', 'Salida', '2024-03-12', 'estudios  auditivos', 604),
(1090, 'buma811009', '2024-03-12 18:56:33', 'Salida', '2024-03-12', 'revisión examen/clasificación violencia', 107),
(1091, 'buma811009', '2024-03-12 18:57:10', 'Entrada', '2024-03-12', 'violencia (conceptos) factor biológico', 105),
(1092, 'caef620208', '2024-03-12 18:57:20', 'Salida', '2024-03-12', 'ginecologia', 204),
(1093, 'rava891121', '2024-03-12 18:58:29', 'Entrada', '2024-03-12', 'digestión de proteínas', 107),
(1094, 'eamm760103', '2024-03-12 18:58:54', 'Salida', '2024-03-12', 'pared abdominal', 106),
(1095, 'eamm760103', '2024-03-12 18:59:21', 'Entrada', '2024-03-12', 'pared abdominal', 102),
(1096, 'role730219', '2024-03-12 19:02:37', 'Salida', '2024-03-12', 'examen deptal', 201),
(1097, 'role730219', '2024-03-12 19:03:26', 'Entrada', '2024-03-12', 'farma hongos', 203),
(1098, 'peiv570709', '2024-03-12 19:03:52', 'Salida', '2024-03-12', 'EXAMEN', 204),
(1099, 'peiv570709', '2024-03-12 19:04:20', 'Entrada', '2024-03-12', 'genero', 202),
(1100, 'jumm790622', '2024-03-12 19:04:48', 'Salida', '2024-03-12', '202', 202),
(1101, 'saja910222', '2024-03-12 19:15:15', 'Salida', '2024-03-12', 'Nada', 0),
(1102, 'gasn841106', '2024-03-12 19:22:30', 'Salida', '2024-03-12', 'EXAMEWN', 203),
(1103, 'gasn841106', '2024-03-12 19:22:51', 'Entrada', '2024-03-12', 'Casos clinicos', 201),
(1104, 'medg590324', '2024-03-12 19:31:26', 'Salida', '2024-03-12', 'examen', 805),
(1105, 'autj840405', '2024-03-12 19:49:59', 'Salida', '2024-03-12', 'REVISION de examen', 105),
(1106, 'autj840405', '2024-03-12 19:50:30', 'Entrada', '2024-03-12', 'Organización para 4o parcial', 106),
(1107, 'caef620208', '2024-03-12 19:50:59', 'Entrada', '2024-03-12', 'control prenatal', 102),
(1108, 'eamm760103', '2024-03-12 19:52:15', 'Salida', '2024-03-12', 'pared abdominal', 102),
(1109, 'buma811009', '2024-03-12 20:29:55', 'Salida', '2024-03-12', 'violencia (conceptos) factor biológico', 105),
(1110, 'dupa840414', '2024-03-12 20:37:03', 'Salida', '2024-03-12', 'miocarditis aguda', 601),
(1111, 'dupa840414', '2024-03-12 20:37:29', 'Entrada', '2024-03-12', 'miocarditis aguda', 604),
(1112, 'peiv570709', '2024-03-12 20:48:58', 'Salida', '2024-03-12', 'genero', 202),
(1113, 'caef620208', '2024-03-12 20:53:43', 'Salida', '2024-03-12', 'control prenatal', 102),
(1114, 'autj840405', '2024-03-12 20:55:59', 'Salida', '2024-03-12', 'Organización para 4o parcial', 106),
(1115, 'zeaj581231', '2024-03-12 20:57:33', 'Salida', '2024-03-12', 'sindrome3 diarreico agudo', 801),
(1116, 'role730219', '2024-03-12 21:01:27', 'Salida', '2024-03-12', 'farma hongos', 203),
(1117, 'role730219', '2024-03-12 21:01:56', 'Entrada', '2024-03-12', 'farma hongos', 205),
(1118, 'remm851123', '2024-03-12 21:16:01', 'Entrada', '2024-03-12', 'TUBO DIGESTIVO II', 104),
(1119, 'saja910222', '2024-03-12 21:21:30', 'Entrada', '2024-03-12', 'Nada', 0),
(1120, 'iima800920', '2024-03-12 21:22:47', 'Entrada', '2024-03-12', 'repaso', 105),
(1121, 'rava891121', '2024-03-12 21:38:09', 'Salida', '2024-03-12', 'digestión de proteínas', 107),
(1122, 'iima800920', '2024-03-12 23:25:46', 'Salida', '2024-03-12', 'repaso', 105),
(1123, 'niha871204', '2024-03-13 13:00:11', 'Entrada', '2024-03-13', 'Examen coproparásitoscopico', 201),
(1124, 'jisj830314', '2024-03-13 13:00:36', 'Entrada', '2024-03-13', 'BQM HEMOSTASIA I', 102),
(1125, 'repc760126', '2024-03-13 13:01:09', 'Salida', '2024-03-13', 'aorta', 103),
(1126, 'repc760126', '2024-03-13 13:01:31', 'Entrada', '2024-03-13', 'ABDOMEN', 103),
(1127, 'peiv570709', '2024-03-13 13:02:11', 'Entrada', '2024-03-13', 'GENERO', 205),
(1128, 'vijt830430', '2024-03-13 13:04:26', 'Entrada', '2024-03-13', 'ESCALAS', 204),
(1129, 'vijt830430', '2024-03-13 13:04:38', 'Salida', '2024-03-13', 'ESCALAS', 204),
(1130, 'vijt830430', '2024-03-13 13:05:06', 'Entrada', '2024-03-13', 'ESCALAS', 204),
(1131, 'jumm790622', '2024-03-13 13:05:32', 'Entrada', '2024-03-13', 'ACUERDOS REVISON EX', 203),
(1132, 'lume760114', '2024-03-13 13:07:13', 'Entrada', '2024-03-13', 'POSTOPERATORIO', 2),
(1133, 'seae840102', '2024-03-13 13:10:12', 'Entrada', '2024-03-13', 'Sistema endocrino', 101),
(1134, 'eamm760103', '2024-03-13 13:54:38', 'Entrada', '2024-03-13', 'pared abdominal', 104),
(1135, 'lume760114', '2024-03-13 14:00:53', 'Salida', '2024-03-13', 'POSTOPERATORIO', 2),
(1136, 'vijt830430', '2024-03-13 14:46:21', 'Salida', '2024-03-13', 'ESCALAS', 204),
(1137, 'peiv570709', '2024-03-13 14:50:47', 'Salida', '2024-03-13', 'GENERO', 205),
(1138, 'civv810404', '2024-03-13 14:55:15', 'Entrada', '2024-03-13', 'examen hematologia', 603),
(1139, 'civv810404', '2024-03-13 14:55:24', 'Salida', '2024-03-13', 'examen hematologia', 603),
(1140, 'seae840102', '2024-03-13 14:59:35', 'Salida', '2024-03-13', 'Sistema endocrino', 101),
(1141, 'seae840102', '2024-03-13 15:00:20', 'Entrada', '2024-03-13', 'Sistema endocrino/Examen Embriología', 105),
(1142, 'eamm760103', '2024-03-13 15:00:36', 'Salida', '2024-03-13', 'pared abdominal', 104),
(1143, 'niha871204', '2024-03-13 15:05:36', 'Salida', '2024-03-13', 'Examen coproparásitoscopico', 201),
(1144, 'vijt830430', '2024-03-13 15:06:08', 'Entrada', '2024-03-13', 'escalas', 202),
(1145, 'hend830710', '2024-03-13 15:06:37', 'Entrada', '2024-03-13', 'examen embriologia', 107),
(1146, 'role730219', '2024-03-13 15:08:55', 'Salida', '2024-03-13', 'farma hongos', 205),
(1147, 'role730219', '2024-03-13 15:09:16', 'Entrada', '2024-03-13', 'introducc hongos', 205),
(1148, 'jisj830314', '2024-03-13 15:47:15', 'Salida', '2024-03-13', 'BQM HEMOSTASIA I', 102),
(1149, 'meld560915', '2024-03-13 15:58:40', 'Entrada', '2024-03-13', 'examen', 602),
(1150, 'meld560915', '2024-03-13 15:59:08', 'Salida', '2024-03-13', 'examen', 602),
(1151, 'samj891219', '2024-03-13 16:12:11', 'Entrada', '2024-03-13', 'RCIU', 803),
(1152, 'jagy800714', '2024-03-13 16:12:37', 'Entrada', '2024-03-13', 'onco', 802),
(1153, 'seae840102', '2024-03-13 16:14:18', 'Salida', '2024-03-13', 'Sistema endocrino/Examen Embriología', 105),
(1154, 'role730219', '2024-03-13 16:51:26', 'Salida', '2024-03-13', 'introducc hongos', 205),
(1155, 'role730219', '2024-03-13 16:52:01', 'Entrada', '2024-03-13', 'examen Micro', 202),
(1156, 'mema491219', '2024-03-13 17:02:47', 'Entrada', '2024-03-13', 'cataboolismo aminoacidos', 101),
(1157, 'hend830710', '2024-03-13 17:02:58', 'Salida', '2024-03-13', 'examen embriologia', 107),
(1158, 'hend830710', '2024-03-13 17:03:29', 'Entrada', '2024-03-13', 'PLAN 4PARCIAL', 104),
(1159, 'vijt830430', '2024-03-13 17:06:07', 'Salida', '2024-03-13', 'escalas', 202),
(1160, 'niha871204', '2024-03-13 17:07:21', 'Entrada', '2024-03-13', 'Examen coproparásitoscopico', 203),
(1161, 'gasn841106', '2024-03-13 17:22:08', 'Salida', '2024-03-13', 'Casos clinicos', 201),
(1162, 'gasn841106', '2024-03-13 17:22:45', 'Entrada', '2024-03-13', 'examen', 201),
(1163, 'autj840405', '2024-03-13 17:25:08', 'Entrada', '2024-03-13', 'examen departamental', 204),
(1164, 'medg590324', '2024-03-13 17:43:07', 'Entrada', '2024-03-13', 'examen', 803),
(1165, 'samj891219', '2024-03-13 17:53:33', 'Salida', '2024-03-13', 'RCIU', 803),
(1166, 'samj891219', '2024-03-13 17:53:58', 'Entrada', '2024-03-13', 'Examen Bioetica', 801),
(1167, 'jagy800714', '2024-03-13 18:00:14', 'Salida', '2024-03-13', 'onco', 802),
(1168, 'gasn841106', '2024-03-13 18:49:57', 'Salida', '2024-03-13', 'examen', 201),
(1169, 'gasn841106', '2024-03-13 18:50:26', 'Entrada', '2024-03-13', 'casos clniicos', 203),
(1170, 'role730219', '2024-03-13 18:50:53', 'Salida', '2024-03-13', 'examen Micro', 202),
(1171, 'jisj830314', '2024-03-13 18:51:46', 'Entrada', '2024-03-13', 'BQM . EXAMEN', 104),
(1172, 'jisj830314', '2024-03-13 18:51:52', 'Salida', '2024-03-13', 'BQM . EXAMEN', 104),
(1173, 'eamm760103', '2024-03-13 18:53:23', 'Entrada', '2024-03-13', 'pared abdominal', 101),
(1174, 'autj840405', '2024-03-13 18:56:30', 'Salida', '2024-03-13', 'examen departamental', 204),
(1175, 'mema491219', '2024-03-13 18:57:01', 'Salida', '2024-03-13', 'cataboolismo aminoacidos', 101),
(1176, 'niha871204', '2024-03-13 18:59:05', 'Salida', '2024-03-13', 'Examen coproparásitoscopico', 203),
(1177, 'niha871204', '2024-03-13 19:00:02', 'Entrada', '2024-03-13', 'Introducción a la parasitología', 202),
(1178, 'hend830710', '2024-03-13 19:03:36', 'Salida', '2024-03-13', 'PLAN 4PARCIAL', 104),
(1179, 'hend830710', '2024-03-13 19:04:03', 'Entrada', '2024-03-13', 'plan 4parcial', 104),
(1180, 'iima800920', '2024-03-13 19:05:58', 'Entrada', '2024-03-13', 'Repaso', 107),
(1181, 'zeaj581231', '2024-03-13 19:45:15', 'Entrada', '2024-03-13', 'planes de hidratación y desequilibrio hidroelectrolítico', 801),
(1182, 'gasn841106', '2024-03-13 19:47:55', 'Salida', '2024-03-13', 'casos clniicos', 203),
(1183, 'buma811009', '2024-03-13 19:49:40', 'Entrada', '2024-03-13', 'violencia', 106),
(1184, 'eamm760103', '2024-03-13 19:55:23', 'Salida', '2024-03-13', 'pared abdominal', 101),
(1185, 'autj840405', '2024-03-13 19:58:49', 'Entrada', '2024-03-13', 'Organización de prácticas de laboratorio', 105),
(1186, 'medg590324', '2024-03-13 19:59:47', 'Salida', '2024-03-13', 'examen', 803),
(1187, 'hend830710', '2024-03-13 20:52:52', 'Salida', '2024-03-13', 'plan 4parcial', 104),
(1188, 'sarr760113', '2024-03-13 21:01:53', 'Entrada', '2024-03-13', 'entrega de escalas', 205),
(1189, 'niha871204', '2024-03-13 21:03:04', 'Salida', '2024-03-13', 'Introducción a la parasitología', 202),
(1190, 'niha871204', '2024-03-13 21:03:37', 'Entrada', '2024-03-13', 'Introducción a la parasitología', 204),
(1191, 'iima800920', '2024-03-13 21:28:47', 'Salida', '2024-03-13', 'Repaso', 107),
(1192, 'buma811009', '2024-03-13 21:32:41', 'Salida', '2024-03-13', 'violencia', 106),
(1193, 'dupa840414', '2024-03-13 22:22:30', 'Salida', '2024-03-13', 'miocarditis aguda', 604),
(1194, 'dupa840414', '2024-03-13 22:22:52', 'Entrada', '2024-03-13', 'insuficiencia cardiaca', 601),
(1195, 'niha871204', '2024-03-13 22:56:43', 'Salida', '2024-03-13', 'Introducción a la parasitología', 204),
(1196, 'rocc760824', '2024-03-13 23:40:17', 'Entrada', '2024-03-13', 'repaso', 604),
(1197, 'rocc760824', '2024-03-13 23:41:18', 'Salida', '2024-03-13', 'repaso', 604),
(1198, 'caef620208', '2024-03-14 13:00:22', 'Entrada', '2024-03-14', 'cardio', 602),
(1199, 'micl550513', '2024-03-14 13:01:04', 'Entrada', '2024-03-14', 'Revisión de escalas del 3er parcial', 103),
(1200, 'seae840102', '2024-03-14 13:17:58', 'Entrada', '2024-03-14', 'sist endocrinoi', 105),
(1201, 'cabi880908', '2024-03-14 13:27:11', 'Entrada', '2024-03-14', 'Escalas', 102),
(1202, 'eamm760103', '2024-03-14 13:30:16', 'Entrada', '2024-03-14', 'pared abdominal', 107),
(1203, 'risr880409', '2024-03-14 13:34:13', 'Entrada', '2024-03-14', 'antimicro', 204),
(1204, 'teti771011', '2024-03-14 13:52:48', 'Entrada', '2024-03-14', 'torch, anticoncepcion', 802),
(1205, 'jisj830314', '2024-03-14 14:01:05', 'Entrada', '2024-03-14', 'FARMA CEFALOSPORINAS ERA GENERACION', 201),
(1206, 'lume760114', '2024-03-14 14:05:55', 'Entrada', '2024-03-14', 'repaso postoperatorio', 1),
(1207, 'civv810404', '2024-03-14 14:19:39', 'Entrada', '2024-03-14', 'examen', 603),
(1208, 'civv810404', '2024-03-14 14:19:49', 'Salida', '2024-03-14', 'examen', 603),
(1209, 'saja910222', '2024-03-14 14:26:31', 'Salida', '2024-03-14', 'Nada', 0),
(1210, 'saja910222', '2024-03-14 14:28:07', 'Entrada', '2024-03-14', 'Nada', 0),
(1211, 'seae840102', '2024-03-14 14:55:00', 'Salida', '2024-03-14', 'sist endocrinoi', 105),
(1212, 'risr880409', '2024-03-14 14:55:15', 'Salida', '2024-03-14', 'antimicro', 204),
(1213, 'risr880409', '2024-03-14 14:55:49', 'Entrada', '2024-03-14', 'examen', 602),
(1214, 'caef620208', '2024-03-14 14:56:44', 'Salida', '2024-03-14', 'cardio', 602),
(1215, 'caef620208', '2024-03-14 14:57:08', 'Entrada', '2024-03-14', 'control prenatal', 106),
(1216, 'seae840102', '2024-03-14 14:57:39', 'Entrada', '2024-03-14', 'sistema endocrino', 101),
(1217, 'eamm760103', '2024-03-14 14:59:35', 'Salida', '2024-03-14', 'pared abdominal', 107),
(1218, 'eamm760103', '2024-03-14 15:00:00', 'Entrada', '2024-03-14', 'pared abdominal y examen de lectura critica', 104),
(1219, 'jisj830314', '2024-03-14 15:02:04', 'Salida', '2024-03-14', 'FARMA CEFALOSPORINAS ERA GENERACION', 201),
(1220, 'jisj830314', '2024-03-14 15:03:53', 'Entrada', '2024-03-14', 'farmacolgia cefalosporinas', 202),
(1221, 'lume760114', '2024-03-14 15:05:53', 'Salida', '2024-03-14', 'repaso postoperatorio', 1),
(1222, 'lume760114', '2024-03-14 15:06:14', 'Entrada', '2024-03-14', 'postoperatorio', 3),
(1223, 'role730219', '2024-03-14 15:06:46', 'Entrada', '2024-03-14', 'examen', 205),
(1224, 'cabi880908', '2024-03-14 15:06:58', 'Salida', '2024-03-14', 'Escalas', 102),
(1225, 'cabi880908', '2024-03-14 15:07:14', 'Entrada', '2024-03-14', 'escalas', 103),
(1226, 'cagl840213', '2024-03-14 15:10:04', 'Entrada', '2024-03-14', 'Revisión de examen 2a parte', 107),
(1227, 'jumm790622', '2024-03-14 15:11:48', 'Salida', '2024-03-14', 'ACUERDOS REVISON EX', 203),
(1228, 'jumm790622', '2024-03-14 15:12:34', 'Entrada', '2024-03-14', 'revision examen, acuerdos de clase', 201),
(1229, 'micl550513', '2024-03-14 15:14:38', 'Salida', '2024-03-14', 'Revisión de escalas del 3er parcial', 103),
(1230, 'buma811009', '2024-03-14 15:21:04', 'Entrada', '2024-03-14', 'violencia examen departamental', 105),
(1231, 'teti771011', '2024-03-14 15:32:36', 'Salida', '2024-03-14', 'torch, anticoncepcion', 802),
(1232, 'role730219', '2024-03-14 15:51:40', 'Salida', '2024-03-14', 'examen', 205),
(1233, 'seae840102', '2024-03-14 15:53:31', 'Salida', '2024-03-14', 'sistema endocrino', 101),
(1234, 'seae840102', '2024-03-14 15:54:12', 'Entrada', '2024-03-14', 'Examen Lectura Crítica', 102),
(1235, 'tasa600325', '2024-03-14 15:55:41', 'Entrada', '2024-03-14', 'bioetica e inicio de vida', 803),
(1236, 'medg590324', '2024-03-14 15:56:16', 'Entrada', '2024-03-14', 'examen', 205),
(1237, 'caef620208', '2024-03-14 15:58:47', 'Salida', '2024-03-14', 'control prenatal', 106),
(1238, 'caef620208', '2024-03-14 15:59:13', 'Entrada', '2024-03-14', 'control prenatal', 101),
(1239, 'jagy800714', '2024-03-14 15:59:37', 'Entrada', '2024-03-14', 'tumores snc', 802),
(1240, 'autj840405', '2024-03-14 16:01:09', 'Salida', '2024-03-14', 'Organización de prácticas de laboratorio', 105),
(1241, 'autj840405', '2024-03-14 16:01:32', 'Entrada', '2024-03-14', 'Examen departamental', 106),
(1242, 'jumm790622', '2024-03-14 16:43:49', 'Salida', '2024-03-14', 'revision examen, acuerdos de clase', 201),
(1243, 'jumm790622', '2024-03-14 16:44:26', 'Entrada', '2024-03-14', 'examen seguridad en el paciente', 202),
(1244, 'caef620208', '2024-03-14 16:53:54', 'Salida', '2024-03-14', 'control prenatal', 101),
(1245, 'caef620208', '2024-03-14 16:54:18', 'Entrada', '2024-03-14', 'control prenatal', 107),
(1246, 'repc760126', '2024-03-14 16:57:08', 'Salida', '2024-03-14', 'ABDOMEN', 103),
(1247, 'repc760126', '2024-03-14 16:57:36', 'Entrada', '2024-03-14', 'abdomen', 105),
(1248, 'role730219', '2024-03-14 16:58:08', 'Entrada', '2024-03-14', 'examen de calidad', 201),
(1249, 'lume760114', '2024-03-14 16:58:20', 'Salida', '2024-03-14', 'postoperatorio', 3),
(1250, 'lume760114', '2024-03-14 16:58:40', 'Entrada', '2024-03-14', 'examen calidad', 3),
(1251, 'mema491219', '2024-03-14 17:00:41', 'Entrada', '2024-03-14', 'catabolismo aminoacidos', 103),
(1252, 'niha871204', '2024-03-14 17:02:30', 'Entrada', '2024-03-14', 'Examen coproprasitoscopico', 204),
(1253, 'risr880409', '2024-03-14 17:02:44', 'Salida', '2024-03-14', 'examen', 602),
(1254, 'seae840102', '2024-03-14 17:06:07', 'Salida', '2024-03-14', 'Examen Lectura Crítica', 102),
(1255, 'cabi880908', '2024-03-14 17:06:23', 'Salida', '2024-03-14', 'escalas', 103),
(1256, 'cabi880908', '2024-03-14 17:06:41', 'Entrada', '2024-03-14', 'escalas', 102),
(1257, 'eamm760103', '2024-03-14 17:11:16', 'Salida', '2024-03-14', 'pared abdominal y examen de lectura critica', 104),
(1258, 'eamm760103', '2024-03-14 17:12:14', 'Entrada', '2024-03-14', 'pared abdominal y diseccion', 101),
(1259, 'vijt830430', '2024-03-14 17:19:18', 'Entrada', '2024-03-14', 'escalas', 202),
(1260, 'vijt830430', '2024-03-14 17:19:28', 'Salida', '2024-03-14', 'escalas', 202),
(1261, 'vijt830430', '2024-03-14 17:19:53', 'Entrada', '2024-03-14', 'escalas', 204),
(1262, 'vijt830430', '2024-03-14 17:20:07', 'Salida', '2024-03-14', 'escalas', 204),
(1263, 'gasn841106', '2024-03-14 17:20:37', 'Entrada', '2024-03-14', 'casos clinicos', 203),
(1264, 'cagl840213', '2024-03-14 17:22:23', 'Salida', '2024-03-14', 'Revisión de examen 2a parte', 107),
(1265, 'jisj830314', '2024-03-14 17:28:16', 'Salida', '2024-03-14', 'farmacolgia cefalosporinas', 202),
(1266, 'dims620805', '2024-03-14 17:42:57', 'Salida', '2024-03-14', 'asma', 601),
(1267, 'dims620805', '2024-03-14 17:44:02', 'Entrada', '2024-03-14', 'examen', 205),
(1268, 'jisj830314', '2024-03-14 17:49:26', 'Entrada', '2024-03-14', 'NEUMOLOGIA ENF PULMONAR INTERSTICIAL', 602),
(1269, 'caef620208', '2024-03-14 17:57:56', 'Salida', '2024-03-14', 'control prenatal', 107),
(1270, 'jagy800714', '2024-03-14 18:00:11', 'Salida', '2024-03-14', 'tumores snc', 802),
(1271, 'lume760114', '2024-03-14 18:00:48', 'Salida', '2024-03-14', 'examen calidad', 3),
(1272, 'tasa600325', '2024-03-14 18:01:15', 'Salida', '2024-03-14', 'bioetica e inicio de vida', 803),
(1273, 'buma811009', '2024-03-14 18:10:36', 'Salida', '2024-03-14', 'violencia examen departamental', 105),
(1274, 'buma811009', '2024-03-14 18:11:22', 'Entrada', '2024-03-14', 'FACTORES BIOLOGICOS Y CLASIFICACION TIPOS DE VIOLENCIA', 104),
(1275, 'hend830710', '2024-03-14 18:12:10', 'Entrada', '2024-03-14', 'PLAN DE 4TO PARCIAL', 107),
(1276, 'saja910222', '2024-03-14 18:21:46', 'Salida', '2024-03-14', 'Nada', 0),
(1277, 'dims620805', '2024-03-14 18:36:27', 'Salida', '2024-03-14', 'examen', 205),
(1278, 'medg590324', '2024-03-14 18:41:55', 'Salida', '2024-03-14', 'examen', 205),
(1279, 'medg590324', '2024-03-14 18:42:24', 'Entrada', '2024-03-14', 'examen', 803),
(1280, 'zeaj581231', '2024-03-14 18:45:32', 'Salida', '2024-03-14', 'planes de hidratación y desequilibrio hidroelectrolítico', 801),
(1281, 'zeaj581231', '2024-03-14 18:46:25', 'Entrada', '2024-03-14', 'desequilibrio hidroelectrolítico y parasitosis', 801),
(1282, 'buma811009', '2024-03-14 18:47:41', 'Salida', '2024-03-14', 'FACTORES BIOLOGICOS Y CLASIFICACION TIPOS DE VIOLENCIA', 104),
(1283, 'jumm790622', '2024-03-14 18:50:10', 'Salida', '2024-03-14', 'examen seguridad en el paciente', 202),
(1284, 'repc760126', '2024-03-14 18:53:22', 'Salida', '2024-03-14', 'abdomen', 105),
(1285, 'repc760126', '2024-03-14 18:53:59', 'Entrada', '2024-03-14', 'abdomen', 103),
(1286, 'caef620208', '2024-03-14 18:54:40', 'Entrada', '2024-03-14', 'ginecologia', 203),
(1287, 'mema491219', '2024-03-14 18:57:14', 'Salida', '2024-03-14', 'catabolismo aminoacidos', 103),
(1288, 'niha871204', '2024-03-14 18:59:03', 'Salida', '2024-03-14', 'Examen coproprasitoscopico', 204),
(1289, 'niha871204', '2024-03-14 18:59:39', 'Entrada', '2024-03-14', 'Examen coproparasitoscopico', 202),
(1290, 'role730219', '2024-03-14 19:00:47', 'Salida', '2024-03-14', 'examen de calidad', 201),
(1291, 'role730219', '2024-03-14 19:01:09', 'Entrada', '2024-03-14', 'antifungicos', 205),
(1292, 'cabi880908', '2024-03-14 19:07:04', 'Salida', '2024-03-14', 'escalas', 102),
(1293, 'cabi880908', '2024-03-14 19:07:21', 'Entrada', '2024-03-14', 'escalas', 106),
(1294, 'gasn841106', '2024-03-14 19:07:33', 'Salida', '2024-03-14', 'casos clinicos', 203),
(1295, 'gasn841106', '2024-03-14 19:07:54', 'Entrada', '2024-03-14', 'casos clinicos', 201),
(1296, 'autj840405', '2024-03-14 19:29:24', 'Salida', '2024-03-14', 'Examen departamental', 106),
(1297, 'autj840405', '2024-03-14 19:30:06', 'Entrada', '2024-03-14', 'Introducción parasitología', 204),
(1298, '202401', '2024-03-14 19:41:19', 'Salida', '2024-03-14', 'Nada', 0),
(1299, '202401', '2024-03-14 19:41:26', 'Entrada', '2024-03-14', 'Nada', 0),
(1300, '202401', '2024-03-14 19:41:35', 'Salida', '2024-03-14', 'Nada', 0),
(1301, '202401', '2024-03-14 19:41:43', 'Entrada', '2024-03-14', 'Nada', 0),
(1302, '202401', '2024-03-14 19:42:55', 'Salida', '2024-03-14', 'Nada', 0),
(1303, '202401', '2024-03-14 19:43:08', 'Entrada', '2024-03-14', 'sdfsdfsdfsdfsdfs', 201),
(1304, '202401', '2024-03-14 19:43:15', 'Salida', '2024-03-14', 'sdfsdfsdfsdfsdfs', 201),
(1305, '202401', '2024-03-14 19:43:45', 'Entrada', '2024-03-14', 'jojojjojojojoj', 201),
(1306, '202401', '2024-03-14 19:43:53', 'Salida', '2024-03-14', 'jojojjojojojoj', 201),
(1307, '202401', '2024-03-14 19:44:11', 'Entrada', '2024-03-14', 'piopkpkpkkpokk', 202),
(1308, 'repc760126', '2024-03-14 19:51:33', 'Salida', '2024-03-14', 'abdomen', 103),
(1309, 'caef620208', '2024-03-14 19:55:36', 'Salida', '2024-03-14', 'ginecologia', 203),
(1310, 'caef620208', '2024-03-14 19:56:24', 'Entrada', '2024-03-14', 'control prenatal', 103),
(1311, 'hend830710', '2024-03-14 20:01:14', 'Salida', '2024-03-14', 'PLAN DE 4TO PARCIAL', 107),
(1312, 'jisj830314', '2024-03-14 20:01:51', 'Salida', '2024-03-14', 'NEUMOLOGIA ENF PULMONAR INTERSTICIAL', 602),
(1313, 'medg590324', '2024-03-14 20:02:28', 'Salida', '2024-03-14', 'examen', 803),
(1314, 'role730219', '2024-03-14 20:08:34', 'Salida', '2024-03-14', 'antifungicos', 205),
(1315, 'role730219', '2024-03-14 20:08:57', 'Entrada', '2024-03-14', 'farma hongos', 203),
(1316, 'eamm760103', '2024-03-14 20:09:08', 'Salida', '2024-03-14', 'pared abdominal y diseccion', 101),
(1317, 'dupa840414', '2024-03-14 20:38:02', 'Salida', '2024-03-14', 'insuficiencia cardiaca', 601),
(1318, 'dupa840414', '2024-03-14 20:38:22', 'Entrada', '2024-03-14', 'insuficiencia cardiaca CRONICA', 604),
(1319, 'gasn841106', '2024-03-14 20:49:18', 'Salida', '2024-03-14', 'casos clinicos', 201),
(1320, 'zeaj581231', '2024-03-14 20:59:56', 'Salida', '2024-03-14', 'desequilibrio hidroelectrolítico y parasitosis', 801),
(1321, 'caef620208', '2024-03-14 21:00:55', 'Salida', '2024-03-14', 'control prenatal', 103),
(1322, 'niha871204', '2024-03-14 21:02:56', 'Salida', '2024-03-14', 'Examen coproparasitoscopico', 202),
(1323, 'niha871204', '2024-03-14 21:03:40', 'Entrada', '2024-03-14', 'Examen coproparasitoscopico', 205),
(1324, 'role730219', '2024-03-14 21:29:24', 'Salida', '2024-03-14', 'farma hongos', 203),
(1325, 'niha871204', '2024-03-14 22:57:00', 'Salida', '2024-03-14', 'Examen coproparasitoscopico', 205),
(1326, 'remm851123', '2024-03-14 22:57:11', 'Salida', '2024-03-14', 'TUBO DIGESTIVO II', 104),
(1327, 'remm851123', '2024-03-14 22:57:36', 'Entrada', '2024-03-14', 'SISTEMA DIGESTIVO.', 106),
(1328, 'remm851123', '2024-03-14 22:58:13', 'Salida', '2024-03-14', 'SISTEMA DIGESTIVO.', 106),
(1329, 'medg590324', '2024-03-15 13:05:19', 'Entrada', '2024-03-15', 'hipo', 101),
(1330, 'caef620208', '2024-03-15 13:05:45', 'Entrada', '2024-03-15', 'cardio', 601),
(1331, 'meld560915', '2024-03-15 13:06:15', 'Entrada', '2024-03-15', 'hipo', 101),
(1332, 'meld560915', '2024-03-15 13:06:33', 'Salida', '2024-03-15', 'hipo', 101),
(1333, 'medg590324', '2024-03-15 13:06:52', 'Salida', '2024-03-15', 'hipo', 101),
(1334, 'hend830710', '2024-03-15 13:08:46', 'Entrada', '2024-03-15', 'FORMACION DE CAVIODADES CORPORALES', 104),
(1335, 'mema491219', '2024-03-15 13:12:31', 'Entrada', '2024-03-15', 'hipo', 101),
(1336, 'gasn841106', '2024-03-15 13:14:08', 'Entrada', '2024-03-15', 'ESCALAS', 201),
(1337, 'eamm760103', '2024-03-15 13:34:04', 'Entrada', '2024-03-15', 'pared abdominal', 107),
(1338, 'jumm790622', '2024-03-15 13:57:38', 'Entrada', '2024-03-15', 'acuerdos de clase, autoinmunidad', 204),
(1339, 'jisj830314', '2024-03-15 13:58:18', 'Entrada', '2024-03-15', 'FARMA CEFALOSPORNIAS TERCERA GENERACION', 202),
(1340, 'seae840102', '2024-03-15 14:01:06', 'Entrada', '2024-03-15', 'Sistema endocrino', 103),
(1341, 'peba570905', '2024-03-15 14:52:33', 'Entrada', '2024-03-15', 'Piramide poblacionall de salud', 106),
(1342, 'caef620208', '2024-03-15 14:54:09', 'Salida', '2024-03-15', 'cardio', 601),
(1343, 'jisj830314', '2024-03-15 14:57:43', 'Salida', '2024-03-15', 'FARMA CEFALOSPORNIAS TERCERA GENERACION', 202),
(1344, 'jisj830314', '2024-03-15 14:58:12', 'Entrada', '2024-03-15', 'FARMA - CEFALOSPORINAS DE TERCERA GENERACION', 201),
(1345, 'cagl840213', '2024-03-15 15:00:16', 'Entrada', '2024-03-15', 'SISTEMA ENDOCRINO: INTRODUCCIÓN', 107),
(1346, 'buma811009', '2024-03-15 15:01:19', 'Entrada', '2024-03-15', 'AUTORES FACTORES PSICOLOGICOS VIOLENCIA', 105),
(1347, 'buma811009', '2024-03-15 15:01:33', 'Salida', '2024-03-15', 'AUTORES FACTORES PSICOLOGICOS VIOLENCIA', 105),
(1348, 'buma811009', '2024-03-15 15:02:11', 'Entrada', '2024-03-15', 'EXAMEN DEPARTEMENTAL /DEF. ESQUISOFRENIA', 602),
(1349, 'eamm760103', '2024-03-15 15:03:03', 'Salida', '2024-03-15', 'pared abdominal', 107),
(1350, 'eamm760103', '2024-03-15 15:03:28', 'Entrada', '2024-03-15', 'pared abdominal, examen de informatica biomedica', 102),
(1351, 'vara600209', '2024-03-15 15:09:08', 'Entrada', '2024-03-15', 'unidad 5', 202),
(1352, 'hend830710', '2024-03-15 15:09:24', 'Salida', '2024-03-15', 'FORMACION DE CAVIODADES CORPORALES', 104),
(1353, 'hend830710', '2024-03-15 15:09:52', 'Entrada', '2024-03-15', 'FORMACION DE CAVIDADES', 105),
(1354, 'gasn841106', '2024-03-15 15:20:17', 'Salida', '2024-03-15', 'ESCALAS', 201),
(1355, 'gasn841106', '2024-03-15 15:20:39', 'Entrada', '2024-03-15', 'ESCALAS', 203),
(1356, 'seae840102', '2024-03-15 15:56:00', 'Salida', '2024-03-15', 'Sistema endocrino', 103),
(1357, 'seae840102', '2024-03-15 15:56:42', 'Entrada', '2024-03-15', 'Examen IBC', 101),
(1358, 'cabi880908', '2024-03-15 15:56:54', 'Salida', '2024-03-15', 'escalas', 106),
(1359, 'cabi880908', '2024-03-15 15:57:25', 'Entrada', '2024-03-15', 'Toma papanicolaou y colocación DIU', 803),
(1360, 'cabi880908', '2024-03-15 15:57:33', 'Salida', '2024-03-15', 'Toma papanicolaou y colocación DIU', 803),
(1361, 'aall860913', '2024-03-15 15:58:26', 'Entrada', '2024-03-15', 'La medicina en el renacimiento', 802),
(1362, 'role730219', '2024-03-15 16:01:35', 'Entrada', '2024-03-15', 'antifungicos', 205),
(1363, 'risr880409', '2024-03-15 16:02:20', 'Entrada', '2024-03-15', 'antimicrobianos', 204),
(1364, 'jumm790622', '2024-03-15 16:02:41', 'Salida', '2024-03-15', 'acuerdos de clase, autoinmunidad', 204),
(1365, 'samj891219', '2024-03-15 16:10:48', 'Salida', '2024-03-15', 'Examen Bioetica', 801),
(1366, 'samj891219', '2024-03-15 16:11:13', 'Entrada', '2024-03-15', 'Diabetes gestacional', 803),
(1367, 'buma811009', '2024-03-15 16:24:53', 'Salida', '2024-03-15', 'EXAMEN DEPARTEMENTAL /DEF. ESQUISOFRENIA', 602),
(1368, 'gasn841106', '2024-03-15 16:48:10', 'Salida', '2024-03-15', 'ESCALAS', 203),
(1369, 'mema491219', '2024-03-15 16:49:28', 'Salida', '2024-03-15', 'hipo', 101),
(1370, 'mema491219', '2024-03-15 16:50:03', 'Entrada', '2024-03-15', 'hiperamonemia', 103),
(1371, 'dims620805', '2024-03-15 16:55:22', 'Entrada', '2024-03-15', 'cuidado prenatal', 201),
(1372, 'jumm790622', '2024-03-15 17:00:19', 'Entrada', '2024-03-15', 'Revisión departamental, acuerdos de clase', 203),
(1373, 'peba570905', '2024-03-15 17:00:59', 'Salida', '2024-03-15', 'Piramide poblacionall de salud', 106),
(1374, 'peiv570709', '2024-03-15 17:01:59', 'Entrada', '2024-03-15', 'genero', 202),
(1375, 'vara600209', '2024-03-15 17:02:13', 'Salida', '2024-03-15', 'unidad 5', 202),
(1376, 'repc760126', '2024-03-15 17:02:43', 'Entrada', '2024-03-15', 'abdomen', 105),
(1377, 'hend830710', '2024-03-15 17:36:29', 'Salida', '2024-03-15', 'FORMACION DE CAVIDADES', 105),
(1378, 'samj891219', '2024-03-15 17:45:44', 'Salida', '2024-03-15', 'Diabetes gestacional', 803),
(1379, 'samj891219', '2024-03-15 17:46:03', 'Entrada', '2024-03-15', 'EXAMEN', 801),
(1380, 'jisj830314', '2024-03-15 17:46:51', 'Salida', '2024-03-15', 'FARMA - CEFALOSPORINAS DE TERCERA GENERACION', 201),
(1381, 'jisj830314', '2024-03-15 17:47:33', 'Entrada', '2024-03-15', 'LAXANTES', 202),
(1382, 'aall860913', '2024-03-15 17:55:04', 'Salida', '2024-03-15', 'La medicina en el renacimiento', 802),
(1383, 'aall860913', '2024-03-15 17:55:40', 'Entrada', '2024-03-15', 'Aplicación de examen', 803),
(1384, 'peba570905', '2024-03-15 17:56:17', 'Entrada', '2024-03-15', 'piramide poblacional', 104),
(1385, 'dims620805', '2024-03-15 17:57:00', 'Salida', '2024-03-15', 'cuidado prenatal', 201),
(1386, 'risr880409', '2024-03-15 17:59:23', 'Salida', '2024-03-15', 'antimicrobianos', 204),
(1387, 'role730219', '2024-03-15 17:59:44', 'Salida', '2024-03-15', 'antifungicos', 205),
(1388, 'role730219', '2024-03-15 18:00:05', 'Entrada', '2024-03-15', 'revision', 603),
(1389, 'seae840102', '2024-03-15 18:04:02', 'Salida', '2024-03-15', 'Examen IBC', 101),
(1390, 'seae840102', '2024-03-15 18:04:27', 'Entrada', '2024-03-15', 'Sistema endocrino', 102),
(1391, 'cagl840213', '2024-03-15 18:06:26', 'Salida', '2024-03-15', 'SISTEMA ENDOCRINO: INTRODUCCIÓN', 107),
(1392, 'eamm760103', '2024-03-15 18:11:39', 'Salida', '2024-03-15', 'pared abdominal, examen de informatica biomedica', 102),
(1393, 'eamm760103', '2024-03-15 18:12:01', 'Entrada', '2024-03-15', 'pared abdominal', 106),
(1394, 'dims620805', '2024-03-15 18:53:50', 'Entrada', '2024-03-15', 'cuidados prenatales', 202),
(1395, 'mema491219', '2024-03-15 18:54:03', 'Salida', '2024-03-15', 'hiperamonemia', 103),
(1396, 'jumm790622', '2024-03-15 18:54:32', 'Salida', '2024-03-15', 'Revisión departamental, acuerdos de clase', 203),
(1397, 'jisj830314', '2024-03-15 18:56:31', 'Salida', '2024-03-15', 'LAXANTES', 202),
(1398, 'peiv570709', '2024-03-15 19:05:56', 'Salida', '2024-03-15', 'genero', 202),
(1399, 'peiv570709', '2024-03-15 19:06:26', 'Entrada', '2024-03-15', 'genero', 204),
(1400, 'seae840102', '2024-03-15 19:38:16', 'Salida', '2024-03-15', 'Sistema endocrino', 102),
(1401, 'peba570905', '2024-03-15 19:41:16', 'Salida', '2024-03-15', 'piramide poblacional', 104),
(1402, 'peba570905', '2024-03-15 19:42:35', 'Entrada', '2024-03-15', 'piramide poblacio ( clase adelantada)', 102),
(1403, 'iima800920', '2024-03-15 19:49:38', 'Entrada', '2024-03-15', 'repaso', 103),
(1404, 'dims620805', '2024-03-15 19:57:50', 'Salida', '2024-03-15', 'cuidados prenatales', 202),
(1405, 'samj891219', '2024-03-15 19:58:39', 'Salida', '2024-03-15', 'EXAMEN', 801),
(1406, 'aall860913', '2024-03-15 20:01:28', 'Salida', '2024-03-15', 'Aplicación de examen', 803),
(1407, 'aall860913', '2024-03-15 20:01:53', 'Entrada', '2024-03-15', 'La medicina en el renacimiento', 801),
(1408, 'eamm760103', '2024-03-15 20:02:38', 'Salida', '2024-03-15', 'pared abdominal', 106),
(1409, 'role730219', '2024-03-15 20:03:26', 'Salida', '2024-03-15', 'revision', 603),
(1410, 'role730219', '2024-03-15 20:03:44', 'Entrada', '2024-03-15', 'antigungicos', 203),
(1411, '202401', '2024-03-15 21:06:24', 'Salida', '2024-03-15', 'piopkpkpkkpokk', 202),
(1412, 'role730219', '2024-03-15 21:40:15', 'Salida', '2024-03-15', 'antigungicos', 203),
(1413, 'peba570905', '2024-03-15 21:41:55', 'Salida', '2024-03-15', 'piramide poblacio ( clase adelantada)', 102),
(1414, 'aall860913', '2024-03-15 21:42:22', 'Salida', '2024-03-15', 'La medicina en el renacimiento', 801),
(1415, 'rocc760824', '2024-03-15 22:08:23', 'Entrada', '2024-03-15', 'leucemias', 603),
(1416, 'remm851123', '2024-03-15 22:23:31', 'Entrada', '2024-03-15', 'TUBO DIGESTIVO', 104),
(1417, 'remm851123', '2024-03-15 22:23:44', 'Salida', '2024-03-15', 'TUBO DIGESTIVO', 104),
(1418, '202401', '2024-03-16 13:37:37', 'Entrada', '2024-03-16', 'exposición', 101),
(1419, 'jisj830314', '2024-03-16 14:16:57', 'Entrada', '2024-03-16', 'farmacologia: quimioterapia antimicrobiana', 202),
(1420, 'jisj830314', '2024-03-16 16:45:16', 'Salida', '2024-03-16', 'farmacologia: quimioterapia antimicrobiana', 202),
(1421, 'jisj830314', '2024-03-16 16:46:06', 'Entrada', '2024-03-16', 'neumología: tromboembolia pulmonar', 602),
(1422, '202401', '2024-03-16 17:05:33', 'Salida', '2024-03-16', 'exposición', 101),
(1423, 'folm630802', '2024-03-16 17:10:05', 'Entrada', '2024-03-16', 'Agentes ergonomicos', 803),
(1424, 'folm630802', '2024-03-16 17:10:23', 'Salida', '2024-03-16', 'Agentes ergonomicos', 803),
(1425, 'folm630802', '2024-03-16 17:11:13', 'Entrada', '2024-03-16', 'Agentes ergonómicos', 801),
(1426, 'folm630802', '2024-03-16 17:11:22', 'Salida', '2024-03-16', 'Agentes ergonómicos', 801),
(1427, 'folm630802', '2024-03-16 17:11:53', 'Entrada', '2024-03-16', 'Agentes ergonomicos', 802),
(1428, 'folm630802', '2024-03-16 17:12:00', 'Salida', '2024-03-16', 'Agentes ergonomicos', 802),
(1429, 'jisj830314', '2024-03-16 18:01:44', 'Salida', '2024-03-16', 'neumología: tromboembolia pulmonar', 602),
(1430, 'jisj830314', '2024-03-16 18:02:47', 'Entrada', '2024-03-16', 'FARMACOLOGIA TERAPEUTICA ESCALAS', 604),
(1431, 'jisj830314', '2024-03-16 18:08:54', 'Salida', '2024-03-16', 'FARMACOLOGIA TERAPEUTICA ESCALAS', 604),
(1432, 'micl550513', '2024-03-19 12:59:47', 'Entrada', '2024-03-19', 'Funciones esenciales de la salud pública', 101),
(1433, 'lume760114', '2024-03-19 13:03:48', 'Entrada', '2024-03-19', 'respuesta metabolica', 1),
(1434, 'jisj830314', '2024-03-19 13:05:19', 'Entrada', '2024-03-19', 'BQM - HEMOSTASIA I', 102),
(1435, 'rava891121', '2024-03-19 13:05:50', 'Entrada', '2024-03-19', 'Análisis de lectura', 106),
(1436, 'vijt830430', '2024-03-19 13:08:40', 'Entrada', '2024-03-19', 'hormonas', 202),
(1437, 'cabi880908', '2024-03-19 13:24:20', 'Entrada', '2024-03-19', 'Sistema digestivo', 102),
(1438, 'eamm760103', '2024-03-19 13:30:54', 'Entrada', '2024-03-19', 'peritoneo', 107),
(1439, 'risr880409', '2024-03-19 13:34:15', 'Entrada', '2024-03-19', 'icc', 602),
(1440, 'teti771011', '2024-03-19 14:01:01', 'Entrada', '2024-03-19', 'anticoncepcion', 802),
(1441, 'civv810404', '2024-03-19 14:01:36', 'Entrada', '2024-03-19', 'insuficiencia cardiaca.generalidades', 603),
(1442, 'civv810404', '2024-03-19 14:01:45', 'Salida', '2024-03-19', 'insuficiencia cardiaca.generalidades', 603),
(1443, 'lume760114', '2024-03-19 14:06:03', 'Salida', '2024-03-19', 'respuesta metabolica', 1),
(1444, 'seae840102', '2024-03-19 14:11:12', 'Entrada', '2024-03-19', 'Sistema endocrino', 105),
(1445, 'caef620208', '2024-03-19 14:48:59', 'Entrada', '2024-03-19', 'exploracion ginecoostetrica cecam', 105),
(1446, 'jisj830314', '2024-03-19 14:50:45', 'Salida', '2024-03-19', 'BQM - HEMOSTASIA I', 102),
(1447, 'cabi880908', '2024-03-19 14:58:09', 'Salida', '2024-03-19', 'Sistema digestivo', 102),
(1448, 'cabi880908', '2024-03-19 14:58:35', 'Entrada', '2024-03-19', 'Sistema digestivo', 106),
(1449, 'micl550513', '2024-03-19 15:01:11', 'Salida', '2024-03-19', 'Funciones esenciales de la salud pública', 101),
(1450, 'seae840102', '2024-03-19 15:03:55', 'Salida', '2024-03-19', 'Sistema endocrino', 105),
(1451, 'seae840102', '2024-03-19 15:04:13', 'Entrada', '2024-03-19', 'Sistema endocrino', 103),
(1452, 'autj840405', '2024-03-19 15:04:24', 'Salida', '2024-03-19', 'Introducción parasitología', 204),
(1453, 'autj840405', '2024-03-19 15:04:51', 'Entrada', '2024-03-19', 'Introducción a la parasitología', 203),
(1454, 'vijt830430', '2024-03-19 15:05:04', 'Salida', '2024-03-19', 'hormonas', 202),
(1455, 'vijt830430', '2024-03-19 15:06:33', 'Entrada', '2024-03-19', 'hormonas', 204),
(1456, 'eamm760103', '2024-03-19 15:07:15', 'Salida', '2024-03-19', 'peritoneo', 107),
(1457, 'eamm760103', '2024-03-19 15:07:32', 'Entrada', '2024-03-19', 'peritoneo', 104),
(1458, 'risr880409', '2024-03-19 15:08:52', 'Salida', '2024-03-19', 'icc', 602),
(1459, 'risr880409', '2024-03-19 15:09:16', 'Entrada', '2024-03-19', 'b nlacta', 204),
(1460, 'role730219', '2024-03-19 15:09:41', 'Entrada', '2024-03-19', 'antifungicos', 205),
(1461, 'buma811009', '2024-03-19 15:21:18', 'Entrada', '2024-03-19', 'violencia facotres sociales psicologicos', 101102),
(1462, 'ripa780511', '2024-03-19 15:21:42', 'Entrada', '2024-03-19', 'otitis', 602),
(1463, 'caef620208', '2024-03-19 15:54:32', 'Salida', '2024-03-19', 'exploracion ginecoostetrica cecam', 105),
(1464, 'repc760126', '2024-03-19 15:56:38', 'Salida', '2024-03-19', 'abdomen', 105),
(1465, 'repc760126', '2024-03-19 15:57:01', 'Entrada', '2024-03-19', 'perine', 105),
(1466, 'medg590324', '2024-03-19 15:57:52', 'Entrada', '2024-03-19', 'cance4r', 205),
(1467, 'vijt830430', '2024-03-19 16:01:03', 'Salida', '2024-03-19', 'hormonas', 204),
(1468, 'role730219', '2024-03-19 16:01:48', 'Salida', '2024-03-19', 'antifungicos', 205),
(1469, 'jagy800714', '2024-03-19 16:04:29', 'Entrada', '2024-03-19', 'dolor abdominal', 802),
(1470, 'jisj830314', '2024-03-19 16:28:49', 'Entrada', '2024-03-19', 'FARMA - INHIBIDORES DE LA 50 S RIBOSOMAL', 201),
(1471, 'seae840102', '2024-03-19 16:44:10', 'Salida', '2024-03-19', 'Sistema endocrino', 103),
(1472, 'civv810404', '2024-03-19 16:44:31', 'Entrada', '2024-03-19', 'ejemplo de checada', 0),
(1473, 'civv810404', '2024-03-19 16:44:38', 'Salida', '2024-03-19', 'ejemplo de checada', 0),
(1474, 'civv810404', '2024-03-19 16:46:33', 'Entrada', '2024-03-19', 'ejemplo de chevada', 0),
(1475, 'civv810404', '2024-03-19 16:46:46', 'Salida', '2024-03-19', 'ejemplo de chevada', 0),
(1476, 'caef620208', '2024-03-19 16:50:03', 'Entrada', '2024-03-19', 'exploracion ginecoosbtetrica', 104),
(1477, 'risr880409', '2024-03-19 16:53:11', 'Salida', '2024-03-19', 'b nlacta', 204),
(1478, 'rava891121', '2024-03-19 16:57:47', 'Salida', '2024-03-19', 'Análisis de lectura', 106),
(1479, 'buma811009', '2024-03-19 16:58:07', 'Salida', '2024-03-19', 'violencia facotres sociales psicologicos', 101102),
(1480, 'buma811009', '2024-03-19 16:58:44', 'Entrada', '2024-03-19', 'violencia factores psicosociales', 107),
(1481, 'teti771011', '2024-03-19 16:58:58', 'Salida', '2024-03-19', 'anticoncepcion', 802),
(1482, 'eamm760103', '2024-03-19 16:59:04', 'Salida', '2024-03-19', 'peritoneo', 104),
(1483, 'eamm760103', '2024-03-19 16:59:27', 'Entrada', '2024-03-19', 'peritoneo', 106),
(1484, 'jumm790622', '2024-03-19 17:08:46', 'Entrada', '2024-03-19', 'autoinmunidad', 202),
(1485, 'mema491219', '2024-03-19 17:09:54', 'Entrada', '2024-03-19', 'ciclo alanina glucosa', 103),
(1486, 'autj840405', '2024-03-19 17:10:54', 'Salida', '2024-03-19', 'Introducción a la parasitología', 203),
(1487, 'autj840405', '2024-03-19 17:11:25', 'Entrada', '2024-03-19', 'Digestión y absorción de proteínas', 105),
(1488, 'role730219', '2024-03-19 17:12:11', 'Entrada', '2024-03-19', 'parasitologia', 201),
(1489, 'cabi880908', '2024-03-19 17:12:56', 'Salida', '2024-03-19', 'Sistema digestivo', 106),
(1490, 'cabi880908', '2024-03-19 17:13:26', 'Entrada', '2024-03-19', 'Sistema digestivo', 101),
(1491, 'jisj830314', '2024-03-19 17:15:23', 'Salida', '2024-03-19', 'FARMA - INHIBIDORES DE LA 50 S RIBOSOMAL', 201),
(1492, 'jisj830314', '2024-03-19 17:15:44', 'Entrada', '2024-03-19', 'BQM. HEMOSTADSIA PAREDV VASCULAR', 102),
(1493, 'ripa780511', '2024-03-19 17:16:58', 'Salida', '2024-03-19', 'otitis', 602),
(1494, 'ripa780511', '2024-03-19 17:17:19', 'Entrada', '2024-03-19', 'OTITIS', 604),
(1495, 'gasn841106', '2024-03-19 17:22:41', 'Entrada', '2024-03-19', 'EQUILIBRIO ACIDO BASE', 203),
(1496, 'caef620208', '2024-03-19 17:57:20', 'Salida', '2024-03-19', 'exploracion ginecoosbtetrica', 104),
(1497, 'caef620208', '2024-03-19 17:58:19', 'Entrada', '2024-03-19', 'EXPLORACION GINECOLOGIA', 204),
(1498, 'medg590324', '2024-03-19 17:59:03', 'Salida', '2024-03-19', 'cance4r', 205),
(1499, 'medg590324', '2024-03-19 17:59:36', 'Entrada', '2024-03-19', 'GASTROENTERITIS', 803),
(1500, 'jagy800714', '2024-03-19 18:01:42', 'Salida', '2024-03-19', 'dolor abdominal', 802),
(1501, 'jisj830314', '2024-03-19 18:41:10', 'Salida', '2024-03-19', 'BQM. HEMOSTADSIA PAREDV VASCULAR', 102),
(1502, 'zeaj581231', '2024-03-19 18:42:49', 'Entrada', '2024-03-19', 'PARASITOSIS', 801),
(1503, 'cabi880908', '2024-03-19 18:43:06', 'Salida', '2024-03-19', 'Sistema digestivo', 101),
(1504, 'peiv570709', '2024-03-19 18:44:14', 'Salida', '2024-03-19', 'genero', 204),
(1505, 'peiv570709', '2024-03-19 18:44:46', 'Entrada', '2024-03-19', 'COMUNIUCACION', 202),
(1506, 'gasn841106', '2024-03-19 18:51:49', 'Salida', '2024-03-19', 'EQUILIBRIO ACIDO BASE', 203),
(1507, 'gasn841106', '2024-03-19 18:52:18', 'Entrada', '2024-03-19', 'EQUILIBRIO ACIDO BASE', 201),
(1508, 'rava891121', '2024-03-19 18:53:35', 'Entrada', '2024-03-19', 'Práctica de laboratorio', 107),
(1509, 'caef620208', '2024-03-19 18:55:12', 'Salida', '2024-03-19', 'EXPLORACION GINECOLOGIA', 204),
(1510, 'buma811009', '2024-03-19 18:59:57', 'Salida', '2024-03-19', 'violencia factores psicosociales', 107),
(1511, 'mema491219', '2024-03-19 19:00:12', 'Salida', '2024-03-19', 'ciclo alanina glucosa', 103),
(1512, 'repc760126', '2024-03-19 19:00:30', 'Salida', '2024-03-19', 'perine', 105),
(1513, 'repc760126', '2024-03-19 19:01:00', 'Entrada', '2024-03-19', 'perine', 103),
(1514, 'eamm760103', '2024-03-19 19:01:34', 'Salida', '2024-03-19', 'peritoneo', 106),
(1515, 'eamm760103', '2024-03-19 19:01:51', 'Entrada', '2024-03-19', 'peritoneo', 102),
(1516, 'autj840405', '2024-03-19 19:02:03', 'Salida', '2024-03-19', 'Digestión y absorción de proteínas', 105),
(1517, 'autj840405', '2024-03-19 19:02:28', 'Entrada', '2024-03-19', 'Digestión y absorción de proteínas', 106),
(1518, 'ripa780511', '2024-03-19 19:05:07', 'Salida', '2024-03-19', 'OTITIS', 604),
(1519, 'jumm790622', '2024-03-19 19:06:06', 'Salida', '2024-03-19', 'autoinmunidad', 202),
(1520, 'role730219', '2024-03-19 19:13:25', 'Salida', '2024-03-19', 'parasitologia', 201),
(1521, 'role730219', '2024-03-19 19:14:04', 'Entrada', '2024-03-19', 'aplicacion de examen especial y tema antimicoticos', 203),
(1522, 'caef620208', '2024-03-19 19:50:42', 'Entrada', '2024-03-19', 'ginecoostetricia', 102),
(1523, 'dims620805', '2024-03-19 19:52:19', 'Entrada', '2024-03-19', 'asma', 601),
(1524, 'medg590324', '2024-03-19 19:58:38', 'Salida', '2024-03-19', 'GASTROENTERITIS', 803),
(1525, 'eamm760103', '2024-03-19 20:05:00', 'Salida', '2024-03-19', 'peritoneo', 102),
(1526, 'gasn841106', '2024-03-19 20:49:42', 'Salida', '2024-03-19', 'EQUILIBRIO ACIDO BASE', 201),
(1527, 'role730219', '2024-03-19 20:52:28', 'Salida', '2024-03-19', 'aplicacion de examen especial y tema antimicoticos', 203),
(1528, 'role730219', '2024-03-19 20:52:50', 'Entrada', '2024-03-19', 'antimocoticos', 205),
(1529, 'autj840405', '2024-03-19 20:53:02', 'Salida', '2024-03-19', 'Digestión y absorción de proteínas', 106),
(1530, 'caef620208', '2024-03-19 20:53:24', 'Salida', '2024-03-19', 'ginecoostetricia', 102),
(1531, 'zeaj581231', '2024-03-19 20:58:01', 'Salida', '2024-03-19', 'PARASITOSIS', 801),
(1532, 'peiv570709', '2024-03-19 21:12:04', 'Salida', '2024-03-19', 'COMUNIUCACION', 202),
(1533, 'remm851123', '2024-03-19 21:21:48', 'Entrada', '2024-03-19', 'TUBO DIGESTIVO', 104),
(1534, 'remm851123', '2024-03-19 21:22:19', 'Salida', '2024-03-19', 'TUBO DIGESTIVO', 104),
(1535, 'dims620805', '2024-03-19 21:41:09', 'Salida', '2024-03-19', 'asma', 601),
(1536, 'role730219', '2024-03-19 21:49:33', 'Salida', '2024-03-19', 'antimocoticos', 205),
(1537, 'rava891121', '2024-03-19 21:56:40', 'Salida', '2024-03-19', 'Práctica de laboratorio', 107),
(1538, 'dupa840414', '2024-03-19 22:25:09', 'Salida', '2024-03-19', 'insuficiencia cardiaca CRONICA', 604),
(1539, 'dupa840414', '2024-03-19 22:25:36', 'Entrada', '2024-03-19', 'falla cardiaca aguda/miocarditis', 604),
(1540, '202401', '2024-03-20 12:58:28', 'Entrada', '2024-03-20', 'Nada', 0),
(1541, 'lume760114', '2024-03-20 12:59:38', 'Entrada', '2024-03-20', 'respuesta metabolica', 2),
(1542, 'peiv570709', '2024-03-20 13:00:18', 'Entrada', '2024-03-20', 'comunicacion', 205),
(1543, 'rava891121', '2024-03-20 13:00:40', 'Entrada', '2024-03-20', 'digestion de proteinas', 107),
(1544, 'jisj830314', '2024-03-20 13:05:24', 'Entrada', '2024-03-20', 'BQM. PLAQUETAS COAGULACION', 102),
(1545, 'niha871204', '2024-03-20 13:07:34', 'Entrada', '2024-03-20', 'Técnica de Faust', 201),
(1546, 'seae840102', '2024-03-20 13:08:00', 'Entrada', '2024-03-20', 'Sistema endocrino', 101),
(1547, 'eamm760103', '2024-03-20 13:40:55', 'Entrada', '2024-03-20', 'peritoneo', 101),
(1548, 'lume760114', '2024-03-20 14:18:50', 'Salida', '2024-03-20', 'respuesta metabolica', 2),
(1549, 'lume760114', '2024-03-20 14:19:13', 'Entrada', '2024-03-20', 'postoperatorio', 1),
(1550, 'rava891121', '2024-03-20 14:39:44', 'Salida', '2024-03-20', 'digestion de proteinas', 107),
(1551, 'peiv570709', '2024-03-20 14:49:56', 'Salida', '2024-03-20', 'comunicacion', 205),
(1552, 'peri750207', '2024-03-20 14:55:18', 'Entrada', '2024-03-20', 'TAMIZ NEONATAL Y RENEO', 803),
(1553, 'peri750207', '2024-03-20 14:55:29', 'Salida', '2024-03-20', 'TAMIZ NEONATAL Y RENEO', 803),
(1554, 'niha871204', '2024-03-20 15:00:35', 'Salida', '2024-03-20', 'Técnica de Faust', 201),
(1555, 'hend830710', '2024-03-20 15:02:05', 'Entrada', '2024-03-20', 'configuracion de aparato digestivo', 107),
(1556, 'seae840102', '2024-03-20 15:02:40', 'Salida', '2024-03-20', 'Sistema endocrino', 101),
(1557, 'seae840102', '2024-03-20 15:03:08', 'Entrada', '2024-03-20', 'Sistema endocrino', 105),
(1558, 'role730219', '2024-03-20 15:08:47', 'Entrada', '2024-03-20', 'antiparasitarios', 205),
(1559, 'eamm760103', '2024-03-20 15:13:11', 'Salida', '2024-03-20', 'peritoneo', 101),
(1560, 'eamm760103', '2024-03-20 15:13:26', 'Entrada', '2024-03-20', 'diseccion de abdomen', 106),
(1561, 'buma811009', '2024-03-20 15:27:52', 'Entrada', '2024-03-20', 'factores psicológicos violencia', 101103),
(1562, 'lume760114', '2024-03-20 15:54:10', 'Salida', '2024-03-20', 'postoperatorio', 1),
(1563, 'jumm790622', '2024-03-20 15:59:25', 'Entrada', '2024-03-20', 'autoinmunidad', 204),
(1564, 'jumm790622', '2024-03-20 15:59:48', 'Salida', '2024-03-20', 'autoinmunidad', 204),
(1565, 'jumm790622', '2024-03-20 16:00:17', 'Entrada', '2024-03-20', 'autoinmunidad', 203),
(1566, 'jumm790622', '2024-03-20 16:00:30', 'Salida', '2024-03-20', 'autoinmunidad', 203),
(1567, 'jumm790622', '2024-03-20 16:00:55', 'Entrada', '2024-03-20', 'autoinmunidad', 204),
(1568, 'civv810404', '2024-03-20 16:07:45', 'Entrada', '2024-03-20', 'fisiopatologia de IC', 603),
(1569, 'civv810404', '2024-03-20 16:07:54', 'Salida', '2024-03-20', 'fisiopatologia de IC', 603),
(1570, 'jagy800714', '2024-03-20 16:08:15', 'Entrada', '2024-03-20', 'gepi', 802),
(1571, 'samj891219', '2024-03-20 16:12:26', 'Entrada', '2024-03-20', 'Isoinmunizacion', 803),
(1572, 'seae840102', '2024-03-20 16:46:20', 'Salida', '2024-03-20', 'Sistema endocrino', 105),
(1573, 'role730219', '2024-03-20 16:50:16', 'Salida', '2024-03-20', 'antiparasitarios', 205),
(1574, 'role730219', '2024-03-20 16:50:51', 'Entrada', '2024-03-20', 'parasitoloia  generalidades', 202),
(1575, 'hend830710', '2024-03-20 17:00:36', 'Salida', '2024-03-20', 'configuracion de aparato digestivo', 107),
(1576, 'hend830710', '2024-03-20 17:01:01', 'Entrada', '2024-03-20', 'CONFIGURACION DEL INTESTINO', 105),
(1577, 'mema491219', '2024-03-20 17:02:26', 'Entrada', '2024-03-20', 'DIABETES 1 Y 2', 101),
(1578, 'niha871204', '2024-03-20 17:06:32', 'Entrada', '2024-03-20', 'Técnica de faust', 203),
(1579, 'buma811009', '2024-03-20 17:13:25', 'Salida', '2024-03-20', 'factores psicológicos violencia', 101103),
(1580, 'buma811009', '2024-03-20 17:13:56', 'Entrada', '2024-03-20', 'factores psicológicos de violencia', 206202),
(1581, 'gasn841106', '2024-03-20 17:25:42', 'Entrada', '2024-03-20', 'equillibrio acido base', 201),
(1582, 'medg590324', '2024-03-20 17:29:18', 'Entrada', '2024-03-20', 'gastroenteritis', 803),
(1583, 'samj891219', '2024-03-20 17:46:04', 'Salida', '2024-03-20', 'Isoinmunizacion', 803),
(1584, 'samj891219', '2024-03-20 17:46:25', 'Entrada', '2024-03-20', 'DIABETES GESTACIONAL', 801),
(1585, 'jumm790622', '2024-03-20 17:55:40', 'Salida', '2024-03-20', 'autoinmunidad', 204),
(1586, 'jumm790622', '2024-03-20 17:56:17', 'Entrada', '2024-03-20', 'generalidades , caract párasitos', 205),
(1587, 'eamm760103', '2024-03-20 17:58:45', 'Salida', '2024-03-20', 'diseccion de abdomen', 106),
(1588, 'meld560915', '2024-03-20 18:03:13', 'Entrada', '2024-03-20', 'leucemias', 602),
(1589, 'autj840405', '2024-03-20 18:04:15', 'Entrada', '2024-03-20', 'Introducción a la parasitología', 204),
(1590, 'jagy800714', '2024-03-20 18:04:30', 'Salida', '2024-03-20', 'gepi', 802),
(1591, 'role730219', '2024-03-20 18:42:11', 'Salida', '2024-03-20', 'parasitoloia  generalidades', 202),
(1592, 'jisj830314', '2024-03-20 18:51:02', 'Salida', '2024-03-20', 'BQM. PLAQUETAS COAGULACION', 102),
(1593, 'jisj830314', '2024-03-20 18:51:25', 'Entrada', '2024-03-20', 'BQM HEMOSTASIA', 104),
(1594, 'jisj830314', '2024-03-20 18:51:36', 'Salida', '2024-03-20', 'BQM HEMOSTASIA', 104),
(1595, 'gasn841106', '2024-03-20 18:52:44', 'Salida', '2024-03-20', 'equillibrio acido base', 201),
(1596, 'gasn841106', '2024-03-20 18:53:11', 'Entrada', '2024-03-20', 'EQUILIBRIO ACIDO BASE', 203),
(1597, 'mema491219', '2024-03-20 18:56:35', 'Salida', '2024-03-20', 'DIABETES 1 Y 2', 101);
INSERT INTO `asistencia` (`idasistencia`, `codigo_persona`, `fecha_hora`, `tipo`, `fecha`, `Tema`, `Grupo`) VALUES
(1598, 'niha871204', '2024-03-20 19:01:49', 'Salida', '2024-03-20', 'Técnica de faust', 203),
(1599, 'niha871204', '2024-03-20 19:02:34', 'Entrada', '2024-03-20', 'Técnica de faust', 202),
(1600, 'eamm760103', '2024-03-20 19:02:51', 'Entrada', '2024-03-20', 'peritoneo', 101),
(1601, 'hend830710', '2024-03-20 19:05:25', 'Salida', '2024-03-20', 'CONFIGURACION DEL INTESTINO', 105),
(1602, 'hend830710', '2024-03-20 19:05:55', 'Entrada', '2024-03-20', 'CONFIGURACION DEL INTESTINO', 105),
(1603, 'buma811009', '2024-03-20 19:09:35', 'Salida', '2024-03-20', 'factores psicológicos de violencia', 206202),
(1604, 'meld560915', '2024-03-20 19:28:55', 'Salida', '2024-03-20', 'leucemias', 602),
(1605, 'zeaj581231', '2024-03-20 19:40:48', 'Entrada', '2024-03-20', 'HEPATITIS VIRAL E INSUFICENCIA CARDIACA', 801),
(1606, 'dims620805', '2024-03-20 19:41:41', 'Entrada', '2024-03-20', 'Asma', 606),
(1607, 'samj891219', '2024-03-20 19:47:12', 'Salida', '2024-03-20', 'DIABETES GESTACIONAL', 801),
(1608, 'eamm760103', '2024-03-20 19:55:39', 'Salida', '2024-03-20', 'peritoneo', 101),
(1609, 'autj840405', '2024-03-20 20:01:37', 'Salida', '2024-03-20', 'Introducción a la parasitología', 204),
(1610, 'autj840405', '2024-03-20 20:02:04', 'Entrada', '2024-03-20', 'Aminoácidos con propósitos energéticos', 105),
(1611, 'jumm790622', '2024-03-20 20:03:27', 'Salida', '2024-03-20', 'generalidades , caract párasitos', 205),
(1612, 'medg590324', '2024-03-20 20:04:38', 'Salida', '2024-03-20', 'gastroenteritis', 803),
(1613, 'gasn841106', '2024-03-20 20:15:14', 'Salida', '2024-03-20', 'EQUILIBRIO ACIDO BASE', 203),
(1614, 'remm851123', '2024-03-20 20:25:11', 'Entrada', '2024-03-20', 'Tubo digestivo', 106),
(1615, 'remm851123', '2024-03-20 20:25:21', 'Salida', '2024-03-20', 'Tubo digestivo', 106),
(1616, 'dupa840414', '2024-03-20 20:40:38', 'Salida', '2024-03-20', 'falla cardiaca aguda/miocarditis', 604),
(1617, 'dupa840414', '2024-03-20 20:41:07', 'Entrada', '2024-03-20', 'diseccion aortica/miocarditis', 601),
(1618, 'niha871204', '2024-03-20 21:06:14', 'Salida', '2024-03-20', 'Técnica de faust', 202),
(1619, 'niha871204', '2024-03-20 21:06:48', 'Entrada', '2024-03-20', 'Tecnica de faust', 204),
(1620, 'dims620805', '2024-03-20 21:39:45', 'Salida', '2024-03-20', 'Asma', 606),
(1621, 'zeaj581231', '2024-03-20 22:01:34', 'Salida', '2024-03-20', 'HEPATITIS VIRAL E INSUFICENCIA CARDIACA', 801),
(1622, 'role730219', '2024-03-20 22:03:34', 'Entrada', '2024-03-20', 'terapeutica  revision', 602),
(1623, 'autj840405', '2024-03-20 22:55:00', 'Salida', '2024-03-20', 'Aminoácidos con propósitos energéticos', 105),
(1624, 'niha871204', '2024-03-20 23:02:14', 'Salida', '2024-03-20', 'Tecnica de faust', 204),
(1625, 'role730219', '2024-03-20 23:35:26', 'Salida', '2024-03-20', 'terapeutica  revision', 602),
(1626, 'caef620208', '2024-03-21 12:57:09', 'Entrada', '2024-03-21', 'cardiologia', 602),
(1627, 'micl550513', '2024-03-21 12:58:22', 'Entrada', '2024-03-21', 'Revisión tercer parcial', 103),
(1628, 'jisj830314', '2024-03-21 13:02:02', 'Entrada', '2024-03-21', 'farmacologia. MACROLIDOS', 201),
(1629, 'vijt830430', '2024-03-21 13:04:28', 'Entrada', '2024-03-21', 'HORMONAS', 202),
(1630, 'gula751119', '2024-03-21 13:09:19', 'Entrada', '2024-03-21', 'EAB', 205),
(1631, 'seae840102', '2024-03-21 13:16:38', 'Entrada', '2024-03-21', 'Examen/Aparato reproductor masculino', 105),
(1632, 'cabi880908', '2024-03-21 13:30:15', 'Entrada', '2024-03-21', 'Sistema digestivo', 101),
(1633, 'eamm760103', '2024-03-21 13:31:37', 'Entrada', '2024-03-21', 'diseccion de abdomen (anfiteatro)', 107),
(1634, 'risr880409', '2024-03-21 13:35:04', 'Entrada', '2024-03-21', 'b lac', 204),
(1635, 'lume760114', '2024-03-21 13:37:31', 'Entrada', '2024-03-21', 'respuesta metabolica', 3),
(1636, 'teti771011', '2024-03-21 13:59:39', 'Entrada', '2024-03-21', 'altercaiones menstruales, dismenorrea', 802),
(1637, 'gula751119', '2024-03-21 14:40:30', 'Salida', '2024-03-21', 'EAB', 205),
(1638, 'caef620208', '2024-03-21 14:42:46', 'Salida', '2024-03-21', 'cardiologia', 602),
(1639, 'caef620208', '2024-03-21 14:43:08', 'Entrada', '2024-03-21', 'exploracion ginecologica cecam', 106),
(1640, 'seae840102', '2024-03-21 14:51:11', 'Salida', '2024-03-21', 'Examen/Aparato reproductor masculino', 105),
(1641, 'cabi880908', '2024-03-21 14:51:30', 'Salida', '2024-03-21', 'Sistema digestivo', 101),
(1642, 'cabi880908', '2024-03-21 14:51:51', 'Entrada', '2024-03-21', 'Sistema digestivo', 103),
(1643, 'seae840102', '2024-03-21 14:53:36', 'Entrada', '2024-03-21', 'Examen endocrino', 101),
(1644, 'buma811009', '2024-03-21 14:58:07', 'Entrada', '2024-03-21', 'Factores 0psicológicos y sociales de la violencia', 205),
(1645, 'jisj830314', '2024-03-21 14:58:19', 'Salida', '2024-03-21', 'farmacologia. MACROLIDOS', 201),
(1646, 'jumm790622', '2024-03-21 15:03:11', 'Entrada', '2024-03-21', 'autoinmunidad', 201),
(1647, 'vijt830430', '2024-03-21 15:03:23', 'Salida', '2024-03-21', 'HORMONAS', 202),
(1648, 'vijt830430', '2024-03-21 15:03:45', 'Entrada', '2024-03-21', 'hormonas', 204),
(1649, 'micl550513', '2024-03-21 15:04:30', 'Salida', '2024-03-21', 'Revisión tercer parcial', 103),
(1650, 'eamm760103', '2024-03-21 15:04:37', 'Salida', '2024-03-21', 'diseccion de abdomen (anfiteatro)', 107),
(1651, 'eamm760103', '2024-03-21 15:04:55', 'Entrada', '2024-03-21', 'diseccion de abdomen (anfiteatro)', 104),
(1652, 'jisj830314', '2024-03-21 15:09:00', 'Entrada', '2024-03-21', 'farma penicilinas', 104),
(1653, 'risr880409', '2024-03-21 15:09:12', 'Salida', '2024-03-21', 'b lac', 204),
(1654, 'risr880409', '2024-03-21 15:09:50', 'Entrada', '2024-03-21', 'icc', 602),
(1655, 'role730219', '2024-03-21 15:11:52', 'Entrada', '2024-03-21', 'antiparasitarios', 205),
(1656, 'teti771011', '2024-03-21 15:48:02', 'Salida', '2024-03-21', 'altercaiones menstruales, dismenorrea', 802),
(1657, 'tasa600325', '2024-03-21 15:54:20', 'Entrada', '2024-03-21', 'Bioetica en el inicio  y fin de vida', 803),
(1658, 'caef620208', '2024-03-21 15:54:27', 'Salida', '2024-03-21', 'exploracion ginecologica cecam', 106),
(1659, 'caef620208', '2024-03-21 15:54:44', 'Entrada', '2024-03-21', 'ostetricia', 101),
(1660, 'medg590324', '2024-03-21 15:55:18', 'Entrada', '2024-03-21', 'inmunodeficienc ias', 205),
(1661, 'seae840102', '2024-03-21 16:02:25', 'Salida', '2024-03-21', 'Examen endocrino', 101),
(1662, 'seae840102', '2024-03-21 16:03:09', 'Entrada', '2024-03-21', 'Sistema endocrino', 102),
(1663, 'role730219', '2024-03-21 16:03:19', 'Salida', '2024-03-21', 'antiparasitarios', 205),
(1664, 'lume760114', '2024-03-21 16:08:39', 'Salida', '2024-03-21', 'respuesta metabolica', 3),
(1665, 'jagy800714', '2024-03-21 16:10:51', 'Entrada', '2024-03-21', 'deshidratacion', 802),
(1666, 'cagl840213', '2024-03-21 16:44:32', 'Entrada', '2024-03-21', 'Glándula pineal y tiroides', 107),
(1667, 'cagl840213', '2024-03-21 16:44:43', 'Salida', '2024-03-21', 'Glándula pineal y tiroides', 107),
(1668, 'civv810404', '2024-03-21 16:50:51', 'Entrada', '2024-03-21', 'fisiopatologia ins. cardiaca', 603),
(1669, 'civv810404', '2024-03-21 16:51:02', 'Salida', '2024-03-21', 'fisiopatologia ins. cardiaca', 603),
(1670, 'risr880409', '2024-03-21 16:52:16', 'Salida', '2024-03-21', 'icc', 602),
(1671, 'vijt830430', '2024-03-21 16:53:07', 'Salida', '2024-03-21', 'hormonas', 204),
(1672, 'jumm790622', '2024-03-21 16:54:36', 'Salida', '2024-03-21', 'autoinmunidad', 201),
(1673, 'jumm790622', '2024-03-21 16:55:09', 'Entrada', '2024-03-21', 'autoinmunidad', 202),
(1674, 'caef620208', '2024-03-21 16:56:50', 'Salida', '2024-03-21', 'ostetricia', 101),
(1675, 'caef620208', '2024-03-21 16:57:08', 'Entrada', '2024-03-21', 'ginecoosteriucia', 107),
(1676, 'eamm760103', '2024-03-21 16:59:55', 'Salida', '2024-03-21', 'diseccion de abdomen (anfiteatro)', 104),
(1677, 'eamm760103', '2024-03-21 17:00:33', 'Entrada', '2024-03-21', 'peritoneo (aula) 11-12 hrs y diseccion de abdomen en anfiteatro', 101),
(1678, 'mema491219', '2024-03-21 17:01:52', 'Entrada', '2024-03-21', 'diabetes 1 y 2', 103),
(1679, 'seae840102', '2024-03-21 17:02:07', 'Salida', '2024-03-21', 'Sistema endocrino', 102),
(1680, 'buma811009', '2024-03-21 17:05:11', 'Salida', '2024-03-21', 'Factores 0psicológicos y sociales de la violencia', 205),
(1681, 'repc760126', '2024-03-21 17:05:22', 'Salida', '2024-03-21', 'perine', 103),
(1682, 'repc760126', '2024-03-21 17:05:53', 'Entrada', '2024-03-21', 'escroto', 105),
(1683, 'role730219', '2024-03-21 17:07:40', 'Entrada', '2024-03-21', 'parasitos', 201),
(1684, 'buma811009', '2024-03-21 17:08:52', 'Entrada', '2024-03-21', 'factores psicológicos y sociales de la violencia', 204),
(1685, 'niha871204', '2024-03-21 17:15:37', 'Entrada', '2024-03-21', 'Método de Ritchie', 204),
(1686, 'gasn841106', '2024-03-21 17:17:25', 'Entrada', '2024-03-21', 'Equilibrio acido base', 203),
(1687, 'dims620805', '2024-03-21 17:52:20', 'Entrada', '2024-03-21', 'cuidados prenatales', 205),
(1688, 'caef620208', '2024-03-21 17:52:49', 'Salida', '2024-03-21', 'ginecoosteriucia', 107),
(1689, 'medg590324', '2024-03-21 18:01:03', 'Salida', '2024-03-21', 'inmunodeficienc ias', 205),
(1690, 'medg590324', '2024-03-21 18:01:35', 'Entrada', '2024-03-21', 'gastroenteritis', 803),
(1691, 'jagy800714', '2024-03-21 18:07:25', 'Salida', '2024-03-21', 'deshidratacion', 802),
(1692, 'tasa600325', '2024-03-21 18:11:30', 'Salida', '2024-03-21', 'Bioetica en el inicio  y fin de vida', 803),
(1693, 'hend830710', '2024-03-21 18:20:16', 'Salida', '2024-03-21', 'CONFIGURACION DEL INTESTINO', 105),
(1694, 'hend830710', '2024-03-21 18:20:37', 'Entrada', '2024-03-21', 'tubo digestivo', 107),
(1695, 'zeaj581231', '2024-03-21 18:50:26', 'Entrada', '2024-03-21', 'infección urinaria, vulvovaginitis e insuficiencia re3nal', 801),
(1696, 'repc760126', '2024-03-21 18:50:41', 'Salida', '2024-03-21', 'escroto', 105),
(1697, 'repc760126', '2024-03-21 18:51:10', 'Entrada', '2024-03-21', 'escroto', 103),
(1698, 'caef620208', '2024-03-21 18:54:05', 'Entrada', '2024-03-21', 'exploración ginecológico', 203),
(1699, 'buma811009', '2024-03-21 18:54:45', 'Salida', '2024-03-21', 'factores psicológicos y sociales de la violencia', 204),
(1700, 'mema491219', '2024-03-21 18:55:43', 'Salida', '2024-03-21', 'diabetes 1 y 2', 103),
(1701, 'dims620805', '2024-03-21 18:56:56', 'Salida', '2024-03-21', 'cuidados prenatales', 205),
(1702, 'jumm790622', '2024-03-21 18:58:23', 'Salida', '2024-03-21', 'autoinmunidad', 202),
(1703, 'autj840405', '2024-03-21 18:59:45', 'Entrada', '2024-03-21', 'amibiasis', 204),
(1704, 'niha871204', '2024-03-21 19:02:19', 'Salida', '2024-03-21', 'Método de Ritchie', 204),
(1705, 'niha871204', '2024-03-21 19:02:51', 'Entrada', '2024-03-21', 'Método de Ritchie', 202),
(1706, 'gasn841106', '2024-03-21 19:03:02', 'Salida', '2024-03-21', 'Equilibrio acido base', 203),
(1707, 'gasn841106', '2024-03-21 19:03:22', 'Entrada', '2024-03-21', 'equilibrio acido base', 201),
(1708, 'jisj830314', '2024-03-21 19:06:18', 'Salida', '2024-03-21', 'farma penicilinas', 104),
(1709, 'jisj830314', '2024-03-21 19:06:55', 'Entrada', '2024-03-21', 'NEUMO- CANCER DE PULMON', 602),
(1710, 'jisj830314', '2024-03-21 19:07:03', 'Salida', '2024-03-21', 'NEUMO- CANCER DE PULMON', 602),
(1711, 'cabi880908', '2024-03-21 19:10:02', 'Salida', '2024-03-21', 'Sistema digestivo', 103),
(1712, 'cabi880908', '2024-03-21 19:10:19', 'Entrada', '2024-03-21', 'sISTEMA DIGESTIVO', 102),
(1713, 'cabi880908', '2024-03-21 19:10:30', 'Salida', '2024-03-21', 'sISTEMA DIGESTIVO', 102),
(1714, 'cabi880908', '2024-03-21 19:10:49', 'Entrada', '2024-03-21', 'SISTEMA DIGESTIVO', 106),
(1715, 'role730219', '2024-03-21 19:11:02', 'Salida', '2024-03-21', 'parasitos', 201),
(1716, 'role730219', '2024-03-21 19:11:25', 'Entrada', '2024-03-21', 'ANTIPARASITARIOS', 205),
(1717, 'repc760126', '2024-03-21 19:54:08', 'Salida', '2024-03-21', 'escroto', 103),
(1718, 'caef620208', '2024-03-21 19:55:07', 'Salida', '2024-03-21', 'exploración ginecológico', 203),
(1719, 'caef620208', '2024-03-21 19:56:25', 'Entrada', '2024-03-21', 'GINECOOSTETRICIA', 103),
(1720, 'medg590324', '2024-03-21 20:03:38', 'Salida', '2024-03-21', 'gastroenteritis', 803),
(1721, 'role730219', '2024-03-21 20:06:00', 'Salida', '2024-03-21', 'ANTIPARASITARIOS', 205),
(1722, 'role730219', '2024-03-21 20:06:22', 'Entrada', '2024-03-21', 'ANTIFUNGICOS', 203),
(1723, 'eamm760103', '2024-03-21 20:08:48', 'Salida', '2024-03-21', 'peritoneo (aula) 11-12 hrs y diseccion de abdomen en anfiteatro', 101),
(1724, 'cabi880908', '2024-03-21 20:38:55', 'Salida', '2024-03-21', 'SISTEMA DIGESTIVO', 106),
(1725, 'gasn841106', '2024-03-21 20:47:27', 'Salida', '2024-03-21', 'equilibrio acido base', 201),
(1726, 'caef620208', '2024-03-21 20:52:12', 'Salida', '2024-03-21', 'GINECOOSTETRICIA', 103),
(1727, 'autj840405', '2024-03-21 20:57:15', 'Salida', '2024-03-21', 'amibiasis', 204),
(1728, 'hend830710', '2024-03-21 20:58:14', 'Salida', '2024-03-21', 'tubo digestivo', 107),
(1729, 'zeaj581231', '2024-03-21 21:00:54', 'Salida', '2024-03-21', 'infección urinaria, vulvovaginitis e insuficiencia re3nal', 801),
(1730, 'niha871204', '2024-03-21 21:04:02', 'Salida', '2024-03-21', 'Método de Ritchie', 202),
(1731, 'niha871204', '2024-03-21 21:04:32', 'Entrada', '2024-03-21', 'Técnica de faust', 205),
(1732, 'role730219', '2024-03-21 21:41:04', 'Salida', '2024-03-21', 'ANTIFUNGICOS', 203),
(1733, 'dupa840414', '2024-03-21 22:28:33', 'Salida', '2024-03-21', 'diseccion aortica/miocarditis', 601),
(1734, 'dupa840414', '2024-03-21 22:29:01', 'Entrada', '2024-03-21', 'falla cardiaca aguda/edema agudo pulmonar', 604),
(1735, 'niha871204', '2024-03-21 22:59:14', 'Salida', '2024-03-21', 'Técnica de faust', 205),
(1736, 'remm851123', '2024-03-21 23:08:18', 'Entrada', '2024-03-21', 'Tubo digestivo II', 106),
(1737, 'remm851123', '2024-03-21 23:08:33', 'Salida', '2024-03-21', 'Tubo digestivo II', 106),
(1738, 'caef620208', '2024-03-22 12:54:47', 'Entrada', '2024-03-22', 'cardiologia', 601),
(1739, 'gasn841106', '2024-03-22 13:00:06', 'Entrada', '2024-03-22', 'casos clinicos renal', 201),
(1740, 'mema491219', '2024-03-22 13:02:04', 'Entrada', '2024-03-22', 'practicas creatinina serica y ego', 101),
(1741, 'jisj830314', '2024-03-22 13:06:21', 'Entrada', '2024-03-22', 'FARMACOLOGIA. PANICILINAS', 202),
(1742, 'hend830710', '2024-03-22 13:12:37', 'Entrada', '2024-03-22', 'DIGESTIVO', 104),
(1743, 'gula751119', '2024-03-22 13:12:55', 'Entrada', '2024-03-22', 'EAB', 205),
(1744, 'peri750207', '2024-03-22 13:17:47', 'Entrada', '2024-03-22', 'TAMI BENE', 802),
(1745, 'buma811009', '2024-03-22 13:18:20', 'Entrada', '2024-03-22', 'SUICIDIO E IDEAS HOMICIDAS', 205),
(1746, 'eamm760103', '2024-03-22 13:33:28', 'Entrada', '2024-03-22', 'ESOFAGO', 107),
(1747, 'jumm790622', '2024-03-22 13:51:46', 'Entrada', '2024-03-22', 'autoinmunidad', 204),
(1748, 'seae840102', '2024-03-22 14:07:28', 'Entrada', '2024-03-22', 'Aparato reproductor masculino', 103),
(1749, 'peri750207', '2024-03-22 14:39:53', 'Salida', '2024-03-22', 'TAMI BENE', 802),
(1750, 'peri750207', '2024-03-22 14:40:36', 'Entrada', '2024-03-22', 'Tamiz  Neonatal, RENEO', 803),
(1751, 'dimj740901', '2024-03-22 14:53:43', 'Entrada', '2024-03-22', 'Determinantes de violencia de pareja', 104),
(1752, 'peba570905', '2024-03-22 14:55:01', 'Entrada', '2024-03-22', 'Cuadros y graficos estadisticos', 106),
(1753, 'buma811009', '2024-03-22 14:58:40', 'Salida', '2024-03-22', 'SUICIDIO E IDEAS HOMICIDAS', 205),
(1754, 'gasn841106', '2024-03-22 14:59:49', 'Salida', '2024-03-22', 'casos clinicos renal', 201),
(1755, 'gasn841106', '2024-03-22 15:00:10', 'Entrada', '2024-03-22', 'casos clinicos', 203),
(1756, 'hend830710', '2024-03-22 15:00:20', 'Salida', '2024-03-22', 'DIGESTIVO', 104),
(1757, 'hend830710', '2024-03-22 15:00:41', 'Entrada', '2024-03-22', 'digestivo', 105),
(1758, 'caef620208', '2024-03-22 15:01:53', 'Salida', '2024-03-22', 'cardiologia', 601),
(1759, 'eamm760103', '2024-03-22 15:03:31', 'Salida', '2024-03-22', 'ESOFAGO', 107),
(1760, 'eamm760103', '2024-03-22 15:04:08', 'Entrada', '2024-03-22', 'diseccion de abdomen (9-11 anfiteatro) y clase de esofago en aula 11-12 hrs', 102),
(1761, 'jisj830314', '2024-03-22 15:07:47', 'Salida', '2024-03-22', 'FARMACOLOGIA. PANICILINAS', 202),
(1762, 'jisj830314', '2024-03-22 15:08:26', 'Entrada', '2024-03-22', 'FARMACOLOGIA SULFAS', 201),
(1763, 'buma811009', '2024-03-22 15:09:07', 'Entrada', '2024-03-22', 'ESQUIZOFRENIA', 602),
(1764, 'sarr760113', '2024-03-22 15:50:39', 'Salida', '2024-03-22', 'entrega de escalas', 205),
(1765, 'sarr760113', '2024-03-22 15:51:37', 'Entrada', '2024-03-22', 'CIRUJIA', 205),
(1766, 'sarr760113', '2024-03-22 15:52:38', 'Salida', '2024-03-22', 'CIRUJIA', 205),
(1767, 'jumm790622', '2024-03-22 15:53:07', 'Salida', '2024-03-22', 'autoinmunidad', 204),
(1768, 'aall860913', '2024-03-22 15:57:14', 'Entrada', '2024-03-22', 'Medicina en el renacimiento', 802),
(1769, 'mema491219', '2024-03-22 16:01:46', 'Salida', '2024-03-22', 'practicas creatinina serica y ego', 101),
(1770, 'mema491219', '2024-03-22 16:02:29', 'Entrada', '2024-03-22', 'practicas creatinina sérica y EGO', 103),
(1771, 'risr880409', '2024-03-22 16:03:30', 'Entrada', '2024-03-22', 'blacvtb y glucopepti', 204),
(1772, 'seae840102', '2024-03-22 16:05:38', 'Salida', '2024-03-22', 'Aparato reproductor masculino', 103),
(1773, 'seae840102', '2024-03-22 16:06:12', 'Entrada', '2024-03-22', 'Aparato reproductor masculino', 101),
(1774, 'samj891219', '2024-03-22 16:37:07', 'Entrada', '2024-03-22', 'Embarazo multiple', 803),
(1775, 'jisj830314', '2024-03-22 16:42:51', 'Salida', '2024-03-22', 'FARMACOLOGIA SULFAS', 201),
(1776, 'gasn841106', '2024-03-22 16:45:58', 'Salida', '2024-03-22', 'casos clinicos', 203),
(1777, 'buma811009', '2024-03-22 16:50:29', 'Salida', '2024-03-22', 'ESQUIZOFRENIA', 602),
(1778, 'hend830710', '2024-03-22 16:51:55', 'Salida', '2024-03-22', 'digestivo', 105),
(1779, 'peba570905', '2024-03-22 16:53:54', 'Salida', '2024-03-22', 'Cuadros y graficos estadisticos', 106),
(1780, 'jumm790622', '2024-03-22 16:56:41', 'Entrada', '2024-03-22', 'autoinmunidad', 203),
(1781, 'dims620805', '2024-03-22 16:57:19', 'Entrada', '2024-03-22', 'cuidados prenatales', 201),
(1782, 'peiv570709', '2024-03-22 16:58:11', 'Entrada', '2024-03-22', 'comuniucacion', 201),
(1783, 'repc760126', '2024-03-22 17:04:18', 'Entrada', '2024-03-22', 'abdomen', 105),
(1784, 'seae840102', '2024-03-22 17:41:09', 'Salida', '2024-03-22', 'Aparato reproductor masculino', 101),
(1785, 'seae840102', '2024-03-22 17:41:54', 'Entrada', '2024-03-22', 'Aparato reproductor masculino', 102),
(1786, 'peba570905', '2024-03-22 17:55:49', 'Entrada', '2024-03-22', 'cuadros y graficas en estadistica', 104),
(1787, 'eamm760103', '2024-03-22 17:56:05', 'Salida', '2024-03-22', 'diseccion de abdomen (9-11 anfiteatro) y clase de esofago en aula 11-12 hrs', 102),
(1788, 'eamm760103', '2024-03-22 17:56:20', 'Entrada', '2024-03-22', 'esofago', 106),
(1789, 'aall860913', '2024-03-22 17:56:43', 'Salida', '2024-03-22', 'Medicina en el renacimiento', 802),
(1790, 'aall860913', '2024-03-22 17:57:08', 'Entrada', '2024-03-22', 'Medicina en el renacimiento', 803),
(1791, 'dimj740901', '2024-03-22 17:58:04', 'Salida', '2024-03-22', 'Determinantes de violencia de pareja', 104),
(1792, 'dimj740901', '2024-03-22 17:58:39', 'Entrada', '2024-03-22', 'Determinantes de violencia de pareja', 101),
(1793, 'samj891219', '2024-03-22 18:03:59', 'Salida', '2024-03-22', 'Embarazo multiple', 803),
(1794, 'samj891219', '2024-03-22 18:04:31', 'Entrada', '2024-03-22', 'Diabetes gestacional/ Isoinmunizacion materno fetal', 801),
(1795, 'role730219', '2024-03-22 18:09:01', 'Entrada', '2024-03-22', 'farma tera asma', 603),
(1796, 'cagl840213', '2024-03-22 18:09:54', 'Entrada', '2024-03-22', 'Paratiroides y metabolismo del calcio', 107),
(1797, 'cagl840213', '2024-03-22 18:10:02', 'Salida', '2024-03-22', 'Paratiroides y metabolismo del calcio', 107),
(1798, 'jisj830314', '2024-03-22 18:23:32', 'Entrada', '2024-03-22', 'FARMACOLOGIA PENICILINAS RESUMEN', 202),
(1799, 'mema491219', '2024-03-22 18:50:16', 'Salida', '2024-03-22', 'practicas creatinina sérica y EGO', 103),
(1800, 'dims620805', '2024-03-22 18:52:28', 'Salida', '2024-03-22', 'cuidados prenatales', 201),
(1801, 'dims620805', '2024-03-22 18:53:01', 'Entrada', '2024-03-22', 'cuidados prenatales', 202),
(1802, 'jumm790622', '2024-03-22 18:53:17', 'Salida', '2024-03-22', 'autoinmunidad', 203),
(1803, 'peiv570709', '2024-03-22 19:02:26', 'Salida', '2024-03-22', 'comuniucacion', 201),
(1804, 'peiv570709', '2024-03-22 19:02:50', 'Entrada', '2024-03-22', 'comunicaciuon', 204),
(1805, 'risr880409', '2024-03-22 19:03:05', 'Salida', '2024-03-22', 'blacvtb y glucopepti', 204),
(1806, 'risr880409', '2024-03-22 19:03:52', 'Entrada', '2024-03-22', 'examen y aplicacion  icb 801 y 802', 801),
(1807, 'samj891219', '2024-03-22 19:17:15', 'Salida', '2024-03-22', 'Diabetes gestacional/ Isoinmunizacion materno fetal', 801),
(1808, 'repc760126', '2024-03-22 19:44:21', 'Salida', '2024-03-22', 'abdomen', 105),
(1809, 'role730219', '2024-03-22 19:46:54', 'Salida', '2024-03-22', 'farma tera asma', 603),
(1810, 'dims620805', '2024-03-22 19:47:34', 'Salida', '2024-03-22', 'cuidados prenatales', 202),
(1811, 'role730219', '2024-03-22 19:48:15', 'Entrada', '2024-03-22', 'antiparasitarios', 203),
(1812, 'dimj740901', '2024-03-22 19:54:41', 'Salida', '2024-03-22', 'Determinantes de violencia de pareja', 101),
(1813, 'seae840102', '2024-03-22 20:00:38', 'Salida', '2024-03-22', 'Aparato reproductor masculino', 102),
(1814, 'aall860913', '2024-03-22 20:02:26', 'Salida', '2024-03-22', 'Medicina en el renacimiento', 803),
(1815, 'aall860913', '2024-03-22 20:02:48', 'Entrada', '2024-03-22', 'Medicina en el renacimiento', 801),
(1816, 'eamm760103', '2024-03-22 20:05:12', 'Salida', '2024-03-22', 'esofago', 106),
(1817, 'peiv570709', '2024-03-22 20:29:38', 'Salida', '2024-03-22', 'comunicaciuon', 204),
(1818, 'peba570905', '2024-03-22 21:04:42', 'Salida', '2024-03-22', 'cuadros y graficas en estadistica', 104),
(1819, 'peba570905', '2024-03-22 21:05:37', 'Entrada', '2024-03-22', 'Cuadros y graficos estadisticos', 102),
(1820, 'risr880409', '2024-03-22 21:13:06', 'Salida', '2024-03-22', 'examen y aplicacion  icb 801 y 802', 801),
(1821, 'role730219', '2024-03-22 21:45:29', 'Salida', '2024-03-22', 'antiparasitarios', 203),
(1822, 'aall860913', '2024-03-22 21:57:27', 'Salida', '2024-03-22', 'Medicina en el renacimiento', 801),
(1823, 'peba570905', '2024-03-22 22:07:29', 'Salida', '2024-03-22', 'Cuadros y graficos estadisticos', 102),
(1824, 'remm851123', '2024-03-22 22:29:32', 'Entrada', '2024-03-22', 'TUBO DIGESTIVO II', 104),
(1825, 'remm851123', '2024-03-22 22:29:43', 'Salida', '2024-03-22', 'TUBO DIGESTIVO II', 104),
(1826, '202401', '2024-03-23 13:42:58', 'Salida', '2024-03-23', 'Nada', 0),
(1827, '202401', '2024-03-23 13:43:06', 'Entrada', '2024-03-23', 'Nada', 0),
(1828, 'mocf690114', '2024-03-23 16:59:16', 'Entrada', '2024-03-23', 'pre eclamsia', 801),
(1829, 'mocf690114', '2024-03-23 16:59:40', 'Salida', '2024-03-23', 'pre eclamsia', 801),
(1830, 'mocf690114', '2024-03-23 17:00:23', 'Entrada', '2024-03-23', 'pre eclamsia', 803),
(1831, 'mocf690114', '2024-03-23 17:00:44', 'Salida', '2024-03-23', 'pre eclamsia', 803),
(1832, 'mocf690114', '2024-03-23 17:01:14', 'Entrada', '2024-03-23', 'pre eclamsia', 802),
(1833, 'mocf690114', '2024-03-23 18:02:00', 'Salida', '2024-03-23', 'pre eclamsia', 802),
(1834, '202401', '2024-04-02 20:34:51', 'Salida', '2024-04-02', 'Nada', 0),
(1835, '202401', '2024-04-02 20:35:04', 'Entrada', '2024-04-02', 'Nada', 0),
(1836, '202401', '2024-04-02 20:35:13', 'Salida', '2024-04-02', 'Nada', 0),
(1837, '202401', '2024-07-31 16:20:15', 'Entrada', '2024-07-31', 'Nada', 0),
(1838, '202401', '2024-07-31 16:20:35', 'Salida', '2024-07-31', 'Nada', 0),
(1839, 'risr880409', '2024-07-31 16:22:33', 'Entrada', '2024-07-31', 'prueba', 123),
(1840, 'risr880409', '2024-07-31 16:22:40', 'Salida', '2024-07-31', 'prueba', 123);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat1`
--

CREATE TABLE `cat1` (
  `inC` int(11) NOT NULL,
  `idCat` int(12) NOT NULL,
  `iddocente` int(12) NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `cedula` int(40) NOT NULL,
  `edad` int(11) NOT NULL,
  `nacionalidad` varchar(40) NOT NULL,
  `curp` varchar(60) NOT NULL,
  `calle` varchar(700) NOT NULL,
  `num` int(10) NOT NULL,
  `colonia` varchar(400) NOT NULL,
  `delegacion` varchar(400) NOT NULL,
  `entidad` varchar(400) NOT NULL,
  `cp` int(9) NOT NULL,
  `tel1` int(12) NOT NULL,
  `tel2` int(12) NOT NULL,
  `email` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat1`
--

INSERT INTO `cat1` (`inC`, `idCat`, `iddocente`, `titulo`, `cedula`, `edad`, `nacionalidad`, `curp`, `calle`, `num`, `colonia`, `delegacion`, `entidad`, `cp`, `tel1`, `tel2`, `email`) VALUES
(1, 1, 104, '...', 123, 35, 'Mexicano', 'RASY060220HMCMNRA9', 'Lazaro Cardenas', 0, 'Santa Cruz Cuauhtenco', 'Zinacantepec', 'Estado de Mexico', 51370, 2147483647, 2147483647, 'correo@correo.com'),
(2, 1, 1, 'Sistemas', 0, 0, '0', '0', '0', 0, '0', '0', '0', 0, 0, 0, '0'),
(3, 1, 390, 'MAESTRA EN EDUCACI?N Y ADMINISTRACION ESCOLAR. LICENCIADO EN', 2824850, 49, 'MEXICANA', 'REGG750604MDFNMD08', 'MUNICIPIO DE ATIZAPAN', 64, 'IZCALLI CUAUHTEMOC III', 'METEPEC', 'ESTADO DE MEXICO', 52176, 2147483647, 2147483647, 'monik4.ren@gmail.com'),
(4, 1, 385, 'LICENCIADA EN CIRUJANO DENTISTA', 13811056, 43, 'MEXICANA', 'PEMR810702MDFRDB00', 'SAN JULIAN', 18, 'RANCHO SAN DIMAS', 'SAN ANTONIO LA ISLA', 'ESTADO DE MEXICO', 52280, 2147483647, 2147483647, 'ruby.perez@cus21.edu.mx'),
(5, 1, 411, 'MAESTRIA EN PSIOCTERAPIA GESTALT. LICENCIADA EN NUTRICION', 8068600, 37, 'MEXICANA', 'VABM870729MMCLRR04', 'JUAN ANDREW ALMAZÁN', 708, 'MODERNA DE LA CRUZ', 'TOLUCA', 'ESTADO DE MÉXICO', 50180, 2147483647, 2147483647, 'doc.marthavaldez@cus21.edu.mx'),
(6, 1, 377, 'LICENCIATURA EN ADMINISTRACION / MAESTRIA EN CIENCIAS DE LA', 5618042, 44, 'Mexicana', 'MOAT800609MMCRRR10', 'Monte Alban', 413, 'BENITO JUAREZ', 'Toluca', 'México', 50190, 0, 2147483647, 'doc.mariamorales@cus21.edu.mx'),
(7, 1, 365, 'LICENCIATURA EN CIRUJANO DENTISTA', 5146261, 43, 'MEXICANA', '', 'IGNACIO LOPEZ RAYON', 370, 'SAN PABLO AUTOPAN', 'TOLUCA', 'ESTADO DE MEXICO', 50290, 2147483647, 2147483647, 'cynthiajlga@gmail.com'),
(8, 1, 351, 'LICENCIATURA EN ADMINISTRACION DE EMPRESAS / MAESTRIA EN EDU', 3202096, 55, 'Mexicana', 'HEGS700102MMCRTN07', '20 de noviembre', 222, 'San Mateo Oxtotitlán', 'Toluca', 'Estado de Mexico', 50100, 2147483647, 2147483647, 'hgsandra02@hotmail.com'),
(9, 1, 340, 'MAESTRA EN ECONOM?A APLICADA', 9659732, 39, 'Mexicana', 'GOMP850416MMCMNM00', 'Lázaro Cárdenas', 204, 'Niños Héroes', 'Toluca', 'Estado de México', 50100, 0, 2147483647, 'gmendoza.pamela@gmail.com'),
(10, 1, 388, 'LICENCIATURA EN PSICOLOGIA / MAESTRIA EN PSICOTERAPIA GESTAL', 6096720, 43, 'MEXICANA', '', 'IGNACIO LOPEZ RAYON', 115, 'EL CALVARIO', 'ZINACANTEPEC', 'ESTADO DE MEXICO', 51350, 0, 2147483647, 'doc.gabrielaramirez@cus21.edu.mx'),
(11, 1, 216, 'MEDICO CIRUJANO', 625973, 70, 'Mexicano', 'CUFC550814HDFRRL06', 'Calle Leona Vicario', 409, 'Campestre del Valle Sección B', 'Metepec', 'México', 52177, 2147483647, 2147483647, 'cruzfierro@msn.com'),
(12, 1, 364, 'DOCTORADO EN INVESTIGACI?N Y DOCENCIA', 16014077, 44, 'mexicana', 'LOAM800917MDFPGN03', 'Ignacio López Rayón', 230, 'Barrio San Miguel', '', 'Méx.', 51350, 2147483647, 2147483647, 'doc.monicalopez@cus21.edu.mx');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat2`
--

CREATE TABLE `cat2` (
  `idcat2` int(11) NOT NULL,
  `idcat` int(12) NOT NULL,
  `iddoc` int(12) NOT NULL,
  `nivelEducativo` varchar(100) NOT NULL,
  `institucion` varchar(700) NOT NULL,
  `inicio` date NOT NULL,
  `fin` date NOT NULL,
  `estatus` varchar(500) NOT NULL,
  `ruta_probatorio` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat2`
--

INSERT INTO `cat2` (`idcat2`, `idcat`, `iddoc`, `nivelEducativo`, `institucion`, `inicio`, `fin`, `estatus`, `ruta_probatorio`) VALUES
(1, 2, 104, 'Ingenieria', 'Unam', '2006-01-01', '2011-02-02', 'Culminado con titulo', '../files/curriculum/PDF/Docente_de/Categoria_2/CD___Siglo_XXI_(16).pdf'),
(2, 2, 241, 'Licenciatura', 'Universidad Autónoma del Estado de México', '2012-08-07', '2019-01-23', 'Culminado con título', '../files/curriculum/PDF/JUAN_DANIEL/Categoria_2/HERNANDEZ_RODEA_JUAN_DANIEL__TITULO__LICENCIATURA.pdf'),
(3, 2, 251, 'licenciatura en gastronomía', 'escuela culinaria internacional', '2004-01-05', '2008-06-08', 'titulo', '../files/curriculum/PDF/CARLOS_ALBERTO/Categoria_2/titulo.pdf'),
(4, 2, 246, 'Licenciatura en Administración', 'Universidad Nacional Autonòma de Mèxico', '1981-03-16', '1987-01-27', 'Tìtulo', '../files/curriculum/PDF/JORGE_ARTURO/Categoria_2/1._Tìtulo_y_Cèdula_Licenciatura_Jorge_Arturo_Jimènez_Sierra.pdf'),
(5, 2, 246, 'Maestrìa en Admnistraciòn Financiera', 'IULATAM Instituto Universitario', '2022-09-01', '2014-02-01', 'Tìtulo', '../files/curriculum/PDF/JORGE_ARTURO/Categoria_2/2._Tìtulo_y_Cèdula_de_Maestrìa_Jorge_Arturo_Jimènez_Sierra.pdf'),
(6, 2, 246, 'Doctorado en Administraciòn', 'Instituto de Estudios Superiores ISIMA', '2014-06-01', '2016-03-30', 'Título', '../files/curriculum/PDF/JORGE_ARTURO/Categoria_2/3._Tìtulo_y_Cèdula_de_Doctorado_Jorge_Arturo_Jimènez_Sierra.pdf'),
(7, 2, 265, 'Ingeniería industrial en Producción', 'Instituto Tecnológico de Toluca', '0000-00-00', '0000-00-00', 'Culminado con título', '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_2/Licenciatura_Título_Frente.pdf'),
(8, 2, 265, 'Maestría en Seguridad e Higiene Ocupacional', 'Dirección General del Trabajo', '0000-00-00', '0000-00-00', 'Culminado con Certificado', '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_2/Maestría___certificado.pdf'),
(9, 2, 411, 'PSICOTERAIA GESTALT', 'UNIVERSIDAD PARA LA PROFESIONALIZACIÓN ESTRATÉGICA', '2016-10-08', '2018-10-27', 'CULMINADO', '../files/curriculum/PDF/MARTHA_/Categoria_2/2Maestria.pdf'),
(10, 2, 377, 'Licenciatura en Administración', 'Instituto Tecnológico de Toluca', '1995-08-16', '1998-08-16', 'Culminado con Titulo', '../files/curriculum/PDF/MARIA_TERESA/Categoria_2/titulo.pdf'),
(11, 2, 377, 'Maestría en Ciencias de la Educación', 'Universidad del Valle de México', '2006-09-10', '2008-08-10', 'Culminado con Titulo', '../files/curriculum/PDF/MARIA_TERESA/Categoria_2/titulo_maestria.pdf'),
(12, 2, 365, 'ESPECIALIDAD EN GERONTOLOGIA', 'UNIVERSIDAD AUTONOMA DELL ESTADO DE MEXICO', '2012-08-02', '2013-07-27', 'CEDULA', '../files/curriculum/PDF/CYNTHIA_JOCELYN/Categoria_2/CEDULA_DE_ESPECIALIDAD.pdf'),
(13, 2, 340, 'Maestría en Economía Aplicada', 'UAEMéx - Lyon Lumiére 2', '2008-09-05', '2010-07-05', 'Culminado con título', '../files/curriculum/PDF/PAMELA_GUADALUPE/Categoria_2/Título_Maestría_(2).pdf'),
(14, 2, 340, 'Licenciatura en Relaciones Económicas Internacionales', 'UAEMéx', '2003-09-05', '2008-09-05', 'Culminado con título', '../files/curriculum/PDF/PAMELA_GUADALUPE/Categoria_2/Título_Licenciatura.pdf'),
(15, 2, 388, 'LICENCIATURA EN PSICOLOGIA', 'UNIVERSIDAD AUTONOMA DEL ESTADO DE MEXICO', '2000-09-01', '2025-09-01', 'CULMINADO CON TITULO', '../files/curriculum/PDF/GABRIELA_/Categoria_2/1.TITULO_LIC_PROF__ANVERSO.pdf'),
(16, 2, 388, 'MAESTRIA EN PSICOTERAPIA GESTALT', 'UNIVERSIDAD PARA LA PROFESIONALIZACION ESTRATEGICA', '2017-10-01', '2020-10-01', 'CULMINADO CON TITULO', '../files/curriculum/PDF/GABRIELA_/Categoria_2/1._TITULO_MAESTRIA_ANVERSO.pdf'),
(17, 2, 216, 'Licenciatura', 'Universidad Nacional Autónoma de México', '1974-02-04', '1979-01-21', 'Culminado con título y cédula profesional.', '../files/curriculum/PDF/CLAUDIO_MANUEL/Categoria_2/CMCF_TITULO_Y_CEDULA_LIC.pdf'),
(18, 2, 216, 'Especialidad médica en Cirugia general', 'Instituto Mexicano del Seguro Social', '1987-03-02', '1990-02-28', 'Culminada con Diploma y Cédula profesional', '../files/curriculum/PDF/CLAUDIO_MANUEL/Categoria_2/CMCF_ESPECIALIDAD.pdf'),
(19, 2, 216, 'Maestría en Educación', 'Universidad Abierta', '2002-07-01', '2004-06-30', 'Culminada con Título y Cédula profesional', '../files/curriculum/PDF/CLAUDIO_MANUEL/Categoria_2/CMCF_MAESTRIA.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat3`
--

CREATE TABLE `cat3` (
  `idc` int(11) NOT NULL,
  `idcat` int(12) NOT NULL,
  `iddoc` int(12) NOT NULL,
  `certificacion` varchar(200) NOT NULL,
  `institucion` varchar(200) NOT NULL,
  `inicio` date NOT NULL,
  `fin` date NOT NULL,
  `ruta` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat3`
--

INSERT INTO `cat3` (`idc`, `idcat`, `iddoc`, `certificacion`, `institucion`, `inicio`, `fin`, `ruta`) VALUES
(1, 3, 104, 'Tecnico en prohramación', 'UNAM', '2006-01-01', '2011-02-02', '../files/curriculum/PDF/RICARDO/Categoria_3/Ejemplo_de_descarga_pdf.pdf'),
(2, 3, 104, 'Ejemplo', 'Ejemplo', '2024-12-07', '2024-12-07', '../files/curriculum/PDF/Docente_de/Categoria_3/manual.pdf'),
(3, 3, 251, 'especialidad en sommelier', 'escuela culinaria internacional', '2009-02-02', '2010-03-04', '../files/curriculum/PDF/CARLOS_ALBERTO/Categoria_3/titulo_some.pdf'),
(4, 3, 265, 'Certificado en Evaluación de la Competencia de Candidatos con base en estándares de competencia', 'CONOCER', '0000-00-00', '0000-00-00', '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_3/Certificación_CONOCER.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat4`
--

CREATE TABLE `cat4` (
  `idc` int(11) NOT NULL,
  `idCat` int(12) NOT NULL,
  `iddoc` int(12) NOT NULL,
  `organismo` varchar(50) NOT NULL,
  `cargo` varchar(50) NOT NULL,
  `inicio` date NOT NULL,
  `fin` date NOT NULL,
  `ruta` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat4`
--

INSERT INTO `cat4` (`idc`, `idCat`, `iddoc`, `organismo`, `cargo`, `inicio`, `fin`, `ruta`) VALUES
(1, 4, 104, 'Academia de ingles', 'Miembro', '2008-01-01', '2014-01-01', '../files/curriculum/PDF/RICARDO/Categoria_4/Ejemplo_de_descarga_pdf.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat5`
--

CREATE TABLE `cat5` (
  `idc` int(11) NOT NULL,
  `idcat` int(12) NOT NULL,
  `iddoc` int(12) NOT NULL,
  `nombre` varchar(700) NOT NULL,
  `institucion` varchar(200) NOT NULL,
  `fecha` date NOT NULL,
  `valor curricular` int(10) NOT NULL,
  `ruta` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat5`
--

INSERT INTO `cat5` (`idc`, `idcat`, `iddoc`, `nombre`, `institucion`, `fecha`, `valor curricular`, `ruta`) VALUES
(1, 5, 104, 'Construye paginas web con almacenamiento persistente de datos', 'UTVT', '2006-01-01', 10, '../files/curriculum/PDF/RICARDO/Categoria_5/Ejemplo_de_descarga_pdf.pdf'),
(2, 5, 241, 'Habilidades Digitales para la docencia', 'Prueba T, Fundación Carlos Slim', '2023-03-15', 120, '../files/curriculum/PDF/JUAN_DANIEL/Categoria_5/Constancia_DIP_23877_3319817_(1).pdf'),
(3, 5, 251, 'aplicación de IA en educación', 'pro-edukar', '2024-12-12', 1, '../files/curriculum/PDF/CARLOS_ALBERTO/Categoria_5/MARTINEZ_BARAJAS_CARLOS_ALBERTO.pdf'),
(4, 5, 388, '25 JORNADA DE SALUD MENTAL &quot;LA SALUD MENTAL ES UN DERECHO UNIVERSAL&quot;', 'DIFEM', '2023-10-10', 10, '../files/curriculum/PDF/GABRIELA_/Categoria_5/8._CONSTANCIA8.pdf'),
(5, 5, 388, 'TALLER APRENDIENDO A CONOCERME, APRENDIENDO A CONVIVIR', 'INSTITUTO SUPERIOR DE ESTUDIOS COMERCIALES Y ADMINISTRATIVOS', '2021-06-26', 6, '../files/curriculum/PDF/GABRIELA_/Categoria_5/8._CONSTANCIA42.pdf'),
(6, 5, 388, 'COMUNICACION INCLUYENTE Y SIN SEXISMO', 'INSTITUTO NACIONAL DE LAS MUJERES', '2023-11-18', 20, '../files/curriculum/PDF/GABRIELA_/Categoria_5/8._CONSTANCIA44.pdf'),
(7, 5, 388, 'IDENTIFICACION DEL BURNOUT O AGOTAMIENTO LABORAL', 'IMSS', '2024-04-24', 5, '../files/curriculum/PDF/GABRIELA_/Categoria_5/Constancia_burnout.pdf'),
(8, 5, 388, 'INNOVACION Y CREATIVIDAD PARA LA SOLUCION DE PROBLEMAS', 'UVM ACADEMICA', '2024-12-18', 12, '../files/curriculum/PDF/GABRIELA_/Categoria_5/constancia_creatividad.pdf'),
(9, 5, 388, 'DESARROLLO DE HABILIDADES SOCIOEMOCIONALES', 'UABC- SEP MEXICOAPRENDE', '2024-04-04', 34, '../files/curriculum/PDF/GABRIELA_/Categoria_5/CONSTANCIA_HAB_SOC.pdf'),
(10, 5, 388, 'NEGOCIACION Y MANEJO DE CONFLICTOS', 'MUSEO DE MEMORIA Y TOLERANCIA', '2024-12-01', 8, '../files/curriculum/PDF/GABRIELA_/Categoria_5/constancia_neg_y_manejo_de_conflictos.pdf'),
(11, 5, 388, 'SUMATE AL PROTOCOLO', 'INSTITUTO NACIONAL DE LAS MUJERES', '2023-11-23', 3, '../files/curriculum/PDF/GABRIELA_/Categoria_5/Constancia_Personalizada.pdf'),
(12, 5, 388, 'CURSO TALLER DE PROTOCOLOS DE EQUIDAD DE GENERO Y PREVENCION DEL ACOSO', 'UAEMEX', '2024-02-22', 25, '../files/curriculum/PDF/GABRIELA_/Categoria_5/Constancia_PROTOCOLOS.pdf'),
(13, 5, 388, 'COMUNICACION NO VIOLENTA', 'MUSEO DE MEMORIA Y TOLERANCIA', '2024-12-01', 8, '../files/curriculum/PDF/GABRIELA_/Categoria_5/contancia_com_no_violenta.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat6`
--

CREATE TABLE `cat6` (
  `idc` int(11) NOT NULL,
  `idcat` int(12) NOT NULL,
  `iddoc` int(12) NOT NULL,
  `nestudios` varchar(700) NOT NULL,
  `institucion` varchar(100) NOT NULL,
  `fecha` date NOT NULL,
  `valor` int(4) NOT NULL,
  `ruta` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat6`
--

INSERT INTO `cat6` (`idc`, `idcat`, `iddoc`, `nestudios`, `institucion`, `fecha`, `valor`, `ruta`) VALUES
(1, 5, 104, 'Ejemplo', 'ejemplo', '2006-01-01', 10, '../files/curriculum/PDF/RICARDO/Categoria_6/Ejemplo_de_descarga_pdf.pdf'),
(2, 5, 251, 'master wine sommelier', 'escuela española de someliers', '2016-02-26', 1, '../files/curriculum/PDF/CARLOS_ALBERTO/Categoria_6/master.pdf'),
(3, 5, 265, '5 herramientas tecnológicas para el aula', 'DIDEPA - UAEMEX', '2019-08-23', 25, '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_6/Constancia___Herramientas_Tecnológicas___2019_.pdf'),
(4, 5, 265, 'Como favorecer el trabajo colaborativo mediante la atención a los estudiantes', 'PROEDUKA', '2019-06-28', 25, '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_6/Constancia___Trabajo_Colaborativo___2019.pdf'),
(5, 5, 265, 'Canvas y las aulas interactivas con ayuda de la tecnología', 'Grupo Educativo Siglo 21', '2020-08-28', 20, '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_6/Capacitación_Canvas___2020.pdf'),
(6, 5, 265, 'Producción Audiovisual y Digital aplicada al aula', 'Instituto de Educación Continua y Profesionalización IECYP', '2020-12-16', 40, '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_6/Constancia_Producción_Audiovisual___2020.pdf'),
(7, 5, 265, 'La Era del Aprendizaje Activo y Adaptativo', 'Tecnológico de Monterrey y Arizona State University', '2021-10-17', 40, '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_6/Certificado___La_Era_del_Aprendizaje_Activo_y_Adaptativo___2021.pdf'),
(8, 5, 265, '&quot;Formación para la investigación: el perfil del investigador-docente&quot;', 'Grupo Educativo Siglo 21', '2021-06-28', 20, '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_6/Constancia___Perfil_investigador___2021.pdf'),
(9, 5, 265, '“Caso Práctico”', 'Grupo Educativo Siglo 21', '2022-03-22', 20, '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_6/Constancia___Caso_práctico___2022_.pdf'),
(10, 5, 265, '“Diseño de proyectos y aprendizaje basado en problemas”', 'PROEDUKA', '2023-12-15', 20, '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_6/Constancia___Diseño_de_proyectos_y_ABP___2023.pdf'),
(11, 5, 265, '&quot;INTELIGENCIA EMOCIONAL PARA DOCENTE Y ALUMNOS&quot;', 'DIDEPA - UAEMEX', '2023-06-30', 25, '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_6/Constancia___Inteligencia_Emocional_para_Docente___2023.pdf'),
(12, 5, 265, '“Aprendiendo a Conocerme, Aprendiendo a Convivir”', 'ISECA, S.C.', '2021-06-21', 6, '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_6/Diploma___Aprendiendo_a_concerme___2023.pdf'),
(13, 5, 265, '“Aplicación de Inteligencia Artificial en la Educación Superior”', 'PROEDUKA', '2024-09-24', 25, '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_6/Constancia___Aplicación_IA___2024.pdf'),
(14, 5, 388, 'AULAS INTERACTIVAS CON APOYO DE LA TECNOLOGIA', 'CAMPUS UNIVERSITARIO SIGLO 21', '2020-08-29', 20, '../files/curriculum/PDF/GABRIELA_/Categoria_6/8._CONSTANCIA36.pdf'),
(15, 5, 388, 'PRODUCCION AUDIOVISUAL Y DIGITAL APLICADA AL AULA', 'CAMPUS UNIVERSITARIO SIGLO 21', '2020-12-16', 40, '../files/curriculum/PDF/GABRIELA_/Categoria_6/8._CONSTANCIA37.pdf'),
(16, 5, 388, 'LO ULTIMO EN DISEÑO Y DESARROLLO DE PROGRAMAS EDUCATIVOS EN LINEA', 'EDUSEMINARS', '2021-10-14', 8, '../files/curriculum/PDF/GABRIELA_/Categoria_6/8._CONSTANCIA41.pdf'),
(17, 5, 388, 'LA INNOVACION DESDE LOS DOCENTES', 'SEP MEXICOAPRENDE', '2023-04-26', 5, '../files/curriculum/PDF/GABRIELA_/Categoria_6/const_innovacion_feb_24.pdf'),
(18, 5, 388, 'APLICACION DE LA INTELIGENCIA ARTIFICIAL EN LA EDUCACION SUPERIOR', 'PROEDUKA', '2024-09-24', 25, '../files/curriculum/PDF/GABRIELA_/Categoria_6/CONSTANCIA_CORREGIDA_GABRIELA_RAMIREZ_VALDES.pdf'),
(19, 5, 388, 'INTELIGENCIA EMOCIONAL PARA DOCENTES Y ALUMNOS', 'UAEMEX', '2023-06-30', 25, '../files/curriculum/PDF/GABRIELA_/Categoria_6/Constancia_GABRIELA_RAMIREZ_VALDES.pdf'),
(20, 5, 388, 'DISEÑO Y ELABORACION DE INSTRUMENTOS PARA LA EV DE LA COMPETENCIA CLINICA', 'UNAM DGIRE', '2024-03-22', 20, '../files/curriculum/PDF/GABRIELA_/Categoria_6/constancia_unam.pdf'),
(21, 5, 388, 'CASO PRACTICO', 'CAMPUS UNIVERSITARIO SIGLO 21', '2022-03-15', 20, '../files/curriculum/PDF/GABRIELA_/Categoria_6/Gabriela__Ramírez_Valdés.pdf'),
(22, 5, 388, 'DISEÑO DE PROYECTOS Y APRENDIZAJE BASADO EN PROBLEMAS', 'PROEDUKA', '2023-12-15', 20, '../files/curriculum/PDF/GABRIELA_/Categoria_6/RAMIREZ_VALDES_GABRIELA_(1).pdf'),
(23, 5, 388, 'PLANEACION, EVALUACION Y PLATAFORMAS VIRTUALES', 'CAMPUS UNIVERSITARIO SIGLO 21', '2023-05-07', 20, '../files/curriculum/PDF/GABRIELA_/Categoria_6/RAMÍREZ_VALDES_GABRIELA.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat7`
--

CREATE TABLE `cat7` (
  `idc` int(11) NOT NULL,
  `idcat` int(12) NOT NULL,
  `iddoc` int(12) NOT NULL,
  `puesto` varchar(200) NOT NULL,
  `funciones` varchar(700) NOT NULL,
  `institucion` varchar(700) NOT NULL,
  `inicio` date NOT NULL,
  `fin` date NOT NULL,
  `ruta` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat7`
--

INSERT INTO `cat7` (`idc`, `idcat`, `iddoc`, `puesto`, `funciones`, `institucion`, `inicio`, `fin`, `ruta`) VALUES
(1, 7, 104, 'Miembro', 'Supervisar', 'UNAM', '2006-01-01', '2012-02-02', '../files/curriculum/PDF/RICARDO/Categoria_7/Ejemplo_de_descarga_pdf.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat8`
--

CREATE TABLE `cat8` (
  `idc` int(11) NOT NULL,
  `idcat` int(12) NOT NULL,
  `iddoc` int(12) NOT NULL,
  `nAsignatura` varchar(150) NOT NULL,
  `institucion` varchar(200) NOT NULL,
  `lic` varchar(700) NOT NULL,
  `inicio` date NOT NULL,
  `fin` date NOT NULL,
  `ruta` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat8`
--

INSERT INTO `cat8` (`idc`, `idcat`, `iddoc`, `nAsignatura`, `institucion`, `lic`, `inicio`, `fin`, `ruta`) VALUES
(1, 8, 104, 'Ejemplo', 'Ejemplo', 'Ejemplo', '2006-01-01', '2006-01-01', '../files/curriculum/PDF/RICARDO/Categoria_8/Ejemplo_de_descarga_pdf.pdf'),
(2, 8, 388, 'INSTRUMENTOS PSICOLOGICOS I', 'CAMPUS UNIVERSITARIO SIGLO XXI', 'LICENCIATURA', '2021-08-01', '2022-01-01', '../files/curriculum/PDF/GABRIELA_/Categoria_8/elab.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat9`
--

CREATE TABLE `cat9` (
  `idc` int(11) NOT NULL,
  `idcat` int(12) NOT NULL,
  `iddoc` int(12) NOT NULL,
  `evento` varchar(300) NOT NULL,
  `modalidad` varchar(300) NOT NULL,
  `lugar` varchar(700) NOT NULL,
  `fecha` date NOT NULL,
  `ruta` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat9`
--

INSERT INTO `cat9` (`idc`, `idcat`, `iddoc`, `evento`, `modalidad`, `lugar`, `fecha`, `ruta`) VALUES
(1, 9, 104, 'Ejemplo', 'Ejemplo', 'Ejemplo', '2006-01-01', '../files/curriculum/PDF/RICARDO/Categoria_9/Ejemplo_de_descarga_pdf.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat10`
--

CREATE TABLE `cat10` (
  `idc` int(11) NOT NULL,
  `idcat` int(12) NOT NULL,
  `iddoc` int(12) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `institucion` varchar(100) NOT NULL,
  `inicio` date NOT NULL,
  `fin` date NOT NULL,
  `horas` int(11) NOT NULL,
  `ruta` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat10`
--

INSERT INTO `cat10` (`idc`, `idcat`, `iddoc`, `nombre`, `institucion`, `inicio`, `fin`, `horas`, `ruta`) VALUES
(1, 10, 104, 'Ejemplo', 'Ejemplo', '2006-01-01', '2006-01-01', 100, '../files/curriculum/PDF/RICARDO/Categoria_10/Ejemplo_de_descarga_pdf.pdf'),
(2, 10, 241, 'Elaboración de Reactivos para medir el Aprendizaje Escolar', 'Educación Continua DGIRE', '2024-07-04', '2024-08-01', 20, '../files/curriculum/PDF/JUAN_DANIEL/Categoria_10/DGIRE_(1).pdf'),
(3, 10, 241, 'Herramientas y Técnicas para docentes: Trucos', 'Linkedin Learning', '2020-05-05', '2020-05-05', 5, '../files/curriculum/PDF/JUAN_DANIEL/Categoria_10/Linkedin.pdf'),
(4, 10, 241, 'PRIMER JORNADA CIENTÍFICO PEDAGÓGICA VIRTUAL', 'Universidad Santander', '2021-02-01', '2021-02-10', 10, '../files/curriculum/PDF/JUAN_DANIEL/Categoria_10/JUAN_DANIEL_HERNÁNDEZ_RODEA_(1).pdf'),
(5, 10, 241, 'Didáctica del Aula Invertida', 'Pro-Eduk@', '2022-09-08', '2022-10-06', 20, '../files/curriculum/PDF/JUAN_DANIEL/Categoria_10/Pro_eduka.pdf'),
(6, 10, 241, 'La Era del Aprendizaje Activo y Adaptativo', 'Arizona State University and Tecnológico de Monterrey', '2021-08-16', '2021-10-17', 40, '../files/curriculum/PDF/JUAN_DANIEL/Categoria_10/CERTIFICADO__V2_LEAA___Hernández_Rodea_(1).pdf'),
(7, 10, 241, 'Comunicación Incluyente, sin sexismo', 'Instituto Nacional de las Mujeres', '2024-07-13', '2024-07-21', 20, '../files/curriculum/PDF/JUAN_DANIEL/Categoria_10/Constancia_de_acreditacin_(1).pdf'),
(8, 10, 388, 'ELABORACION DE ARTICULOS CIENTÍFICOS Y ENSAYOS ACADÉMICOS', 'UAEMEX', '2023-08-28', '2023-10-30', 25, '../files/curriculum/PDF/GABRIELA_/Categoria_10/Constancia__ARTIC.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat11`
--

CREATE TABLE `cat11` (
  `idc` int(11) NOT NULL,
  `idcat` int(12) NOT NULL,
  `iddoc` int(12) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `evento` varchar(200) NOT NULL,
  `modalidad` varchar(60) NOT NULL,
  `fecha` date NOT NULL,
  `ruta` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat11`
--

INSERT INTO `cat11` (`idc`, `idcat`, `iddoc`, `nombre`, `evento`, `modalidad`, `fecha`, `ruta`) VALUES
(1, 11, 104, 'Ejemplo', 'Ejemplo', 'Ejemplo', '2006-01-01', '../files/curriculum/PDF/RICARDO/Categoria_11/Ejemplo_de_descarga_pdf.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat12`
--

CREATE TABLE `cat12` (
  `idc` int(12) NOT NULL,
  `idCurso` int(12) NOT NULL,
  `iddoc` int(12) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `publicadoen` varchar(200) NOT NULL,
  `fecha` date NOT NULL,
  `ruta` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat12`
--

INSERT INTO `cat12` (`idc`, `idCurso`, `iddoc`, `nombre`, `publicadoen`, `fecha`, `ruta`) VALUES
(1, 12, 104, 'Ejemplo', 'Ejemplo', '2006-02-01', '../files/curriculum/PDF/RICARDO/Categoria_12/Ejemplo_de_descarga_pdf.pdf'),
(2, 12, 246, 'Cómo Entender Finanzas sin ser financiero', 'IMCP', '2018-01-01', '../files/curriculum/PDF/JORGE_ARTURO/Categoria_12/12.1_Libro_Còmo_Entender_Finanzas_Sin_Ser_Financiero.pdf'),
(3, 12, 246, 'Cómo Entender Finanzas sin ser financiero nueva ediciòn', 'IMCP', '2024-11-01', '../files/curriculum/PDF/JORGE_ARTURO/Categoria_12/12.3_Libro_Còmo_Entender_Finanzas_Sin_Ser_Financiero_Nueva_Ediciòn.pdf'),
(4, 12, 246, 'Còmo Construir Tú Libertad Financiera', 'IMCP', '2019-01-01', '../files/curriculum/PDF/JORGE_ARTURO/Categoria_12/12.2_Còmo_Construir_Tù_Libertad_Fiannciera.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat13`
--

CREATE TABLE `cat13` (
  `idc` int(11) NOT NULL,
  `idCat` int(12) NOT NULL,
  `iddoc` int(12) NOT NULL,
  `nAlumno` varchar(75) NOT NULL,
  `nTrabajo` varchar(75) NOT NULL,
  `fecha` date NOT NULL,
  `ruta` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat13`
--

INSERT INTO `cat13` (`idc`, `idCat`, `iddoc`, `nAlumno`, `nTrabajo`, `fecha`, `ruta`) VALUES
(1, 13, 104, 'Ejemplo', 'Ejemplo', '2006-02-01', '../files/curriculum/PDF/RICARDO/Categoria_13/Ejemplo_de_descarga_pdf.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat14`
--

CREATE TABLE `cat14` (
  `idc` int(11) NOT NULL,
  `idCat` int(12) NOT NULL,
  `iddoc` int(12) NOT NULL,
  `nAlumno` varchar(75) NOT NULL,
  `nTrabajo` varchar(700) NOT NULL,
  `fecha` date NOT NULL,
  `ruta` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat14`
--

INSERT INTO `cat14` (`idc`, `idCat`, `iddoc`, `nAlumno`, `nTrabajo`, `fecha`, `ruta`) VALUES
(1, 14, 104, 'Ejemplo', 'Ejemplo', '2006-02-01', '../files/curriculum/PDF/RICARDO/Categoria_14/Ejemplo_de_descarga_pdf.pdf'),
(2, 14, 388, 'HERNANDEZ VAZQUEZ FABIOLA', 'ESTRATEGIAS DE ENSEÑANZA INNOVADORAS EN LA ES REMOTA PARA LA CONSTRUCCION DE AP SIGNIFICATIVOS', '2022-04-01', '../files/curriculum/PDF/GABRIELA_/Categoria_14/revisor_abril_2022.pdf'),
(3, 14, 388, 'JESUS EMMANUEL MARTINEZ ACACIO', 'ESTRES Y ASERTIVIDAD EN ESTUDIANTES DE EDUCACION MEDIA SUPERIOR', '2017-08-14', '../files/curriculum/PDF/GABRIELA_/Categoria_14/revisor_sep_2017.pdf'),
(4, 14, 388, 'LAURA LOPEZ GUZMAN', 'PROPUESTA DE PROGRAMA PARA OPTIMIZAR EL EMPLEO DE ESTRATEGIAS DE APRENDIZAJE EN ALUMNOS DE 1 AÑO DE', '2013-12-16', '../files/curriculum/PDF/GABRIELA_/Categoria_14/revisor_dic_2013.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cat15`
--

CREATE TABLE `cat15` (
  `idc` int(11) NOT NULL,
  `idcat` int(12) NOT NULL,
  `idoc` int(12) NOT NULL,
  `institucion` varchar(200) NOT NULL,
  `año` date NOT NULL,
  `funcion` varchar(300) NOT NULL,
  `ruta` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cat15`
--

INSERT INTO `cat15` (`idc`, `idcat`, `idoc`, `institucion`, `año`, `funcion`, `ruta`) VALUES
(7, 15, 1, 'Ejemplo', '2006-02-01', 'Ejemplo a', '../files/curriculum/PDF/Administrador/Categoria_15/Ejemplo_de_descarga_pdf.pdf'),
(8, 15, 1, 'Ejemplo', '2006-02-01', 'Ejemplo', '../files/curriculum/PDF/Administrador/Categoria_15/Ejemplo_de_descarga_pdf.pdf'),
(9, 15, 104, 'Ejemplo', '2000-01-01', 'Ejemplo', '../files/curriculum/PDF/Docente_de/Categoria_15/CD___Siglo_XXI_(17).pdf'),
(10, 15, 265, 'Campus Universitario Siglo XXI', '2024-11-06', 'Organizador &quot;Segunda Olimpiada de Matemáticas&quot;', '../files/curriculum/PDF/VALENTIN_ALFREDO/Categoria_15/Constancia_Olimpiada_de_Matemáticas_2024.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `idcategoria` int(11) NOT NULL,
  `numCat` int(11) NOT NULL,
  `nombreCat` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`idcategoria`, `numCat`, `nombreCat`) VALUES
(1, 1, 'Datos Generales.'),
(2, 2, 'Antecedentes Académicos'),
(3, 3, 'Certificaciones'),
(4, 4, 'Pertenencia a organismos profecionalizantes.\r\n'),
(5, 4, 'Estudios disciplinares'),
(6, 6, 'Estudios de Formación didáctica'),
(7, 7, 'Trayectoria Laboral'),
(8, 8, 'Experiencia Académic '),
(9, 9, 'Ponente en modalidad\r\n'),
(10, 10, 'Cursos'),
(11, 11, 'Presentación de trabajos de investigación en evento académico'),
(12, 12, 'Trabajos publicados (artículos, capítulos \r\n, etc)'),
(13, 13, 'Dirección de trabajos de tesis'),
(14, 14, 'Revisión de trabajos de tesis'),
(15, 15, 'Probatorios');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cursos`
--

CREATE TABLE `cursos` (
  `idcurso` int(12) NOT NULL,
  `tipocurso` int(12) NOT NULL,
  `idusuario` int(12) NOT NULL,
  `curso` varchar(60) NOT NULL,
  `horassemana` float NOT NULL,
  `observaciones` varchar(90) NOT NULL,
  `nombrepdf` varchar(255) NOT NULL,
  `carpeta` varchar(300) NOT NULL,
  `ruta` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cursos`
--

INSERT INTO `cursos` (`idcurso`, `tipocurso`, `idusuario`, `curso`, `horassemana`, `observaciones`, `nombrepdf`, `carpeta`, `ruta`) VALUES
(2, 4, 1, '1', 1, '1', 'CA_Medicina_Siglo_XXI.pdf', 'Administrador', '../files/pdf/Administrador/CA_Medicina_Siglo_XXI.pdf'),
(3, 1, 104, 'Ejemplo', 4, 'Ninguna', 'CD___Siglo_XXI_(21).pdf', 'Docente_de', '../files/pdf/Docente_de/CD___Siglo_XXI_(21).pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `datosextra`
--

CREATE TABLE `datosextra` (
  `idDato` int(11) NOT NULL,
  `dato` varchar(200) NOT NULL,
  `fecha` date NOT NULL,
  `descripcion` varchar(700) NOT NULL,
  `ruta` varchar(700) NOT NULL,
  `iddoc` int(12) NOT NULL,
  `idplan` int(12) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `departamento`
--

CREATE TABLE `departamento` (
  `iddepartamento` int(11) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `descripcion` varchar(45) NOT NULL,
  `fechacreada` datetime NOT NULL,
  `idusuario` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Volcado de datos para la tabla `departamento`
--

INSERT INTO `departamento` (`iddepartamento`, `nombre`, `descripcion`, `fechacreada`, `idusuario`) VALUES
(1, 'Docente', 'Docente', '0000-00-00 00:00:00', '1'),
(2, 'Directivo', 'Directivo', '0000-00-00 00:00:00', '1'),
(3, 'Administrativo', 'Administrativo', '0000-00-00 00:00:00', '1'),
(4, 'Docente Externo', 'Docente Externo', '0000-00-00 00:00:00', '1'),
(5, 'Practicantes', 'Practicantes', '0000-00-00 00:00:00', '1'),
(6, 'Limpieza', 'Limpieza', '0000-00-00 00:00:00', '1'),
(7, 'Vigilancia', 'Vigilancia', '0000-00-00 00:00:00', '1'),
(8, 'DIRECTOR', 'DIRECTOR', '0000-00-00 00:00:00', '1'),
(9, 'ASISTENTE DIRECCI?N', 'ASISTENTE DIRECCION', '0000-00-00 00:00:00', '1'),
(10, 'CONTROL DOCENTE', 'CONTROL DOCENTE', '0000-00-00 00:00:00', '1'),
(11, 'ASESOR DE INVESTIGACIÓN', 'ASESOR DE INVESTIGACIÓN', '0000-00-00 00:00:00', '1'),
(12, 'INVESTIGACIÓN', 'INVESTIGACION', '0000-00-00 00:00:00', '1'),
(13, 'CONTROL ESCOLAR', 'CONTROL ESCOLAR', '0000-00-00 00:00:00', '1'),
(14, 'EVALUACIÓN', 'EVALUACION', '0000-00-00 00:00:00', '1'),
(15, 'CIENCIAS BÁSICAS', 'CIENCIAS BÁSICAS', '0000-00-00 00:00:00', '1'),
(16, 'COORDINADORA DE CAMPOS CLINICOS', 'COORDINADORA DE CAMPOS CLINICOS', '0000-00-00 00:00:00', '1'),
(17, 'COORDINADOR 2DO A?O', 'COORDINADOR 2DO A?O', '0000-00-00 00:00:00', '1'),
(18, 'COORDINADORA 8tvo SEMESTRE', 'COORDINADORA 8tvo SEMESTRE', '0000-00-00 00:00:00', '1'),
(19, 'COORDINADORA DE 6to SEMESTTRE', 'COORDINADORA DE 6to SEMESTTRE', '0000-00-00 00:00:00', '1'),
(20, 'COORDINADORA DE 1ER AÑO', 'COORDINADORA DE 1ER AÑO', '0000-00-00 00:00:00', '1'),
(21, 'INTERNADO', 'INTERNADO', '0000-00-00 00:00:00', '1'),
(22, 'SERVICIO SOCIAL', 'SERVICIO SOCIAL', '0000-00-00 00:00:00', '1'),
(23, 'PSICOPEDAGOGÍA', 'PSICOPEDAGOGÍA', '0000-00-00 00:00:00', '1'),
(24, 'C. ATENCIÓN PRIMARIA A LA SALUD', 'C. ATENCIÓN PRIMARIA A LA SALUD', '0000-00-00 00:00:00', '1'),
(25, 'CECAM', 'CECAM', '0000-00-00 00:00:00', '1'),
(26, 'LABORATORIO', 'LABORATORIO', '0000-00-00 00:00:00', '1'),
(27, 'ANFITEATRO', 'ANFITEATRO', '0000-00-00 00:00:00', '1'),
(28, 'SISTEMAS', 'SISTEMAS', '0000-00-00 00:00:00', '1');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `disponibilidad`
--

CREATE TABLE `disponibilidad` (
  `id` int(11) NOT NULL,
  `idd` int(12) DEFAULT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `lunes` tinyint(1) NOT NULL,
  `martes` tinyint(1) NOT NULL,
  `miercoles` tinyint(1) NOT NULL,
  `jueves` tinyint(1) NOT NULL,
  `viernes` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `disponibilidad`
--

INSERT INTO `disponibilidad` (`id`, `idd`, `hora_inicio`, `hora_fin`, `lunes`, `martes`, `miercoles`, `jueves`, `viernes`) VALUES
(7, 1, '07:00:00', '08:00:00', 1, 0, 0, 0, 0),
(8, 1, '08:00:00', '09:00:00', 0, 1, 0, 0, 1),
(9, 1, '09:00:00', '10:00:00', 0, 0, 0, 0, 1),
(10, 2, '07:00:00', '08:00:00', 1, 0, 0, 0, 0),
(11, 2, '08:00:00', '09:00:00', 0, 1, 0, 1, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `licenciatura`
--

CREATE TABLE `licenciatura` (
  `idlicen` int(11) NOT NULL,
  `nombrelicenciatura` varchar(70) NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `licenciatura`
--

INSERT INTO `licenciatura` (`idlicen`, `nombrelicenciatura`, `descripcion`) VALUES
(1, 'Medicina', '...');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `materias`
--

CREATE TABLE `materias` (
  `idMateria` int(11) NOT NULL,
  `idlicen` varchar(300) NOT NULL,
  `Materia` int(12) NOT NULL,
  `idusuario` int(12) NOT NULL,
  `grupo` int(10) NOT NULL,
  `horario` varchar(100) NOT NULL,
  `sede` varchar(100) NOT NULL,
  `ht` int(4) NOT NULL,
  `hp` int(4) NOT NULL,
  `hora_semana` decimal(4,0) NOT NULL,
  `periodo` int(12) NOT NULL,
  `idplan` int(12) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `materias`
--

INSERT INTO `materias` (`idMateria`, `idlicen`, `Materia`, `idusuario`, `grupo`, `horario`, `sede`, `ht`, `hp`, `hora_semana`, `periodo`, `idplan`) VALUES
(4, 'DERECHO', 1, 103, 102, '1', '1', 1, 4, 5, 2, 1),
(14, 'ADMINISTRACION', 84, 104, 600, 'LU-VI: 8-9', 'Campus', 1, 3, 4, 2, 84);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mensajes`
--

CREATE TABLE `mensajes` (
  `idmensaje` int(11) NOT NULL,
  `idusuariomensaje` int(11) NOT NULL,
  `textomensaje` text NOT NULL,
  `estado` tinyint(4) NOT NULL DEFAULT 1,
  `fechamensaje` datetime NOT NULL,
  `fechacreada` datetime NOT NULL,
  `idusuario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `periodo`
--

CREATE TABLE `periodo` (
  `idperiodo` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `estado` int(1) NOT NULL,
  `escuela` int(12) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `periodo`
--

INSERT INTO `periodo` (`idperiodo`, `nombre`, `descripcion`, `estado`, `escuela`) VALUES
(1, 'U243', '...', 1, 2),
(2, 'C24B', '...', 1, 1),
(3, 'O24B', '...', 1, 3),
(4, 'B24B', '...', 1, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `planact`
--

CREATE TABLE `planact` (
  `id` int(11) NOT NULL,
  `Identificador` varchar(20) NOT NULL,
  `estado` int(12) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `planes`
--

CREATE TABLE `planes` (
  `No` int(12) NOT NULL,
  `CLAVE` varchar(20) DEFAULT NULL,
  `BLOQUE` varchar(20) DEFAULT NULL,
  `TIPO` varchar(40) DEFAULT NULL,
  `p_impartidos` int(2) NOT NULL,
  `ASIGNATURA` varchar(500) DEFAULT NULL,
  `CREDITOS` varchar(200) DEFAULT NULL,
  `NUCLEO` varchar(100) DEFAULT NULL,
  `HT` varchar(200) DEFAULT NULL,
  `HP` varchar(200) DEFAULT NULL,
  `THORAS` varchar(200) DEFAULT NULL,
  `SERIACION` varchar(700) DEFAULT NULL,
  `PLAN` varchar(700) DEFAULT NULL,
  `LICENCIATURA` varchar(700) DEFAULT NULL,
  `Estado` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `planes`
--

INSERT INTO `planes` (`No`, `CLAVE`, `BLOQUE`, `TIPO`, `p_impartidos`, `ASIGNATURA`, `CREDITOS`, `NUCLEO`, `HT`, `HP`, `THORAS`, `SERIACION`, `PLAN`, `LICENCIATURA`, `Estado`) VALUES
(1, 'L41801', '1', ' OBL', 1, 'INTRODUCCION AL ESTUDIO DEL DERECHO', '10', 'B', '4', '2', '6', '', 'LDE-F15', 'DERECHO', 1),
(2, 'L41802', '1', ' OBL', 1, 'LOGICA JURIDICA ', '2', 'B', '2', '2', '4', '', 'LDE-F15', 'DERECHO', 1),
(3, 'L41810', '2', ' OBL', 1, 'FILOSOFIA DEL DERECHO', '7', 'B', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(4, 'L41827', '5', 'OBL', 1, 'DELITOS EN PARTICULAR', '7', 'S', '3', '1', '4', 'LDE406', 'LDE-F15', 'DERECHO', 1),
(5, 'L41828', '7', 'OBL', 1, 'DERECHO INTERNACIONAL PUBLICO  ', '7', 'S', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(6, 'L41829', '8', 'OBL', 1, 'DERECHO INTERNACIONAL PRIVADO', '7', 'S', '3', '1', '4', 'L41828', 'LDE-F15', 'DERECHO', 1),
(7, 'L41831', '8', 'OBL', 1, 'DERECHO FISCAL', '7', 'I', '3', '1', '4', 'LDE702', 'LDE-F15', 'DERECHO', 1),
(8, 'L41837', '7', 'OBL', 1, 'DERECHO DE LA SEGURIDAD SOCIAL  ', '7', 'S', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(9, 'L41839', '6', 'OBL', 1, 'ACTOS, CONTRATOS Y SOCIEDADES MERCANTILES', '7', 'S', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(10, 'L41842', '7', 'OBL', 1, 'DERECHO MUNICIPAL', '7', 'S', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(11, 'LDE101', '1', ' OBL', 1, 'DERECHO ROMANO', '7', 'B', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(12, 'LDE102', '1', ' OBL', 1, 'HISTORIA DEL DERECHO', '7', 'B', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(13, 'LDE103', '1', ' OBL', 1, 'PROBLEMAS DE LA CIVILIZACION CONTEMPORANEA', '7', 'B', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(14, 'LDE104', '1', 'OPT', 1, 'TECNICAS DE EXPRESION ORAL Y ESCRITA', '6', 'B', '2', '2', '4', '', 'LDE-F15', 'DERECHO', 1),
(15, 'LDE105', '2', 'OPT', 1, 'ADMINISTRACION   ', '6', 'B', '2', '2', '4', '', 'LDE-F15', 'DERECHO', 1),
(16, 'LDE106', '1', 'OPT', 1, 'PSICOLOGIA ', '6', 'B', '2', '2', '4', '', 'LDE-F15', 'DERECHO', 1),
(17, 'LDE107', '2', 'OPT', 1, 'SOCIOLOGIA  ', '6', 'B', '2', '2', '4', '', 'LDE-F15', 'DERECHO', 1),
(18, 'LDE201', '2', 'OBL', 1, 'DERECHO DE LAS PERSONAS Y LA FAMILIA   ', '7', 'B', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(19, 'LDE202', '2', 'OBL', 1, 'PROBLEMAS CONTEMPORANEOS DE LA REALIDAD MEXICANA  ', '7', 'B', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(20, 'LDE203', '2', 'OBL', 1, 'TECNOLOGIAS DE LA INFORMACION Y LA COMUNICACION', '6', 'B', '2', '2', '4', '', 'LDE-F15', 'DERECHO', 1),
(21, 'LDE204', '2', 'OBL', 1, 'TEORIA DEL ESTADO', '7', 'B', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(22, 'LDE301', '3', 'OBL', 1, 'DERECHO DE LOS BIENES Y LAS SUCESIONES', '7', 'S', '3', '1', '4', 'LDE201', 'LDE-F15', 'DERECHO', 1),
(23, 'LDE302', '3', 'OBL', 1, 'DEONTOLOGIA Y AXIOLOGIA JURIDICA', '7', 'S', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(24, 'LDE303', '3', 'OBL', 1, 'INTERPRETACION Y ARGUMENTACION JURIDICA    ', '6', 'S', '2', '2', '4', '', 'LDE-F15', 'DERECHO', 1),
(25, 'LDE304', '3', 'OBL', 1, 'TEORIA CONSTITUCIONAL', '7', 'S', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(26, 'LDE305', '3', 'OBL', 1, 'TEORIA GENERAL DEL PROCESO ', '6', 'S', '2', '2', '4', '', 'LDE-F15', 'DERECHO', 1),
(27, 'LDE401', '4', 'OBL', 1, 'DERECHO ADMINISTRATIVO I ', '7', 'S', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(28, 'LDE402', '4', 'OBL', 1, 'DERECHO ECONOMICO', '7', 'S', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(29, 'LDE403', '4', 'OBL', 1, 'DERECHO DE LAS OBLIGACIONES     ', '7', 'S', '3', '1', '4', 'LDE301', 'LDE-F15', 'DERECHO', 1),
(30, 'LDE405', '4', 'OBL', 1, 'DERECHOS HUMANOS, CULTURA Y DEMOCRACIA', '7', 'S', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(31, 'LDE406', '4', 'OBL', 1, 'TEORIA GENERAL DEL DERECHO PENAL', '7', 'S', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(32, 'LDE501', '5', 'OBL', 1, 'DERECHO ADMINISTRATIVO II ', '7', 'S', '3', '1', '4', ' LDE401', 'LDE-F15', 'DERECHO', 1),
(33, 'LDE502', '5', 'OBL', 1, 'DERECHO AGRARIO Y SU PROCESO ', '6', 'S', '2', '2', '4', '', 'LDE-F15', 'DERECHO', 1),
(34, 'LDE503', '5', 'OBL', 1, 'DERECHO DE LOS CONTRATOS', '7', 'S', '3', '1', '4', 'LDE403', 'LDE-F15', 'DERECHO', 1),
(35, 'LDE504', '5', 'OBL', 1, 'DERECHO CONSTITUCIONAL', '7', 'S', '3', '1', '4', 'LDE304', 'LDE-F15', 'DERECHO', 1),
(36, 'LDE506', '5', 'OBL', 1, 'DERECHO DEL TRABAJO', '7', 'S', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(37, 'LDE601', '6', 'OBL', 1, 'DERECHOS FUNDAMENTALES', '7', 'S', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(38, 'LDE602', '6', 'OBL', 1, 'PROCESO ADMINISTRATIVO', '6', 'I', '2', '2', '4', 'LDE501', 'LDE-F15', 'DERECHO', 1),
(39, 'LDE603', '6', 'OBL', 1, 'PROCESO DEL TRABAJO  ', '6', 'I', '2', '2', '4', 'LDE506', 'LDE-F15', 'DERECHO', 1),
(40, 'LDE604', '6', 'OBL', 1, 'PROCESO CIVIL', '6', 'I', '2', '2', '4', 'LDE503', 'LDE-F15', 'DERECHO', 1),
(41, 'LDE605', '6', 'OBL', 1, 'PROCESO PENAL ', '6', 'I', '2', '2', '4', 'L41827', 'LDE-F15', 'DERECHO', 1),
(42, 'LDE701', '7', 'OBL', 1, 'DERECHO DE AMPARO', '8', 'S', '2', '4', '6', 'LDE601', 'LDE-F15', 'DERECHO', 1),
(43, 'LDE702', '7', 'OBL', 1, 'DERECHO FINANCIERO PUBLICO   ', '7', 'S', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(44, 'LDE703', '7', 'OBL', 1, 'METODOLOGIA DE LA INVESTIGACION JURIDICA ', '6', 'S', '2', '2', '4', '', 'LDE-F15', 'DERECHO', 1),
(45, 'LDE704', '7', 'OBL', 1, 'TITULOS Y OPERACIONES MERCANTILES  ', '6', 'S', '2', '2', '4', 'L41839', 'LDE-F15', 'DERECHO', 1),
(46, 'LDE801', '8', 'OBL', 1, 'DERECHO AMBIENTAL', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(47, 'LDE802', '8', 'OBL', 1, 'INVESTIGACION I   ', '5', 'I', '1', '3', '4', 'LDE703', 'LDE-F15', 'DERECHO', 1),
(48, 'LDE803', '8', 'OBL', 1, 'PROCESOS MERCANTILES ', '6', 'I', '2', '2', '4', 'LDE704', 'LDE-F15', 'DERECHO', 1),
(49, 'LDE804', '8', 'OBL', 1, 'PROBLEMAS SOCIALES EMERGENTES 1 ', '6', 'S', '2', '2', '4', '', 'LDE-F15', 'DERECHO', 1),
(50, 'LDE805', '8', 'OPT', 1, 'COMERCIO INTERNACIONAL', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(51, 'LDE806', '8', 'OPT', 1, 'CONTABILIDAD FISCAL', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(52, 'LDE807', '8', 'OPT', 1, 'CRIMINOLOGIA Y CRIMINALISTICA  ', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(53, 'LDE808', '8', 'OPT', 1, 'CULTURA DE LA LEGALIDAD', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(54, 'LDE809', '8', 'OPT', 1, 'DERECHO ADUANERO ', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(55, 'LDE810', '8', 'OPT', 1, 'DERECHO AMBIENTAL INTERNACIONAL', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(56, 'LDE811', '8', 'OPT', 1, 'DERECHO BANCARIO Y BURSATIL ', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(57, 'LDE812', '8', 'OPT', 1, 'DERECHO CONSTITUCIONAL COMPARADO', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(58, 'LDE813', '8', 'OPT', 1, 'DERECHO DE LA INFORMATICA ', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(59, 'LDE814', '8', 'OPT', 1, 'DERECHO DE LA PROPIEDAD INTELECTUAL', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(60, 'LDE815', '8', 'OPT', 1, 'DERECHO ELECTORAL', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(61, 'LDE816', '9', 'OPT', 1, 'DERECHO ENERGETICO', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(62, 'LDE817', '9', 'OPT', 1, 'DERECHO LEGISLATIVO', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(63, 'LDE818', '9', 'OPT', 1, 'DERECHO NOTARIAL Y REGISTRAL', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(64, 'LDE819', '9', 'OPT', 1, 'DERECHOS DEL CONSUMIDOR', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(65, 'LDE820', '8', 'OPT', 1, 'DERECHOS UNIVERSITARIOS ', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(66, 'LDE821', '9', 'OPT', 1, 'EPISTEMOLOGIA Y SEMIOTICA JURIDICA', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(67, 'LDE822', '9', 'OPT', 1, 'MEDIOS ALTERNOS DE SOLUCION AL CONFLICTO', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(68, 'LDE823', '9', 'OPT', 1, 'JURISPRUDENCIA', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(69, 'LDE824', '9', 'OPT', 1, 'JUSTICIA PARA ADOLESCENTES', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(70, 'LDE825', '9', 'OPT', 1, 'MEDICINA FORENSE', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(71, 'LDE826', '9', 'OPT', 1, 'SEGURIDAD PUBLICA', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(72, 'LDE827', '9', 'OPT', 1, 'SISTEMAS JURIDICOS CONTEMPORANEOS', '7', 'I', '3', '1', '4', '', 'LDE-F15', 'DERECHO', 1),
(73, 'LDE901', '9', 'OBL', 1, 'INVESTIGACION II ', '5', 'I', '1', '3', '4', '', 'LDE-F15', 'DERECHO', 1),
(74, 'LDE902', '9', 'OBL', 1, 'PROCESO INTERNACIONAL ', '6', 'I', '2', '2', '4', 'L41829', 'LDE-F15', 'DERECHO', 1),
(75, 'LDE903', '9', 'OBL', 1, 'PROBLEMAS SOCIALES EMERGENTES 2     ', '6', 'S', '2', '2', '4', '', 'LDE-F15', 'DERECHO', 1),
(76, 'LDED01', '10', 'OBL', 1, 'PRACTICA PROFESIONAL', '30', 'I', '0', '0', '0', '', 'LDE-F15', 'DERECHO', 1),
(77, 'LMU209', '2', 'OBL', 1, 'INGLES 5    ', '6', 'B', '2', '2', '4', '', 'LDE-F15', 'DERECHO', 1),
(78, 'LMU306', '3', 'OBL', 1, 'INGLES 6', '6', 'B', '2', '2', '4', 'LMU209', 'LDE-F15', 'DERECHO', 1),
(79, 'LMU404', '4', 'OBL', 1, 'INGLES 7', '6', 'B', '2', '2', '4', 'LMU306', 'LDE-F15', 'DERECHO', 1),
(80, 'LMU505', '5', 'OBL', 1, 'INGLES 8', '6', 'B', '2', '2', '4', 'LMU404', 'LDE-F15', 'DERECHO', 1),
(81, 'CLAVE', 'BLOQUE', 'TIPO', 0, 'Asignatura', 'Creditos', 'Nucleo', 'Ht', 'Hp', 'Th', 'Seriacion', 'Plan', 'Lic', 0),
(82, 'L41801', '1', ' OBL', 1, 'INTRODUCCION AL ESTUDIO DEL DERECHO', '10', 'B', '4', '2', '6', '', 'LAD-F16', 'ADMINISTRACION', 1),
(83, 'L41802', '1', ' OBL', 1, 'LOGICA JURIDICA ', '2', 'B', '2', '2', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(84, 'L41810', '2', ' OBL', 1, 'FILOSOFIA DEL DERECHO', '7', 'B', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(85, 'L41827', '5', 'OBL', 1, 'DELITOS EN PARTICULAR', '7', 'S', '3', '1', '4', 'LDE406', 'LAD-F16', 'ADMINISTRACION', 1),
(86, 'L41828', '7', 'OBL', 1, 'DERECHO INTERNACIONAL PUBLICO  ', '7', 'S', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(87, 'L41829', '8', 'OBL', 1, 'DERECHO INTERNACIONAL PRIVADO', '7', 'S', '3', '1', '4', 'L41828', 'LAD-F16', 'ADMINISTRACION', 1),
(88, 'L41831', '8', 'OBL', 1, 'DERECHO FISCAL', '7', 'I', '3', '1', '4', 'LDE702', 'LAD-F16', 'ADMINISTRACION', 1),
(89, 'L41837', '7', 'OBL', 1, 'DERECHO DE LA SEGURIDAD SOCIAL  ', '7', 'S', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(90, 'L41839', '6', 'OBL', 1, 'ACTOS, CONTRATOS Y SOCIEDADES MERCANTILES', '7', 'S', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(91, 'L41842', '7', 'OBL', 1, 'DERECHO MUNICIPAL', '7', 'S', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(92, 'LDE101', '1', ' OBL', 1, 'DERECHO ROMANO', '7', 'B', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(93, 'LDE102', '1', ' OBL', 1, 'HISTORIA DEL DERECHO', '7', 'B', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(94, 'LDE103', '1', ' OBL', 1, 'PROBLEMAS DE LA CIVILIZACION CONTEMPORANEA', '7', 'B', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(95, 'LDE104', '1', 'OPT', 1, 'TECNICAS DE EXPRESION ORAL Y ESCRITA', '6', 'B', '2', '2', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(96, 'LDE105', '2', 'OPT', 1, 'ADMINISTRACION   ', '6', 'B', '2', '2', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(97, 'LDE106', '1', 'OPT', 1, 'PSICOLOGIA ', '6', 'B', '2', '2', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(98, 'LDE107', '2', 'OPT', 1, 'SOCIOLOGIA  ', '6', 'B', '2', '2', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(99, 'LDE201', '2', 'OBL', 1, 'DERECHO DE LAS PERSONAS Y LA FAMILIA   ', '7', 'B', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(100, 'LDE202', '2', 'OBL', 1, 'PROBLEMAS CONTEMPORANEOS DE LA REALIDAD MEXICANA  ', '7', 'B', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(101, 'LDE203', '2', 'OBL', 1, 'TECNOLOGIAS DE LA INFORMACION Y LA COMUNICACION', '6', 'B', '2', '2', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(102, 'LDE204', '2', 'OBL', 1, 'TEORIA DEL ESTADO', '7', 'B', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(103, 'LDE301', '3', 'OBL', 1, 'DERECHO DE LOS BIENES Y LAS SUCESIONES', '7', 'S', '3', '1', '4', 'LDE201', 'LAD-F16', 'ADMINISTRACION', 1),
(104, 'LDE302', '3', 'OBL', 1, 'DEONTOLOGIA Y AXIOLOGIA JURIDICA', '7', 'S', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(105, 'LDE303', '3', 'OBL', 1, 'INTERPRETACION Y ARGUMENTACION JURIDICA    ', '6', 'S', '2', '2', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(106, 'LDE304', '3', 'OBL', 1, 'TEORIA CONSTITUCIONAL', '7', 'S', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(107, 'LDE305', '3', 'OBL', 1, 'TEORIA GENERAL DEL PROCESO ', '6', 'S', '2', '2', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(108, 'LDE401', '4', 'OBL', 1, 'DERECHO ADMINISTRATIVO I ', '7', 'S', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(109, 'LDE402', '4', 'OBL', 1, 'DERECHO ECONOMICO', '7', 'S', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(110, 'LDE403', '4', 'OBL', 1, 'DERECHO DE LAS OBLIGACIONES     ', '7', 'S', '3', '1', '4', 'LDE301', 'LAD-F16', 'ADMINISTRACION', 1),
(111, 'LDE405', '4', 'OBL', 1, 'DERECHOS HUMANOS, CULTURA Y DEMOCRACIA', '7', 'S', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(112, 'LDE406', '4', 'OBL', 1, 'TEORIA GENERAL DEL DERECHO PENAL', '7', 'S', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(113, 'LDE501', '5', 'OBL', 1, 'DERECHO ADMINISTRATIVO II ', '7', 'S', '3', '1', '4', ' LDE401', 'LAD-F16', 'ADMINISTRACION', 1),
(114, 'LDE502', '5', 'OBL', 1, 'DERECHO AGRARIO Y SU PROCESO ', '6', 'S', '2', '2', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(115, 'LDE503', '5', 'OBL', 1, 'DERECHO DE LOS CONTRATOS', '7', 'S', '3', '1', '4', 'LDE403', 'LAD-F16', 'ADMINISTRACION', 1),
(116, 'LDE504', '5', 'OBL', 1, 'DERECHO CONSTITUCIONAL', '7', 'S', '3', '1', '4', 'LDE304', 'LAD-F16', 'ADMINISTRACION', 1),
(117, 'LDE506', '5', 'OBL', 1, 'DERECHO DEL TRABAJO', '7', 'S', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(118, 'LDE601', '6', 'OBL', 1, 'DERECHOS FUNDAMENTALES', '7', 'S', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(119, 'LDE602', '6', 'OBL', 1, 'PROCESO ADMINISTRATIVO', '6', 'I', '2', '2', '4', 'LDE501', 'LAD-F16', 'ADMINISTRACION', 1),
(120, 'LDE603', '6', 'OBL', 1, 'PROCESO DEL TRABAJO  ', '6', 'I', '2', '2', '4', 'LDE506', 'LAD-F16', 'ADMINISTRACION', 1),
(121, 'LDE604', '6', 'OBL', 1, 'PROCESO CIVIL', '6', 'I', '2', '2', '4', 'LDE503', 'LAD-F16', 'ADMINISTRACION', 1),
(122, 'LDE605', '6', 'OBL', 1, 'PROCESO PENAL ', '6', 'I', '2', '2', '4', 'L41827', 'LAD-F16', 'ADMINISTRACION', 1),
(123, 'LDE701', '7', 'OBL', 1, 'DERECHO DE AMPARO', '8', 'S', '2', '4', '6', 'LDE601', 'LAD-F16', 'ADMINISTRACION', 1),
(124, 'LDE702', '7', 'OBL', 1, 'DERECHO FINANCIERO PUBLICO   ', '7', 'S', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(125, 'LDE703', '7', 'OBL', 1, 'METODOLOGIA DE LA INVESTIGACION JURIDICA ', '6', 'S', '2', '2', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(126, 'LDE704', '7', 'OBL', 1, 'TITULOS Y OPERACIONES MERCANTILES  ', '6', 'S', '2', '2', '4', 'L41839', 'LAD-F16', 'ADMINISTRACION', 1),
(127, 'LDE801', '8', 'OBL', 1, 'DERECHO AMBIENTAL', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(128, 'LDE802', '8', 'OBL', 1, 'INVESTIGACION I   ', '5', 'I', '1', '3', '4', 'LDE703', 'LAD-F16', 'ADMINISTRACION', 1),
(129, 'LDE803', '8', 'OBL', 1, 'PROCESOS MERCANTILES ', '6', 'I', '2', '2', '4', 'LDE704', 'LAD-F16', 'ADMINISTRACION', 1),
(130, 'LDE804', '8', 'OBL', 1, 'PROBLEMAS SOCIALES EMERGENTES 1 ', '6', 'S', '2', '2', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(131, 'LDE805', '8', 'OPT', 1, 'COMERCIO INTERNACIONAL', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(132, 'LDE806', '8', 'OPT', 1, 'CONTABILIDAD FISCAL', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(133, 'LDE807', '8', 'OPT', 1, 'CRIMINOLOGIA Y CRIMINALISTICA  ', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(134, 'LDE808', '8', 'OPT', 1, 'CULTURA DE LA LEGALIDAD', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(135, 'LDE809', '8', 'OPT', 1, 'DERECHO ADUANERO ', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(136, 'LDE810', '8', 'OPT', 1, 'DERECHO AMBIENTAL INTERNACIONAL', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(137, 'LDE811', '8', 'OPT', 1, 'DERECHO BANCARIO Y BURSATIL ', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(138, 'LDE812', '8', 'OPT', 1, 'DERECHO CONSTITUCIONAL COMPARADO', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(139, 'LDE813', '8', 'OPT', 1, 'DERECHO DE LA INFORMATICA ', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(140, 'LDE814', '8', 'OPT', 1, 'DERECHO DE LA PROPIEDAD INTELECTUAL', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(141, 'LDE815', '8', 'OPT', 1, 'DERECHO ELECTORAL', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(142, 'LDE816', '9', 'OPT', 1, 'DERECHO ENERGETICO', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(143, 'LDE817', '9', 'OPT', 1, 'DERECHO LEGISLATIVO', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(144, 'LDE818', '9', 'OPT', 1, 'DERECHO NOTARIAL Y REGISTRAL', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(145, 'LDE819', '9', 'OPT', 1, 'DERECHOS DEL CONSUMIDOR', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(146, 'LDE820', '8', 'OPT', 1, 'DERECHOS UNIVERSITARIOS ', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(147, 'LDE821', '9', 'OPT', 1, 'EPISTEMOLOGIA Y SEMIOTICA JURIDICA', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(148, 'LDE822', '9', 'OPT', 1, 'MEDIOS ALTERNOS DE SOLUCION AL CONFLICTO', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(149, 'LDE823', '9', 'OPT', 1, 'JURISPRUDENCIA', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(150, 'LDE824', '9', 'OPT', 1, 'JUSTICIA PARA ADOLESCENTES', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(151, 'LDE825', '9', 'OPT', 1, 'MEDICINA FORENSE', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(152, 'LDE826', '9', 'OPT', 1, 'SEGURIDAD PUBLICA', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(153, 'LDE827', '9', 'OPT', 1, 'SISTEMAS JURIDICOS CONTEMPORANEOS', '7', 'I', '3', '1', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(154, 'LDE901', '9', 'OBL', 1, 'INVESTIGACION II ', '5', 'I', '1', '3', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(155, 'LDE902', '9', 'OBL', 1, 'PROCESO INTERNACIONAL ', '6', 'I', '2', '2', '4', 'L41829', 'LAD-F16', 'ADMINISTRACION', 1),
(156, 'LDE903', '9', 'OBL', 1, 'PROBLEMAS SOCIALES EMERGENTES 2     ', '6', 'S', '2', '2', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(157, 'LDED01', '10', 'OBL', 1, 'PRACTICA PROFESIONAL', '30', 'I', '0', '0', '0', '', 'LAD-F16', 'ADMINISTRACION', 1),
(158, 'LMU209', '2', 'OBL', 1, 'INGLES 5    ', '6', 'B', '2', '2', '4', '', 'LAD-F16', 'ADMINISTRACION', 1),
(159, 'LMU306', '3', 'OBL', 1, 'INGLES 6', '6', 'B', '2', '2', '4', 'LMU209', 'LAD-F16', 'ADMINISTRACION', 1),
(160, 'LMU404', '4', 'OBL', 1, 'INGLES 7', '6', 'B', '2', '2', '4', 'LMU306', 'LAD-F16', 'ADMINISTRACION', 1),
(161, 'LMU505', '5', 'OBL', 1, 'INGLES 8', '6', 'B', '2', '2', '4', 'LMU404', 'LAD-F16', 'ADMINISTRACION', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sede`
--

CREATE TABLE `sede` (
  `id` int(11) NOT NULL,
  `Nombre` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sede`
--

INSERT INTO `sede` (`id`, `Nombre`) VALUES
(1, 'CAMPUS'),
(2, 'UNIPRE'),
(3, 'ODONTO'),
(4, 'BUCODENTAL');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipocurso`
--

CREATE TABLE `tipocurso` (
  `idtipo` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(90) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipocurso`
--

INSERT INTO `tipocurso` (`idtipo`, `nombre`, `descripcion`) VALUES
(1, 'CAPACITACION PEDAGOGICO-DIDACTICO', '...'),
(2, 'CAPACITACION CAMPO DISCIPLINAR', '...'),
(3, 'CAPACITACION AMBITO ESCOLAR', '...'),
(4, 'CAPACITACION AMBITO DE HERRAMIENTAS DIGITALES', '...'),
(5, 'CAPACITACION AMBITO DE HABILIDADES EMOCIONALES', '...'),
(6, 'CAPACITACION AMBITO DE LA INCLUSION Y EQUIDAD DE G', '...'),
(7, 'CURRICULUM', 'Curriculum del docente'),
(8, 'DATOS FISCALES', 'Datos Fiscales del docente'),
(9, 'EVALUACION DOCENTE', 'Evaluacion Docente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipousuario`
--

CREATE TABLE `tipousuario` (
  `idtipousuario` int(11) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `descripcion` varchar(45) NOT NULL,
  `fechacreada` datetime NOT NULL,
  `idusuario` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Volcado de datos para la tabla `tipousuario`
--

INSERT INTO `tipousuario` (`idtipousuario`, `nombre`, `descripcion`, `fechacreada`, `idusuario`) VALUES
(1, 'Administrador', 'Con priviliegios de gestionar todo el sistema', '2020-01-18 00:00:00', '1'),
(2, 'Empleado', 'Registro de checadas', '2020-01-19 00:30:13', 'admin'),
(3, 'Docente', 'Docente', '2024-02-09 13:36:34', '1'),
(4, 'Administrativo', '...', '2024-02-13 18:56:13', '1');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tpago`
--

CREATE TABLE `tpago` (
  `idPago` int(11) NOT NULL,
  `nombre` varchar(123) NOT NULL,
  `descripcion` varchar(400) NOT NULL,
  `cantidad` varchar(400) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tpago`
--

INSERT INTO `tpago` (`idPago`, `nombre`, `descripcion`, `cantidad`) VALUES
(1, 'LICENCIATURA', '...', '1000'),
(2, 'MAESTRÍA', '...', '1000'),
(3, 'DOCTORADO', '...', '1000');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `idusuario` int(11) NOT NULL,
  `nombre` varchar(45) DEFAULT 'Sin dato',
  `apellidos` varchar(45) DEFAULT 'Sin dato',
  `licenciatura` varchar(200) DEFAULT 'Sin dato',
  `ultimoGrado` varchar(60) DEFAULT 'Sin dato',
  `especialidad` varchar(70) DEFAULT 'Sin dato',
  `idPag` int(12) NOT NULL,
  `Telefono` int(10) DEFAULT 0,
  `RFC` varchar(12) DEFAULT 'Sin dato',
  `login` varchar(45) DEFAULT 'Sin dato',
  `clave` text DEFAULT 'Sin dato',
  `iddepartamento` int(11) NOT NULL,
  `idtipousuario` int(11) NOT NULL,
  `email` varchar(45) DEFAULT 'Sin dato',
  `password` varchar(64) DEFAULT 'Sin dato',
  `imagen` varchar(50) DEFAULT NULL,
  `estado` tinyint(4) DEFAULT 1,
  `fechacreado` datetime DEFAULT NULL,
  `usuariocreado` varchar(45) DEFAULT '',
  `codigo_persona` varchar(20) DEFAULT 'Sin dato',
  `idmensaje` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`idusuario`, `nombre`, `apellidos`, `licenciatura`, `ultimoGrado`, `especialidad`, `idPag`, `Telefono`, `RFC`, `login`, `clave`, `iddepartamento`, `idtipousuario`, `email`, `password`, `imagen`, `estado`, `fechacreado`, `usuariocreado`, `codigo_persona`, `idmensaje`) VALUES
(1, 'Administrador', 'Sistema', 'Ingenieria', 'Sistemas', 'Ing en desarrollo de softwar', 1, 2147483647, '202401', 'admin', '35b65268d7bda7822eeddef47c2bf843', 1, 1, 'administrador@cus21.edu.mx', '21232f297a57a5a743894a0e4a801fc3', '1708649652.png', 1, '0000-00-00 00:00:00', 'Administrador', '202401', 1),
(103, 'Yire', 'Ramírez', '...', '....', '...', 1, 0, '...', 'Yire', 'a3076a16377278be097bd6f60afb07a9', 3, 1, 'admin@admin.com', '54f0b59fd5e3a049e7270169118a0064', '1731884257.jpg', 1, '2024-11-17 16:57:36', 'Yire', 'rrfvNQ', 0),
(104, 'Docente de', 'Prueba', '...', '...', '...', 1, 1234567890, '12345', 'ejemplo', '1569c63870e905b93590357f3c20f2c7', 1, 3, 'ejemplo@ejemplo.com', '2f1767dc31e7a8dc68b2c21bf07984ff', '1731885211.jpg', 1, '2024-11-17 17:13:30', 'Docente de', 'ejemplo', 0),
(105, 'Alfredo', 'Gordillo González', 'Administracion', 'Doctor en Educacion', 'Administracion', 1, 2147483647, 'aggges21', 'aggges21', 'a99f509f56f338828bb18354f46e1fd1', 2, 3, 'alfredo.gordillo@cus21.edu.mx', '69f5a9bdaa9c2d9409e81959bbb0a9f2', '1732123968.JPG', 1, '2024-11-20 11:25:51', 'Alfredo', 'aggges21', 0),
(200, 'JESUS ', 'ALBARRAN GONZALEZ', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACI?N', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACI?N', '', 1, 111111111, 'Aagj921116', 'aagj921116', '', 1, 3, 'doc.jesusalbarran@cus21.edu.mx', '6f97cf127ebd1e6b33dd21b4e7556317', 'hombre.png', 1, '0000-00-00 00:00:00', 'JESUS ', 'aagj921116', 1),
(201, 'EDGAR ', 'ALBARRAN SANTAMARIA', 'LICENCIATURA EN PSICOLOGIA', 'LICENCIATURA EN PSICOLOGIA', '', 2, 111111111, 'Aase730219', 'aase730219', '', 1, 3, 'doc.edgaralbarran@cus21.edu.mx', '7d352930ac90e0b81c2df6243ecae8ab', 'hombre.png', 1, '0000-00-00 00:00:00', 'EDGAR ', 'aase730219', 1),
(202, 'ADAN ', 'ANGELES JARAMILLO', 'LICENCIATURA EN FILOSOFIA    ', 'LICENCIATURA EN FILOSOFIA    ', '', 1, 111111111, 'Aeja760921', 'aeja760921', '', 1, 3, 'doc.adanangeles@cus21.edu.mx', '28ab9aa6d62d71a8cb3ecad769db8d65', 'hombre.png', 1, '0000-00-00 00:00:00', 'ADAN ', 'aeja760921', 1),
(203, 'JOSE EDUARDO', 'ARCHUNDIA ROSAS', 'LICENCIATURA EN GASTRONOMIA', 'LICENCIATURA EN GASTRONOMIA', '', 1, 111111111, 'Aure910822', 'aure910822', '', 1, 3, 'doc.eduardoarchundia@cus21.edu.mx', '46a0b3be207b1a27c65f890ed52df356', 'hombre.png', 1, '0000-00-00 00:00:00', 'JOSE EDUARDO', 'aure910822', 1),
(204, 'ARMANDO ', 'ARGUELLES GARCIA', 'LICENCIATURA EN ADMINISTRACION PUBLICA', 'LICENCIATURA EN ADMINISTRACION PUBLICA', '', 1, 111111111, 'Auga600527', 'auga600527', '', 1, 3, 'doc.armandoarguelles@cus21.edu.mx', '510a2377aab743ed5733cf58aaeb8e18', 'hombre.png', 1, '0000-00-00 00:00:00', 'ARMANDO ', 'auga600527', 1),
(205, 'FRANCISCO ', 'ARIAS GARDU?O', 'MAESTR?A EN FISIOTERAPIA Y KINESIOLOG?A DEPORTIVA.', 'MAESTR?A EN FISIOTERAPIA Y KINESIOLOG?A DEPORTIVA.', '', 2, 111111111, 'Aigf951031', 'aigf951031', '', 1, 3, 'doc.franciscoarias@cus21.edu.mx', '436c2379ef0f21f497b914ee86fb2cc2', 'hombre.png', 1, '0000-00-00 00:00:00', 'FRANCISCO ', 'aigf951031', 1),
(206, 'RAUL ', 'BARBA CRUZ', 'LICENCIATURA EN PSICOLOGIA', 'LICENCIATURA EN PSICOLOGIA', '', 1, 111111111, 'Bacr830921', 'bacr830921', '', 1, 3, 'doc.raulcruz@cus21.edu.mx', 'ffb60d1284c05e133a82a0d513fe5e0a', 'hombre.png', 1, '0000-00-00 00:00:00', 'RAUL ', 'bacr830921', 1),
(207, 'OSCAR BENJAMIN', 'BECERRIL SALGUERO', 'LICENCIATURA EN GASTRONOMIA CON ADMINISTRACION EN ALIMENTOS Y BEBIDAS / MAESTRIA EN PRODUCCION PANADERA, REPOSTERA Y CONFITERIA INTERNACIONAL', 'LICENCIATURA EN GASTRONOMIA CON ADMINISTRACION EN ALIMENTOS ', '', 1, 111111111, 'Beso780722', 'beso780722', '', 1, 3, 'doc.oscarbecerril@cus21.edu.mx', 'f440c4a8f95ae36d29f69625a0806bbcc81527040b1d50b0d624d7c1d8817397', 'hombre.png', 1, '0000-00-00 00:00:00', 'OSCAR BENJAMIN', 'beso780722', 1),
(208, 'YADIR DAMIAN', 'BERNAL CRUZ', 'LICENCIADO EN COMUNICACI?N', 'LICENCIADO EN COMUNICACI?N', '', 1, 111111111, 'Becy921117', 'becy921117', '', 1, 3, 'doc.yadirbernal@cus21.edu.mx', '6b2bdb9cc47a265169ad35afbbc0e1bb', 'hombre.png', 1, '0000-00-00 00:00:00', 'YADIR DAMIAN', 'becy921117', 1),
(209, 'LUIS ALEJANDRO', 'BOBADILLA ARIZMENDI', 'LICENCIATURA EN DERECHO', 'LICENCIATURA EN DERECHO', '', 1, 111111111, 'Boal880825', 'boal880825', '', 1, 3, 'doc.luisalejandrobobadilla@cus21.edu.mx', '3b5c4a4d42129d22c01fa7bb8d77f0b3', 'hombre.png', 1, '0000-00-00 00:00:00', 'LUIS ALEJANDRO', 'boal880825', 1),
(210, 'ABRAHAM ', 'CAMACHO TRIGUEROS', 'LICENCIATURA EN COMUNICACI?N', 'LICENCIATURA EN COMUNICACI?N', '', 2, 111111111, 'Cata841208', 'cata841208', '', 1, 3, 'doc.abrahamcamacho@cus21.edu.mx', 'a2d44349561cbb353425ebc74b3dd87b', 'hombre.png', 1, '0000-00-00 00:00:00', 'ABRAHAM ', 'cata841208', 1),
(211, 'ALEXIS ', 'CASAS ELENO', 'CIRUJANO DENTISTA.', 'CIRUJANO DENTISTA.', '', 1, 111111111, 'Caea860530', 'caea860530', '', 1, 3, 'doc.alexiscasas@cus21.edu.mx', '44738436ae29fb92645cd3884a8753f1', 'hombre.png', 1, '0000-00-00 00:00:00', 'ALEXIS ', 'caea860530', 1),
(212, 'HORACIO ', 'CASTILLEJOS EHUAN', 'LICENCIATURA EN ADMINISTRACI?N Y MERCADOTECNIA', 'LICENCIATURA EN ADMINISTRACI?N Y MERCADOTECNIA', '', 1, 111111111, 'Caeh740206', 'caeh740206', '', 1, 3, 'doc.horaciocastillejos@cus21.edu.mx', 'aa7bf48e515c96a2909d142f0185d730', 'hombre.png', 1, '0000-00-00 00:00:00', 'HORACIO ', 'caeh740206', 1),
(213, 'DANIEL ', 'CHAVEZ VIZCARRA', 'INGENIERIA EN TECNOLOGIA INTERACTIVA Y ANIMACION DIGITAL', 'INGENIERIA EN TECNOLOGIA INTERACTIVA Y ANIMACION DIGITAL', '', 1, 111111111, 'Cavd891124', 'cavd891124', '', 1, 3, 'doc.danielchavez@cus21.edu.mx', '3de802acd73256384846a4db17db0741', 'hombre.png', 1, '0000-00-00 00:00:00', 'DANIEL ', 'cavd891124', 1),
(214, 'MAURICIO ', 'CISNEROS ACEVES', 'MAESTRIA EN CIENCIAS PENALES CON ESPECIALIDAD EN AREA DE CRIMINOLOGIA', 'MAESTRIA EN CIENCIAS PENALES CON ESPECIALIDAD EN AREA DE CRI', 'MAESTRIA EN CIENCIAS PENALES CON ESPECIALIDAD EN AREA DE CRIMINOLOGIA', 2, 111111111, 'Ciam560922', 'ciam560922', '', 1, 3, 'doc.mauriciocisneros@cus21.edu.mx', 'f8de5c022a77d0353a11460509c5baa6', 'hombre.png', 1, '0000-00-00 00:00:00', 'MAURICIO ', 'ciam560922', 1),
(215, 'JOSE EDUARDO', 'CROSBY JIMENEZ', 'LICENCIATURA EN GASTRONOMIA', 'LICENCIATURA EN GASTRONOMIA', '', 1, 111111111, 'Cojx930820', 'cojx930820', '', 1, 3, 'doc.eduardocrosby@cus21.edu.mx', 'cafc9c1a6e3306cb81a03dad8c502a86', 'hombre.png', 1, '0000-00-00 00:00:00', 'JOSE EDUARDO', 'cojx930820', 1),
(216, 'CLAUDIO MANUEL', 'CRUZ FIERRO', 'MEDICO CIRUJANO', 'MEDICO CIRUJANO', '', 2, 111111111, 'Cufc550814', 'cufc550814', '', 1, 3, 'doc.claudiocruz@cus21.edu.mx', '80d0d023428d425e4131267870bab461', 'hombre.png', 1, '0000-00-00 00:00:00', 'CLAUDIO MANUEL', 'cufc550814', 1),
(217, 'EDUARDO ', 'CUEVAS PEREZ', 'LICENCIATURA EN BIOLOGIA', 'LICENCIATURA EN BIOLOGIA', '', 1, 111111111, 'Cupe820410', 'cupe820410', '', 1, 3, 'doc.eduardocuevas@cus21.edu.mx', '49a40046fdd8e4b0eb79d31a8539b125', 'hombre.png', 1, '0000-00-00 00:00:00', 'EDUARDO ', 'cupe820410', 1),
(218, 'FLORES PELAYO', 'DEL VILLAR', 'LICENCIADO EN ARTES VISUALES', 'LICENCIADO EN ARTES VISUALES', '', 1, 111111111, 'Vifp870404', 'vifp870404', '', 1, 3, 'doc.pelayodelvillar@cus21.edu.mx', '0cf4dafb286e33305be2d9ddec4b8d13', 'hombre.png', 1, '0000-00-00 00:00:00', 'FLORES PELAYO', 'vifp870404', 1),
(219, 'CESAR ABDIEL', 'DESALES GARCIA', 'LICENCIATURA EN TERAPIA FISICA', 'LICENCIATURA EN TERAPIA FISICA', '', 1, 111111111, 'Degc921014', 'degc921014', '', 1, 3, 'doc.cesardesales@cus21.edu.mx', '2ced348e82f1ae00947c31b7eaba9161', 'hombre.png', 1, '0000-00-00 00:00:00', 'CESAR ABDIEL', 'degc921014', 1),
(220, 'LUIS ANGEL', 'DOMINGUEZ PERALTA', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', '', 1, 111111111, 'Dopl930407', 'dopl930407', '', 1, 3, 'doc.luisdominguez@cus21.edu.mx', '13e96bd46cda801258e8015c74223b2d', 'hombre.png', 1, '0000-00-00 00:00:00', 'LUIS ANGEL', 'dopl930407', 1),
(221, 'CARLOS ', 'DOROTEO CHIMAL', 'LICENCIATURA EN CIRUJANO DENTISTA ', 'LICENCIATURA EN CIRUJANO DENTISTA ', '', 3, 111111111, 'Docc860121', 'docc860121', '', 1, 3, 'doc.carlosdoroteo@cus21.edu.mx', 'ce6b67a27cde22481bde3741b38e07e8', 'hombre.png', 1, '0000-00-00 00:00:00', 'CARLOS ', 'docc860121', 1),
(222, 'OSCAR ', 'ENCISO SALAZAR', 'L. EN ANIMACI?N Y ARTE DIGITAL', 'L. EN ANIMACI?N Y ARTE DIGITAL', '', 2, 111111111, 'Eiso881007', 'eiso881007', '', 1, 3, 'doc.oscarenciso@cus21.edu.mx', 'c8c759bd37b653814881e5fe53777d2f', 'hombre.png', 1, '0000-00-00 00:00:00', 'OSCAR ', 'eiso881007', 1),
(223, 'JESUS ', 'ESPINOSA LIMON', 'DOCTOR EN DERECHOS HUMANOS', 'DOCTOR EN DERECHOS HUMANOS', '', 3, 111111111, 'Eilj790318', 'eilj790318', '', 1, 3, 'doc.jesusespinosa@cus21.edu.mx', '46ae0da1cc050424d89f148b859c59d8', 'hombre.png', 1, '0000-00-00 00:00:00', 'JESUS ', 'eilj790318', 1),
(224, 'RAUL ', 'ESTRADA CARRANZA', 'LICENCIATURA EN SOCIOLOGIA', 'LICENCIATURA EN SOCIOLOGIA', '', 1, 111111111, 'Eacr550529', 'eacr550529', '', 1, 3, 'doc.raulestrada@cus21.edu.mx', '808765a770a3e2997d7130a56c133dae', 'hombre.png', 1, '0000-00-00 00:00:00', 'RAUL ', 'eacr550529', 1),
(225, 'RODRIGO ', 'FERNANDEZ DE LA PE?A', 'MAESTRIA EN COMUNICACI?N Y MAESTRIA EN ECONOM?A', 'MAESTRIA EN COMUNICACI?N Y MAESTRIA EN ECONOM?A', '', 2, 111111111, 'Fepr771005', 'fepr771005', '', 1, 3, 'doc.rodrigofernandez@cus21.edu.mx', 'bafda928a5876850a817cd8877042766', 'hombre.png', 1, '0000-00-00 00:00:00', 'RODRIGO ', 'fepr771005', 1),
(226, 'VALENTE ', 'FLORES PADUANO', 'LICENCIATURA EN RELACIONES ECON?MICAS INTERNACIONALES', 'LICENCIATURA EN RELACIONES ECON?MICAS INTERNACIONALES', '', 1, 111111111, 'Fopv870501', 'fopv870501', '', 1, 3, 'doc.valenteflores@cus21.edu.mx', 'e2d7fff5641233228b81c6833f58c113', 'hombre.png', 1, '0000-00-00 00:00:00', 'VALENTE ', 'fopv870501', 1),
(227, 'CARLOS IGNACIO', 'FONSECA NAVA', 'LICENCIATURA EN TERAPIA OCUPACIONAL', 'LICENCIATURA EN TERAPIA OCUPACIONAL', '', 1, 111111111, 'Fonc900425', 'fonc900425', '', 1, 3, 'doc.carlosfonseca@cus21.edu.mx', '400621fe3a954f20ae65715ab8e21053', 'hombre.png', 1, '0000-00-00 00:00:00', 'CARLOS IGNACIO', 'fonc900425', 1),
(228, 'NEFTALI ', 'GAMBOA SANCHEZ', 'LICENCIADO EN PSICOLOGIA - FILOSOFIA', 'LICENCIADO EN PSICOLOGIA - FILOSOFIA', '', 2, 111111111, 'Gasn890914', 'gasn890914', '', 1, 3, 'doc.neftaligamboa@cus21.edu.mx', 'd3424895d016acb328ccd6345fc51693', 'hombre.png', 1, '0000-00-00 00:00:00', 'NEFTALI ', 'gasn890914', 1),
(229, 'ALVARO NOE', 'GARCIA CORONA', 'IDIOMAS', 'IDIOMAS', '', 1, 111111111, 'Gaca900417', 'gaca900417', '', 1, 3, 'doc.alvarogarcia@cus21.edu.mx', '071c63ece3e9bb8762c8438269b9e667', 'hombre.png', 1, '0000-00-00 00:00:00', 'ALVARO NOE', 'gaca900417', 1),
(230, 'ARTURO ', 'GARCIA MUNGUIA', 'LICENCIATURA EN DERECHO', 'LICENCIATURA EN DERECHO', '', 1, 111111111, 'Gama840228', 'gama840228', '', 1, 3, 'doc.arturogarcia@cus21.edu.mx', 'f4c8855c0abaf3a6b6da5e4091f03ab4', 'hombre.png', 1, '0000-00-00 00:00:00', 'ARTURO ', 'gama840228', 1),
(231, 'EDGAR ', 'GARDUNO MILLAN', 'LICENCIATURA EN ARTE DRAMATICO', 'LICENCIATURA EN ARTE DRAMATICO', '', 1, 111111111, 'EdMillan24', 'edmillan24', '', 1, 3, 'doc.edgarmillan@cus21.edu.mx', '3108cbe46b21515fb9c6921392815497', 'hombre.png', 1, '0000-00-00 00:00:00', 'EDGAR ', 'edmillan24', 1),
(232, 'JOSE DE JESUS ', 'GOMEZ NAJERA', 'LICENCIADO EN COMUNICACI?N', 'LICENCIADO EN COMUNICACI?N', '', 1, 111111111, 'Gonj950410', 'gonj950410', '', 1, 3, 'doc.josedejesusgomez@cus21.edu.mx', 'a0ee27da467e63539543ac775aa473f8', 'hombre.png', 1, '0000-00-00 00:00:00', 'JOSE DE JESUS ', 'gonj950410', 1),
(233, 'CUITLAHUAC MARTIN', 'GOMEZ SALINAS', 'LICENCIATURA EN COMUNICACI?N', 'LICENCIATURA EN COMUNICACI?N', '', 1, 111111111, 'Gosc740820', 'gosc740820', '', 1, 3, 'cuitlahuac.gomez@cus21.edu.mx', 'f80b92d92222c30711de6690e6a30023', 'hombre.png', 1, '0000-00-00 00:00:00', 'CUITLAHUAC MARTIN', 'gosc740820', 1),
(234, 'ESTEBAN RICARDO', 'GOMEZ VARGAS', 'LICENCIADO EN CIRUJANO DENTISTA', 'LICENCIADO EN CIRUJANO DENTISTA', '', 1, 111111111, 'GOVE740728', 'gove740728', '', 1, 3, 'doc.estebangomez@cus21.edu.mx', 'fed70266473faa74332fcaf48290ea31', 'hombre.png', 1, '0000-00-00 00:00:00', 'ESTEBAN RICARDO', 'gove740728', 1),
(235, 'ULISES ', 'GONZALEZ MEJIA', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', '', 1, 111111111, 'Gomu930616', 'gomu930616', '', 1, 3, 'doc.ulisesgonzalez@cus21.edu.mx', '6b4a9011d24d585da687884ee8ec726e', 'hombre.png', 1, '0000-00-00 00:00:00', 'ULISES ', 'gomu930616', 1),
(236, 'MARIO ERNESTO', 'GRANJA LOVERA', 'LICENCITURA CONTADOR PUBLICO MAESTRIA EN ADMINISTRACION CON ESPECIALIDAD EN FINANZAS ', 'LICENCITURA CONTADOR PUBLICO MAESTRIA EN ADMINISTRACION CON ', 'LICENCITURA CONTADOR PUBLICO MAESTRIA EN ADMINISTRACION CON ESPECIALID', 2, 111111111, 'Galm730418', 'galm730418', '', 1, 3, 'doc.mariogranja@cus21.edu.mx', '0cb113d51d8b02ac2ddb1cd189fc528f', 'hombre.png', 1, '0000-00-00 00:00:00', 'MARIO ERNESTO', 'galm730418', 1),
(237, 'JUAN CARLOS', 'GUTIERREZ CHAPARRO', 'LICENCIATURA EN DISE?O GRAFICO', 'LICENCIATURA EN DISE?O GRAFICO', '', 1, 111111111, 'Gucj710528', 'gucj710528', '', 1, 3, 'doc.juancarlos.gutierrez@cus21.edu.mx', '8dcb76cacc9683036ad758cd0602ba26', 'hombre.png', 1, '0000-00-00 00:00:00', 'JUAN CARLOS', 'gucj710528', 1),
(238, 'CARLOS ALBERTO', 'GUTIERREZ CHAVEZ', 'LICENCIADO EN PSICOLOGIA / MAESTRO EN COMUNICACION Y TECNOLOGIAS EDUCATIVAS', 'LICENCIADO EN PSICOLOGIA / MAESTRO EN COMUNICACION Y TECNOLO', '', 2, 111111111, 'Gucc730207', 'gucc730207', '', 1, 3, 'doc.carlosgutierrez@cus21.edu.mx', '61fb806b4ab11fc0598cc27978cf6988', 'hombre.png', 1, '0000-00-00 00:00:00', 'CARLOS ALBERTO', 'gucc730207', 1),
(239, 'EDUARDO MANUEL', 'GUTIERREZ ORDU?A', 'LICENCIATURA EN ARTE DIGITAL', 'LICENCIATURA EN ARTE DIGITAL', '', 1, 111111111, 'Guoe910512', 'guoe910512', '', 1, 3, 'doc.eduardogutierrez@cus21.edu.mx', 'c78f6b784acf513400555da1cb26d5e9', 'hombre.png', 1, '0000-00-00 00:00:00', 'EDUARDO MANUEL', 'guoe910512', 1),
(240, 'GERARDO ', 'HEREDIA GARCIA', 'DOCTORADO EN CIENCIAS Y TECNOLOG?A FARMACEUTICAS', 'DOCTORADO EN CIENCIAS Y TECNOLOG?A FARMACEUTICAS', '', 3, 111111111, 'Hegg921204', 'hegg921204', '', 1, 3, 'doc.gerardoheredia@cus21.edu.mx', '21dcb69222f1bdb5bfe6c26e1b133c3d', 'hombre.png', 1, '0000-00-00 00:00:00', 'GERARDO ', 'hegg921204', 1),
(241, 'JUAN DANIEL', 'HERNANDEZ RODEA', 'LICENCIATURA EN PSICOLOGIA', 'LICENCIATURA EN PSICOLOGIA', '', 1, 111111111, 'Herj941210', 'herj941210', '', 1, 3, 'doc.juanhernandez@cus21.edu.mx', 'eb72fe6648ee24b67e546d6436da48f0', 'hombre.png', 1, '0000-00-00 00:00:00', 'JUAN DANIEL', 'herj941210', 1),
(242, 'RENE ', 'HERRERA PEREZ', 'LICENCIATURA EN DERECHO / ESPECIALIDAD EN DERECHO PROCESAL / ESPECIALIDAD EN DERECHO DE AMPARO', 'LICENCIATURA EN DERECHO / ESPECIALIDAD EN DERECHO PROCESAL /', 'LICENCIATURA EN DERECHO / ESPECIALIDAD EN DERECHO PROCESAL / ESPECIALI', 1, 111111111, 'Hepr720414', 'hepr720414', '', 1, 3, 'doc.reneherrera@cus21.edu.mx', '10c79f84b9ce42c3d671cd2bb36cf470', 'hombre.png', 1, '0000-00-00 00:00:00', 'RENE ', 'hepr720414', 1),
(243, 'JORGE ENRIQUE', 'HIDALGO SOLORZANO', 'LICENCIATURA EN DERECHO', 'LICENCIATURA EN DERECHO', '', 1, 111111111, 'Hisj591201', 'hisj591201', '', 1, 3, 'doc.jorgehidalgo@cus21.edu.mx', '8f510c30162b59543b8eaf7907d262ab', 'hombre.png', 1, '0000-00-00 00:00:00', 'JORGE ENRIQUE', 'hisj591201', 1),
(244, 'ARMANDO ', 'INIESTRA MORALES', 'MEDICO CIRUJANO, MAESTR?A', 'MEDICO CIRUJANO, MAESTR?A', '', 2, 111111111, 'PD-MED-12', 'PD-MED-12', '', 1, 3, 'PD-MED-12', '4e9a52613061624df53ea0a507ace12b', 'hombre.png', 1, '0000-00-00 00:00:00', 'ARMANDO ', 'PD-MED-12', 1),
(245, 'ADAN ', 'JIMENEZ BENITEZ', 'LICENCIATURA EN CIRUJANO DENTISTA MAESTRO EN META ENDODONCIA', 'LICENCIATURA EN CIRUJANO DENTISTA MAESTRO EN META ENDODONCIA', '', 2, 111111111, 'Aiba971125', 'aiba971125', '', 1, 3, 'doc.adanjimenez@cus21.edu.mx', '30e01c6b1896d7dcd683c6a6268be759', 'hombre.png', 1, '0000-00-00 00:00:00', 'ADAN ', 'aiba971125', 1),
(246, 'JORGE ARTURO', 'JIMENEZ SIERRA', 'MAESTRIA EN ADMINISTRACION FINANCIERA / DOCTORADO EN ADMINISTRACION', 'MAESTRIA EN ADMINISTRACION FINANCIERA / DOCTORADO EN ADMINIS', '', 3, 111111111, 'Jisj581002', 'jisj581002', '', 1, 3, 'doc.jorgejimenez@cus21.edu.mx', '49ee1ac3d3b5736245613eec9ea98d9d', 'hombre.png', 1, '0000-00-00 00:00:00', 'JORGE ARTURO', 'jisj581002', 1),
(247, 'FERNANDO ', 'LEDEZMA RAMIREZ', 'MEDICO CIRUJANO', 'MEDICO CIRUJANO', '', 2, 111111111, 'PD-MED-67', 'PD-MED-67', '', 1, 3, 'PD-MED-67', '4c8339e23403331298ced965b70d32df', 'hombre.png', 1, '0000-00-00 00:00:00', 'FERNANDO ', 'PD-MED-67', 1),
(248, 'ROMAN BLAS', 'LOPEZ FLORES', 'MAESTRIA EN ECONOMIA INDUSTRIA', 'MAESTRIA EN ECONOMIA INDUSTRIA', '', 2, 111111111, 'Lofr551130', 'lofr551130', '', 1, 3, 'doc.romanlopez@cus21.edu.mx', '6f10ad3945d9b54f419a6dbff72e3ef1', 'hombre.png', 1, '0000-00-00 00:00:00', 'ROMAN BLAS', 'lofr551130', 1),
(249, 'IGNACIO SALVADOR', 'LOPEZ MIGUEL', 'LICENCIATURA EN PSICOLOGIA', 'LICENCIATURA EN PSICOLOGIA', '', 1, 111111111, 'Lomi911005', 'lomi911005', '', 1, 3, 'doc.ignaciolopez@cus21.edu.mx', 'bc73cd37068f6250b7d4e9354684fcf1', 'hombre.png', 1, '0000-00-00 00:00:00', 'IGNACIO SALVADOR', 'lomi911005', 1),
(250, 'JESUS ELIAS', 'LUJAMBIO OROPEZA', 'LICENCIATURA EN COMUNICACION, MAESTRIA EN ESTUDIOS AUDIOVISUALES', 'LICENCIATURA EN COMUNICACION, MAESTRIA EN ESTUDIOS AUDIOVISU', '', 2, 111111111, 'Luoj890813', 'luoj890813', '', 1, 3, 'doc.jesuslujambio@cus21.edu.mx', '545089e33dfae1d08148199f360888b9', 'hombre.png', 1, '0000-00-00 00:00:00', 'JESUS ELIAS', 'luoj890813', 1),
(251, 'CARLOS ALBERTO', 'MARTINEZ BARAJAS', 'LICENCIATURA EN INFORMATICA ADMINISTRATIVA', 'LICENCIATURA EN INFORMATICA ADMINISTRATIVA', '', 1, 111111111, 'Mabc880205', 'mabc880205', '', 1, 3, 'doc.carlosmartinez@cus21.edu.mx', '9666e1eb111d0d323e904d8c8cc346ff', 'hombre.png', 1, '0000-00-00 00:00:00', 'CARLOS ALBERTO', 'mabc880205', 1),
(252, 'GIL URIEL', 'MARTINEZ HERNANDEZ', 'LICENCIATURA EN LENGUAS', 'LICENCIATURA EN LENGUAS', '', 1, 111111111, 'Mahg970114', 'mahg970114', '', 1, 3, 'doc.gilmartinez@cus21.edu.mx', 'fd2c77393d6ef806cf9b92bff7dfea1a', 'hombre.png', 1, '0000-00-00 00:00:00', 'GIL URIEL', 'mahg970114', 1),
(253, 'OSCAR ', 'MARTINEZ MALDONADO', 'MAESTR?A EN FORMACI?N PERMANENTE', 'MAESTR?A EN FORMACI?N PERMANENTE', '', 2, 111111111, 'MXMO740202', 'mxmo740202', '', 1, 3, 'doc.oscarmartinez@cus21.edu.mx', '00c1176a3d2f3913d63b4d9663cdd7a5', 'hombre.png', 1, '0000-00-00 00:00:00', 'OSCAR ', 'mxmo740202', 1),
(254, 'ANDRES ', 'MATA CANO', 'LICENCIATURA EN ANIMACION Y ARTE DIGITAL', 'LICENCIATURA EN ANIMACION Y ARTE DIGITAL', '', 1, 111111111, 'Maca000129', 'maca000129', '', 1, 3, 'doc.andresmata@cus21.edu.mx', 'd1ab15e1a048cd9d01c46a4551f6c113', 'hombre.png', 1, '0000-00-00 00:00:00', 'ANDRES ', 'maca000129', 1),
(255, 'JORGE ', 'MENDEZ SERRANO', 'DOCTOR EN CIENCIA DE LA SALUD, ESPECIALISTA EN GERODONTOLOG?A, LICENCIADO EN CIRUJANO DENTISTA', 'DOCTOR EN CIENCIA DE LA SALUD, ESPECIALISTA EN GERODONTOLOG?', '', 3, 111111111, 'Mesj760216', 'mesj760216', '', 1, 3, 'doc.jorgemendez@cus21.edu.mx', 'a89d1c28e6c6c86b7e6c879fd16ca2bd', 'hombre.png', 1, '0000-00-00 00:00:00', 'JORGE ', 'mesj760216', 1),
(256, 'GERARDO ', 'MERCADO GONZALEZ', 'LICENCIADO EN GASTRONOMIA / ESPECIALISTA EN ADMINISTRACION DE EMPRESAS TURISTICAS / MAESTRIA EN AGROINDUSTRIA RURAL,DESARROLLO TERRITORIAL Y TURISMO AGROALIMENTARIO', 'LICENCIADO EN GASTRONOMIA / ESPECIALISTA EN ADMINISTRACION D', '', 1, 111111111, 'Megg861003', 'megg861003', '', 1, 3, 'doc.gerardomercado@cus21.edu.mx', 'b19c48c9f477b2c5972213643930230f', 'hombre.png', 1, '0000-00-00 00:00:00', 'GERARDO ', 'megg861003', 1),
(257, 'ARTURO ', 'MEZA ESPINOZA', 'LICENCIATURA EN COMUNICACI?N', 'LICENCIATURA EN COMUNICACI?N', '', 1, 111111111, 'Meea870703', 'meea870703', '', 1, 3, 'doc.arturomeza@cus21.edu.mx', '15fcd2893cb2a9fb54677b849c59677f', 'hombre.png', 1, '0000-00-00 00:00:00', 'ARTURO ', 'meea870703', 1),
(258, 'JAVIER ', 'MILLAN GOMEZ', 'LIC. EN COMUNICACI?N / MTRO EN PSICOLOG?A SOCIAL', 'LIC. EN COMUNICACI?N / MTRO EN PSICOLOG?A SOCIAL', '', 2, 111111111, 'Migj890629', 'migj890629', '', 1, 3, 'doc.javiermillan@cus21.edu.mx', 'f449378bf398e4f4b6145d02a75fffb6', 'hombre.png', 1, '0000-00-00 00:00:00', 'JAVIER ', 'migj890629', 1),
(259, 'KETHER ', 'MIRANDA JARAMILLO', 'FOTOGRAFO', 'FOTOGRAFO', '', 1, 111111111, 'Mijk781014', 'mijk781014', '', 1, 3, 'doc.kethermiranda@cus21.edu.mx', 'db5a893abd34dfb70c2b25f7e0c9d7d5', 'hombre.png', 1, '0000-00-00 00:00:00', 'KETHER ', 'mijk781014', 1),
(260, 'JOSUE ', 'MU?OZ NU?EZ', 'LICENCIATURA EN LENGUAS', 'LICENCIATURA EN LENGUAS', '', 1, 111111111, 'Munj960104', 'munj960104', '', 1, 3, 'josue.munos@cus21.edu.mx', '20b18e8fc852fe0ba09fa27b613355fb', 'hombre.png', 1, '0000-00-00 00:00:00', 'JOSUE ', 'munj960104', 1),
(261, 'VICTOR ALFONSO', 'NARVAEZ RAMIREZ', 'LICENCIATURA EN GASTRONOMIA    ', 'LICENCIATURA EN GASTRONOMIA    ', '', 1, 111111111, 'Narv810128', 'narv810128', '', 1, 3, 'doc.victornarvaez@cus21.edu.mx', '89fbc0f92b775342944fb70fcbcfd086', 'hombre.png', 1, '0000-00-00 00:00:00', 'VICTOR ALFONSO', 'narv810128', 1),
(262, 'DAVID ALEJANDRO', 'NU?EZ DE MENDOZA', 'MAESTRO EN FARMACOTERAPIA, ESPECIALISTA EN PERIODONCIA, LICENCIADO EN CIRUJANO DENTISTA', 'MAESTRO EN FARMACOTERAPIA, ESPECIALISTA EN PERIODONCIA, LICE', '', 2, 111111111, 'Numd950427', 'numd950427', '', 1, 3, 'doc.davidnunez@cus21.edu.mx', 'e23ff567bde663adc81718cc8c29e847', 'hombre.png', 1, '0000-00-00 00:00:00', 'DAVID ALEJANDRO', 'numd950427', 1),
(263, 'OSCAR ', 'ORTEGA NAVOA', 'LICENCIATURA EN COMUNICACI?N', 'LICENCIATURA EN COMUNICACI?N', '', 1, 111111111, 'Oeno920602', 'oeno920602', '', 1, 3, 'doc.oscarortega@cus21.edu.mx', '44c0ebb3c4928bb18a556761b730f257', 'hombre.png', 1, '0000-00-00 00:00:00', 'OSCAR ', 'oeno920602', 1),
(264, 'LUIS CESAR', 'OSORIO FERNANDEZ', 'LICENCIATURA EN ANIMACION Y ARTE DIGITAL', 'LICENCIATURA EN ANIMACION Y ARTE DIGITAL', '', 1, 111111111, 'Oofl911013', 'oofl911013', '', 1, 3, 'doc.luisosorio@cus21.edu.mx', '9600e606d51670d92ca89bde0033a068', 'hombre.png', 1, '0000-00-00 00:00:00', 'LUIS CESAR', 'oofl911013', 1),
(265, 'VALENTIN ALFREDO', 'PALMA BERNAL', 'INGENIERO INDUSTRIAL EN PRODUCCION', 'INGENIERO INDUSTRIAL EN PRODUCCION', '', 1, 111111111, 'Pabv590214', 'pabv590214', '', 1, 3, 'doc.valentinpalma@cus21.edu.mx', 'fae33e272ee2f7e6be5c872d93b3d7cc', 'hombre.png', 1, '0000-00-00 00:00:00', 'VALENTIN ALFREDO', 'pabv590214', 1),
(266, 'HECTOR ANTONIO', 'PALMA GARATACHIA', 'LICENCIATURA EN CONTADURIA / MAESTRIA EN ADMINISTRACION Y FINANZAS', 'LICENCIATURA EN CONTADURIA / MAESTRIA EN ADMINISTRACION Y FI', '', 2, 111111111, 'Pagh890102', 'pagh890102', '', 1, 3, 'doc.hectorpalma@cus21.edu.mx', '6118b5ee6c038fbf9a14f3b28a0abd4b', 'hombre.png', 1, '0000-00-00 00:00:00', 'HECTOR ANTONIO', 'pagh890102', 1),
(267, 'OMAR ', 'PE?A RODRIGUEZ', 'MAESTRIA EN EDUCACI?N', 'MAESTRIA EN EDUCACI?N', '', 2, 111111111, 'Pero780703', 'pero780703', '', 1, 3, 'doc.omarrodriguez@cus21.edu.mx', '82b7f6d7d1ff01574af476c57ee73623', 'hombre.png', 1, '0000-00-00 00:00:00', 'OMAR ', 'pero780703', 1),
(268, 'RUBEN AARON', 'PEREZ LOPEZ', 'DOCTOR EN EDUCACI?N', 'DOCTOR EN EDUCACI?N', '', 3, 111111111, 'Perl780724', 'perl780724', '', 1, 3, 'doc.rubenperez@cus21.edu.mx', '2f3468d3eb86a6db3732c0cfb08cf2f2', 'hombre.png', 1, '0000-00-00 00:00:00', 'RUBEN AARON', 'perl780724', 1),
(269, 'JULIO CESAR', 'PICHARDO CASTILLO', 'LICENCIATURA EN NUTRICION / MASTER INTERNACIONAL E INTERUNIVERSITARIO EN NUTRICION', 'LICENCIATURA EN NUTRICION / MASTER INTERNACIONAL E INTERUNIV', '', 2, 111111111, 'Picj791018', 'picj791018', '', 1, 3, 'doc.juliopichardo@cus21.edu.mx', '03f00d4a147144b6ecdf909542f52ddf', 'hombre.png', 1, '0000-00-00 00:00:00', 'JULIO CESAR', 'picj791018', 1),
(270, 'IRVING URIEL', 'PICHARDO REYES', 'IDIOMAS', 'IDIOMAS', '', 1, 111111111, 'Piri980423', 'piri980423', '', 1, 3, 'doc.irvingpichardo@cus21.edu.mx', 'e5feea2c7a7c92b7b2faa3d7c6659cfd', 'hombre.png', 1, '0000-00-00 00:00:00', 'IRVING URIEL', 'piri980423', 1),
(271, 'MAURICIO ', 'PLA RIOS', 'ESPECIALISTA EN PROSTODONCIA E IMPLANTOLOGIA, LICENCIADO EN CIRUJANO DENTISTA', 'ESPECIALISTA EN PROSTODONCIA E IMPLANTOLOGIA, LICENCIADO EN ', '', 1, 111111111, '202409', '202409', '', 1, 3, 'doc.mauriciopla@cus21.edu.mx', '17df27b381568857ffab9d9ec60122cd', 'hombre.png', 1, '0000-00-00 00:00:00', 'MAURICIO ', '202409', 1),
(272, 'URBANO MISCHEL', 'RAMIREZ COYOTE', 'LICENCIATURA EN FILOSOFIA    ', 'LICENCIATURA EN FILOSOFIA    ', '', 1, 111111111, 'Racu781123', 'racu781123', '', 1, 3, 'doc.mischelramirez@cus21.edu.mx', '7016b283de2d19b22b66e6afa94efb7f', 'hombre.png', 1, '0000-00-00 00:00:00', 'URBANO MISCHEL', 'racu781123', 1),
(273, 'ISRAEL ', 'RAMIREZ L?PEZ', 'DOCTOR EN ADMINISTRACION, ESPECIALISTA EN CIRUGIA MAXILOFACIAL, LICENCIADO EN CIRUJANO DENTISTA', 'DOCTOR EN ADMINISTRACION, ESPECIALISTA EN CIRUGIA MAXILOFACI', '', 3, 111111111, 'Rali790906', 'rali790906', '', 1, 3, 'doc.israelramirez@cus21.edu.mx', 'b44bd8abb06badb8b3f47ab1d8df924f', 'hombre.png', 1, '0000-00-00 00:00:00', 'ISRAEL ', 'rali790906', 1),
(274, 'SANDRO ', 'REYES MIRANDA', 'MAESTRIA EN EDUCACI?N', 'MAESTRIA EN EDUCACI?N', '', 2, 111111111, 'Rems840504', 'rems840504', '', 1, 3, 'doc.sandroreyes@cus21.edu.mx', '522afed532aefca207e410dadf731868', 'hombre.png', 1, '0000-00-00 00:00:00', 'SANDRO ', 'rems840504', 1),
(275, 'FERNANDEZ ', 'RIQUET ZEQUEIRA', 'MAESTRIA EN FINANZAS', 'MAESTRIA EN FINANZAS', '', 2, 111111111, 'Zefr801006', 'zefr801006', '', 1, 3, 'doc.riquetzequeira@cus21.edu.mx', 'b88c62cec6a6d5f54d76bd1a7b7276cf', 'hombre.png', 1, '0000-00-00 00:00:00', 'FERNANDEZ ', 'zefr801006', 1),
(276, 'HUGO ARTURO', 'RIVAS ORTIZ', 'LICENCIADO EN CIRUJANO DENTISTA', 'LICENCIADO EN CIRUJANO DENTISTA', '', 1, 111111111, 'Rioh931108', 'rioh931108', '', 1, 3, 'doc.hugorivas@cus21.edu.mx', 'e1d80e18423424bcb118cf56aed54c93', 'hombre.png', 1, '0000-00-00 00:00:00', 'HUGO ARTURO', 'rioh931108', 1),
(277, 'LUIS DANIEL', 'RODRIGUEZ RAMALLAL', 'MAESTR?A EN EDUCACI?N ', 'MAESTR?A EN EDUCACI?N ', '', 2, 111111111, 'Rorl881210', 'rorl881210', '', 1, 3, 'doc.danielrodriguez@cus21.edu.mx', '09c5b28061a72a971edc1b9e655c44b4', 'hombre.png', 1, '0000-00-00 00:00:00', 'LUIS DANIEL', 'rorl881210', 1),
(278, 'JOSE OMAR', 'RODRIGUEZ VALLEJO', 'MAESTRIA EN CRIMINOLOGIA Y CRIMINALISTICA', 'MAESTRIA EN CRIMINOLOGIA Y CRIMINALISTICA', '', 2, 111111111, 'Rovo800724', 'rovo800724', '', 1, 3, 'doc.omarrodriguezvallejo@cus21.edu.mx', 'cc25d8fba1b262c36ff07e3712c7c9d1', 'hombre.png', 1, '0000-00-00 00:00:00', 'JOSE OMAR', 'rovo800724', 1),
(279, 'SAMUEL ', 'ROMERO AZOTEA', 'LICENCIADO EN COMUNICACI?N ', 'LICENCIADO EN COMUNICACI?N ', '', 1, 111111111, 'Roas980227', 'roas980227', '', 1, 3, 'doc.samuelromero@cus21.edu.mx', 'aa269f69170d650bbf3d0b9f6f63323b', 'hombre.png', 1, '0000-00-00 00:00:00', 'SAMUEL ', 'roas980227', 1),
(280, 'ERICK ', 'ROMERO CUCA', 'LICENCIATURA EN PSICOLOG?A', 'LICENCIATURA EN PSICOLOG?A', '', 1, 111111111, 'Roce931127', 'roce931127', '', 1, 3, 'doc.erickromero@cus21.edu.mx', 'ed1ec6631d0f3f707164aec3961b0ac1', 'hombre.png', 1, '0000-00-00 00:00:00', 'ERICK ', 'roce931127', 1),
(281, 'JOSE JUAN', 'ROSAS GALLARDO', 'LICENCIATURA EN GASTRONOMIA', 'LICENCIATURA EN GASTRONOMIA', '', 1, 111111111, 'Rogj980619', 'rogj980619', '', 1, 3, 'doc.josejuanrosas@cus21.edu.mx', 'e10b7daa9f55e2bff2ce343d8c750cef', 'hombre.png', 1, '0000-00-00 00:00:00', 'JOSE JUAN', 'rogj980619', 1),
(282, 'BERNARDINO ', 'RUBIO TAMARIZ', 'LICENCIATURA EN COMUNICACION /  MAESTRIA EN PERIODISMO POLITICO', 'LICENCIATURA EN COMUNICACION /  MAESTRIA EN PERIODISMO POLIT', '', 2, 111111111, 'Rutb820309', 'rutb820309', '', 1, 3, 'doc.bernardinorubio@cus21.edu.mx', '47869d0e6c367517b30cb3c8657f43ca', 'hombre.png', 1, '0000-00-00 00:00:00', 'BERNARDINO ', 'rutb820309', 1),
(283, 'ALFREDO ', 'SALAS LOPEZ', 'IDIOMAS', 'IDIOMAS', '', 1, 111111111, 'Sala780112', 'sala780112', '', 1, 3, 'doc.alfredosalas@cus21.edu.mx', 'be1fb9344123a447e8fe5f7c9910b8fd', 'hombre.png', 1, '0000-00-00 00:00:00', 'ALFREDO ', 'sala780112', 1),
(284, 'HUGO IVAN', 'SANCHEZ PI?A', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', '', 1, 111111111, 'Saph970323', 'saph970323', '', 1, 3, 'doc.hugosanchez@cus21.edu.mx', 'd1fdffba06f5174048a59c85f5c17597', 'hombre.png', 1, '0000-00-00 00:00:00', 'HUGO IVAN', 'saph970323', 1),
(285, 'JUAN CARLOS', 'SOTO GONZALEZ', 'DOCTORADO EN ADMINISTRACI?N', 'DOCTORADO EN ADMINISTRACI?N', '', 3, 111111111, 'Sogj951029', 'sogj951029', '', 1, 3, 'doc.juansoto@cus21.edu.mx', 'f59821d25271fccc1ca22ad94fd3bd74', 'hombre.png', 1, '0000-00-00 00:00:00', 'JUAN CARLOS', 'sogj951029', 1),
(286, 'JOSE ANTONIO', 'SUAREZ RIOS', 'LICENCIATURA EN GASTRONOMIA', 'LICENCIATURA EN GASTRONOMIA', '', 1, 111111111, 'Sura831110', 'sura831110', '', 1, 3, 'doc.josesuarez@cus21.edu.mx', '161a6ecc611e7709384a418ae92dc480', 'hombre.png', 1, '0000-00-00 00:00:00', 'JOSE ANTONIO', 'sura831110', 1),
(287, 'EMMANUEL ', 'TEJEDA GUTIERREZ', 'MAESTR?A EN PSICOTERAPIA COGNITIVO CONDUCTUAL EN SALUD MENTAL Y FAMILIA', 'MAESTR?A EN PSICOTERAPIA COGNITIVO CONDUCTUAL EN SALUD MENTA', '', 2, 111111111, 'Tege871212', 'tege871212', '', 1, 3, 'doc.emmanueltejada@cus21.edu.mx', '9def2cd5838083f568d903e6b92c1588', 'hombre.png', 1, '0000-00-00 00:00:00', 'EMMANUEL ', 'tege871212', 1),
(288, 'LUIS ', 'TEJEDA MARTINEZ', 'LICENCIATURA EN DERECHO', 'LICENCIATURA EN DERECHO', '', 1, 111111111, 'Teml810121', 'teml810121', '', 1, 3, 'doc.luistejeda@cus21.edu.mx', '338fc1d024ee30c797048e49d797681a', 'hombre.png', 1, '0000-00-00 00:00:00', 'LUIS ', 'teml810121', 1),
(289, 'NAZARIO ', 'TOLA REYES', 'DOCTOR EN DERECHO', 'DOCTOR EN DERECHO', '', 3, 111111111, 'Torn670513', 'torn670513', '', 1, 3, 'doc.nazariotola@cus21.edu.mx', '3c201445e47cd4864f0954afec5742c4', 'hombre.png', 1, '0000-00-00 00:00:00', 'NAZARIO ', 'torn670513', 1),
(290, 'ERIK ANDRES', 'TOLEDO VILLALPANDO', 'MAESTRIA EN ADMINISTRACION', 'MAESTRIA EN ADMINISTRACION', '', 2, 111111111, 'Tove820317', 'tove820317', '', 1, 3, 'doc.eriktoledo@cus21.edu.mx', '7851939d0ebdc77d4d0f784f07f7602e', 'hombre.png', 1, '0000-00-00 00:00:00', 'ERIK ANDRES', 'tove820317', 1),
(291, 'ISAEL ', 'VALENCIA GARCIA', 'MAESTR?A EN ESTAD?STICA', 'MAESTR?A EN ESTAD?STICA', '', 2, 111111111, 'VagiI85053', 'vagii85053', '', 1, 3, 'doc.isaelvalencia@cus21.edu.mx', '3dd8256506cf02726a4baf3746834e87', 'hombre.png', 1, '0000-00-00 00:00:00', 'ISAEL ', 'vagii85053', 1),
(292, 'FELIPE DE JESUS ', 'VALENZUELA COSSIO', 'MAESTR?A EN CIENCIAS ADMINISTRATIVAS', 'MAESTR?A EN CIENCIAS ADMINISTRATIVAS', '', 2, 111111111, 'Vacf670606', 'vacf670606', '', 1, 3, 'doc.felipevalenzuela@cus21.edu.mx', '5c3eda359e26d5ce8b759a95eb8106be', 'hombre.png', 1, '0000-00-00 00:00:00', 'FELIPE DE JESUS ', 'vacf670606', 1),
(293, 'RAMON ', 'VALENZUELA TERAN', 'LICENCIATURA EN DERECHO', 'LICENCIATURA EN DERECHO', '', 1, 111111111, 'Vatr680229', 'vatr680229', '', 1, 3, 'doc.ramonvalenzuela@cus21.edu.mx', '101a696303fe7db1f6fff64105a2069c', 'hombre.png', 1, '0000-00-00 00:00:00', 'RAMON ', 'vatr680229', 1),
(294, 'CESAR OMAR', 'VARGAS CASTELLANOS', 'ESPECIALISTA EN CRIMINOLOG?A, ESPECIALISTA EN ORTODONCIA, LICENCIADO EN CIRUJANO DENTISTA', 'ESPECIALISTA EN CRIMINOLOG?A, ESPECIALISTA EN ORTODONCIA, LI', '', 1, 111111111, 'Vacc761021', 'vacc761021', '', 1, 3, 'doc.cesarvargas@cus21.edu.mx', '33a4c7a22002d074f88d1ac40e73cf13', 'hombre.png', 1, '0000-00-00 00:00:00', 'CESAR OMAR', 'vacc761021', 1),
(295, 'JORGE JESUS', 'VELA?ZQUEZ GONZA?LEZ', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACI?N', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACI?N', '', 1, 111111111, 'Vegj920103', 'vegj920103', '', 1, 3, 'doc.jorgevelazquezgonzalez@cus21.edu.mx', 'c9c5b12ae7a6154749777f73c73e643f', 'hombre.png', 1, '0000-00-00 00:00:00', 'JORGE JESUS', 'vegj920103', 1),
(296, 'JORGE ', 'VELAZQUEZ NAVARRO', 'LICENCIATURA EN INFORMATICA APLICADA', 'LICENCIATURA EN INFORMATICA APLICADA', '', 1, 111111111, 'Venj860514', 'venj860514', '', 1, 3, 'doc.jorgevelazquez@cus21.edu.mx', '8c44794cc19af88bc98961543c445b9f', 'hombre.png', 1, '0000-00-00 00:00:00', 'JORGE ', 'venj860514', 1),
(297, 'OMAR ', 'VENEGAS GUTIERREZ', 'MAESTRIA EN DERECHO', 'MAESTRIA EN DERECHO', '', 2, 111111111, 'Vego801004', 'vego801004', '', 1, 3, 'doc.omarvenegas@cus21.edu.mx', '0f15bbcf8b080b28127db3cc17c5f11f', 'hombre.png', 1, '0000-00-00 00:00:00', 'OMAR ', 'vego801004', 1),
(298, 'SERGIO ', 'VILLICA?A MARTINEZ', 'LICENCIATURA EN ADMINISTRACI?N', 'LICENCIATURA EN ADMINISTRACI?N', '', 1, 111111111, 'Vims740221', 'vims740221', '', 1, 3, 'doc.sergiovillicana@cus21.edu.mx', '63e9389c9aa814851fb63ed53bedc5ac', 'hombre.png', 1, '0000-00-00 00:00:00', 'SERGIO ', 'vims740221', 1),
(299, 'EARLY ALLAN', 'YA?EZ OLIVAREZ', 'LICENCIATURA EN DERECHO', 'LICENCIATURA EN DERECHO', '', 1, 111111111, 'Yaoe870724', 'yaoe870724', '', 1, 3, 'doc.allanyanez@cus21.edu.mx', 'f74c90deaad4af8d04d370ac586f688c', 'hombre.png', 1, '0000-00-00 00:00:00', 'EARLY ALLAN', 'yaoe870724', 1),
(300, 'LUIS MANUEL', 'ZAMBRANO SALAS', 'DOCTOR EN CIENCIAS PEDAGOGICAS', 'DOCTOR EN CIENCIAS PEDAGOGICAS', '', 3, 111111111, 'Zasl840214', 'zasl840214', '', 1, 3, 'doc.luismanuelzambrano@cus21.edu.mx', 'b3eac99fc3c4ec70b68b43c64418db85', 'hombre.png', 1, '0000-00-00 00:00:00', 'LUIS MANUEL', 'zasl840214', 1),
(301, 'CESAR DAVID', 'ZAPATA GARCIA', 'LICENCIATURA EN ANIMACION Y ARTE DIGITAL', 'LICENCIATURA EN ANIMACION Y ARTE DIGITAL', '', 1, 111111111, 'Zagc990623', 'zagc990623', '', 1, 3, 'doc.cesarzapata@cus21.edu.mx', 'f83688b2e94332954a1ebba82fd597d8', 'hombre.png', 1, '0000-00-00 00:00:00', 'CESAR DAVID', 'zagc990623', 1),
(302, 'TOVAR CONTRERAS', 'ALEJANDRA NICTHE', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACI?N', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACI?N', '', 1, 111111111, 'Toca920104', 'toca920104', '', 1, 3, 'doc.alejandratovar@cus21.edu.mx', '126d10f312f2d6d5ee8826c3fed1982e', 'mujer.png', 1, '0000-00-00 00:00:00', 'TOVAR CONTRERAS', 'toca920104', 1),
(303, 'OBDULIA ', 'ALVAREZ SANATIAGO', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', '', 1, 111111111, 'Aaso910430', 'aaso910430', '', 1, 3, 'doc.obduliaalvarez@cus21.edu.mx', '78e8f77ee7f4b6cc39dc1e8eb50b9191', 'mujer.png', 1, '0000-00-00 00:00:00', 'OBDULIA ', 'aaso910430', 1),
(304, 'ANA LUISA', 'ARZATE SANTOS', 'LICENCIATURA EN FISIOTERAPIA', 'LICENCIATURA EN FISIOTERAPIA', '', 1, 111111111, 'Aasa971227', 'aasa971227', '', 1, 3, 'doc.analuisaarzate@cus21.edu.mx', '0702bd21ff1d5d138a0cff9707f27804', 'mujer.png', 1, '0000-00-00 00:00:00', 'ANA LUISA', 'aasa971227', 1),
(305, 'ELIA LILIANA', 'BACA REYES', 'MAESTRIA EN EDUCACI?N ', 'MAESTRIA EN EDUCACI?N ', '', 2, 111111111, 'Bare750103', 'bare750103', '', 1, 3, 'doc.eliabaca@cus21.edu.mx', '35b49555103392f9152c7da9f028eebb', 'mujer.png', 1, '0000-00-00 00:00:00', 'ELIA LILIANA', 'bare750103', 1),
(306, 'MARIA DE LOS ANGELES', 'BARAJAS ESTRADA', 'MAESTRIA EN PSICOTERAPIA GESTALT', 'MAESTRIA EN PSICOTERAPIA GESTALT', '', 2, 111111111, 'Baea810605', 'baea810605', '', 1, 3, 'doc.angelesbarajas@cus21.edu.mx', '710b64cf4f37efedbb3deb49cd475128', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARIA DE LOS ANGELES', 'baea810605', 1),
(307, 'AMPARO ', 'BARRERA CASTANEDA', 'INGENIERIA QUIMICA', 'INGENIERIA QUIMICA', '', 2, 111111111, 'Baca680723', 'baca680723', '', 1, 3, 'doc.amparobarrera@cus21.edu.mx', 'd85ff669cb50fef4862b72a8d98ca4cd', 'mujer.png', 1, '0000-00-00 00:00:00', 'AMPARO ', 'baca680723', 1),
(308, 'MONICA ', 'BASTIDA HERRERA', 'MAESTRIA EN EDUCACION', 'MAESTRIA EN EDUCACION', '', 2, 111111111, 'Bahm691014', 'bahm691014', '', 1, 3, 'doc.monicabastida@cus21.edu.mx', 'dbeff01b66215182dc634b096db6e923', 'mujer.png', 1, '0000-00-00 00:00:00', 'MONICA ', 'bahm691014', 1),
(309, 'DIANA ', 'BECERRIL DOMINGUEZ', 'MAESTRIA EN ADMINISTRACION DE NEGOCIOS CON ESPECIALIDAD EN RECURSOS HUMANOS', 'MAESTRIA EN ADMINISTRACION DE NEGOCIOS CON ESPECIALIDAD EN R', 'ESPECIALIDAD EN RECURSOS HUMANOS', 2, 111111111, 'Bedd870413', 'bedd870413', '', 1, 3, 'doc.dianabecerril@cus21.edu.mx', 'd254dc12845c7a57fd7f27985112f313', 'mujer.png', 1, '0000-00-00 00:00:00', 'DIANA ', 'bedd870413', 1),
(310, 'KAREN EUNICE', 'BEJAR BLANCAS', 'LICENCIATURA EN PSICOLOGIA/ MAESTRIA EN PSICOTERAPIA GUESTALT', 'LICENCIATURA EN PSICOLOGIA/ MAESTRIA EN PSICOTERAPIA GUESTAL', '', 2, 111111111, 'Bebk801224', 'bebk801224', '', 1, 3, 'doc.karenbejar@cus21.edu.mx', 'a4c32e6113e3d873349cc1b7dc682960', 'mujer.png', 1, '0000-00-00 00:00:00', 'KAREN EUNICE', 'bebk801224', 1),
(311, 'CLAUDIA LUCIA', 'BENHUMEA RODRIGUEZ', 'DOCTORADO EN ESTUDIOS PARA EL DESARROLLO HUMANO', 'DOCTORADO EN ESTUDIOS PARA EL DESARROLLO HUMANO', '', 3, 111111111, 'Berc841104', 'berc841104', '', 1, 3, 'doc.claudiabenhumea@cus21.edu.mx', 'aa65dd3ed1ff560fc87786398d61c5f4', 'mujer.png', 1, '0000-00-00 00:00:00', 'CLAUDIA LUCIA', 'berc841104', 1),
(312, 'DIANA LAURA', 'BERNACHO CRUZ', 'LICENCIADO EN NUTRICI?N', 'LICENCIADO EN NUTRICI?N', '', 1, 111111111, 'Becd950218', 'becd950218', '', 1, 3, 'doc.dianabernacho@cus21.edu.mx', '3ab11dd1cfc9f81d57cc778f5e77dbb0', 'mujer.png', 1, '0000-00-00 00:00:00', 'DIANA LAURA', 'becd950218', 1),
(313, 'MARIA DE JESUS ', 'BRICE?O GONZALEZ', 'LICENCIATURA EN ANTROPOLOGIA SOCIAL', 'LICENCIATURA EN ANTROPOLOGIA SOCIAL', '', 3, 111111111, 'Bigj630621', 'bigj630621', '', 1, 3, 'doc.jesusbriceno@cus21.edu.mx', 'cd3eff53e98439219d08dd4fcd6d45fd', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARIA DE JESUS ', 'bigj630621', 1),
(314, 'NANCY ', 'CABALLERO REYNAGA', 'DOCTORADO EN HUMANIDADES', 'DOCTORADO EN HUMANIDADES', '', 3, 111111111, 'Carn820314', 'carn820314', '', 1, 3, 'doc.nancycaballero@cus21.edu.mx', '5f37a9f86cd2484ef40111311a463a90', 'mujer.png', 1, '0000-00-00 00:00:00', 'NANCY ', 'carn820314', 1),
(315, 'MARLEN ', 'CALDERON ANAYA', 'LICENCIATURA EN GASTRNOMIA', 'LICENCIATURA EN GASTRNOMIA', '', 1, 111111111, '202401', '202401', '', 1, 3, 'marlen.calderon@cus21.edu.mx', '19502caeca55491a4200a34f7367dd33', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARLEN ', '202401', 1),
(316, 'KARLA ARGELIA', 'CALDERON GARCIA', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', '', 1, 111111111, 'Cagka81071', 'cagka81071', '', 1, 3, 'doc.karlacalderon@cus21.edu.mx', 'd535d4404b59f72f3959b1434e1e6198', 'mujer.png', 1, '0000-00-00 00:00:00', 'KARLA ARGELIA', 'cagka81071', 1),
(317, 'MA DE CARMEN YUTIANA ', 'CARBAJAL EVANGELISTA', 'LICENCIATURA EN DERECHO', 'LICENCIATURA EN DERECHO', '', 1, 111111111, 'Caec840717', 'caec840717', '', 1, 3, 'doc.yurianacarbajal@cus21.edu.mx', 'fca8e49e41b50da77700eee4d1c3c07c', 'mujer.png', 1, '0000-00-00 00:00:00', 'MA DE CARMEN YUTIANA ', 'caec840717', 1),
(318, 'REYNA ', 'CARDOSO MALAQUIAS', 'MAESTRIA EN HUMANIDADES: ETICA', 'MAESTRIA EN HUMANIDADES: ETICA', '', 2, 111111111, 'Camr720115', 'camr720115', '', 1, 3, 'doc.reynacardoso@cus21.edu.mx', '1611e41eb91ccbb7594028f823bc87ea', 'mujer.png', 1, '0000-00-00 00:00:00', 'REYNA ', 'camr720115', 1),
(319, 'SARAHY ', 'CARMONA VILCHIS', 'LICENCIATURA EN PSICOLOGIA', 'LICENCIATURA EN PSICOLOGIA', '', 1, 111111111, 'Cavs871210', 'cavs871210', '', 1, 3, 'doc.sarahycarmona@cus21.edu.mx', '84eb25ac6c99b5d24d2f401f5d622327', 'mujer.png', 1, '0000-00-00 00:00:00', 'SARAHY ', 'cavs871210', 1),
(320, 'NELLY PAOLA', 'CASTREJON RAMI?REZ', 'DOCTORADO EN CIENCIAS SOCIALES', 'DOCTORADO EN CIENCIAS SOCIALES', '', 3, 111111111, 'Carn830622', 'carn830622', '', 1, 3, 'doc.nellycastrejon@cus21.edu.mx', 'b52dea9178c8facb157bc8e7ed2d7534', 'mujer.png', 1, '0000-00-00 00:00:00', 'NELLY PAOLA', 'carn830622', 1),
(321, 'SACHYKO PAOLA', 'CERON LEYVA', 'MAESTRIA EN CIENCIAS DE LA EDUCACION', 'MAESTRIA EN CIENCIAS DE LA EDUCACION', '', 2, 111111111, 'Cels760715', 'cels760715', '', 1, 3, 'doc.paolaceron@cus21.edu.mx', 'a5272d9420090b15eaf044e3b59bae2d', 'mujer.png', 1, '0000-00-00 00:00:00', 'SACHYKO PAOLA', 'cels760715', 1),
(322, 'MARISOL ', 'CRUZ HERNANDEZ', 'LICENCIATURA EN TERAPIA FISICA', 'LICENCIATURA EN TERAPIA FISICA', '', 1, 111111111, 'Cuhm961230', 'cuhm961230', '', 1, 3, 'doc.marisolcruz@cus21.edu.mx', '95736af3a5edf966d4fd74f01a95acfa', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARISOL ', 'cuhm961230', 1),
(323, 'MARIA LUISA', 'CUEVAS FABELA', 'LICENCIATURA EN DERECHO', 'LICENCIATURA EN DERECHO', '', 1, 111111111, 'Cufl820121', 'cufl820121', '', 1, 3, 'doc.marialuisacuevas@cus21.edu.mx', 'cd1e8b33527e57d73a0542f3c5489f60', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARIA LUISA', 'cufl820121', 1),
(324, 'JIMENA ITZELL', 'DI?AZ BOLA?OS', 'MAESTRIA EN PSICOLOGIA', 'MAESTRIA EN PSICOLOGIA', '', 2, 111111111, '202402', '202402', '', 1, 3, 'jimena.diaz@cus21.edu.mx', '3dff7c63458e101386247eff227f28f3', 'mujer.png', 1, '0000-00-00 00:00:00', 'JIMENA ITZELL', '202402', 1),
(325, 'VERONICA ', 'DIAZ CANTINCA', 'MAESTRIA EN L. J. O', 'MAESTRIA EN L. J. O', '', 2, 111111111, 'Dicv810213', 'dicv810213', '', 1, 3, 'doc.veronicadiaz@cus21.edu.mx', 'c462b78146fc7383eab96f039308b1b3', 'mujer.png', 1, '0000-00-00 00:00:00', 'VERONICA ', 'dicv810213', 1),
(326, 'MIRIAM ', 'DIAZ RODRIGUEZ', 'LICENCIATURA EN COMUNICACION', 'LICENCIATURA EN COMUNICACION', '', 1, 111111111, 'Dirm961223', 'dirm961223', '', 1, 3, 'doc.miriamdiaz@cus21.edu.mx', 'ed0860e93960376fd28dbedd7cc4e0bf', 'mujer.png', 1, '0000-00-00 00:00:00', 'MIRIAM ', 'dirm961223', 1),
(327, 'AZUCENA ', 'DIAZ SANCHEZ', 'DOCTORADO EN PSICOLOG?A', 'DOCTORADO EN PSICOLOG?A', '', 3, 111111111, 'Disa860509', 'disa860509', '', 1, 3, 'doc.azucenadiaz@cus21.edu.mx', 'be9a661b3ee8ec29c72a489e4848c219', 'mujer.png', 1, '0000-00-00 00:00:00', 'AZUCENA ', 'disa860509', 1),
(328, 'MARIA DE LOURDES ', 'DIAZ VILLEGAS', 'LICENCIATURA EN CIRUJANO DENTISTA', 'LICENCIATURA EN CIRUJANO DENTISTA', '', 1, 111111111, '202403', '202403', '', 1, 3, 'doc.lourdesvillegas@cus21.edu.mx', '4185b6ff06a30f297fc0cddd8c709462', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARIA DE LOURDES ', '202403', 1),
(329, 'GISELLE ', 'ELIZALDE TELLEZ', 'LICENCIATURA EN PSICOLOG?A', 'LICENCIATURA EN PSICOLOG?A', '', 1, 111111111, 'Eitg860930', 'eitg860930', '', 1, 3, 'giselle.elizalde@cus21.edu.mx', 'd4d8be765ee1d8b572ab5c481c2d81cf', 'mujer.png', 1, '0000-00-00 00:00:00', 'GISELLE ', 'eitg860930', 1),
(330, 'GICELA ', 'ELORZA SANCHEZ', 'MAESTRIA EN FINANZAS', 'MAESTRIA EN FINANZAS', '', 2, 111111111, 'Eosg841104', 'eosg841104', '', 1, 3, 'doc.gicelaelorza@cus21.edu.mx', 'f63fbdc718a55a7c03ac099b1ce24947', 'mujer.png', 1, '0000-00-00 00:00:00', 'GICELA ', 'eosg841104', 1),
(331, 'ARIATNA ', 'ENCANDE CONZUELO', 'TECNICA SUPERIOR UNIVERSITARIA EN PROTESIS BUCODENTAL', 'TECNICA SUPERIOR UNIVERSITARIA EN PROTESIS BUCODENTAL', '', 1, 111111111, 'EACA930810', 'eaca930810', '', 1, 3, 'doc.ariatnaencande@cus21.edu.mx', 'ddee6ecd46f0487cec16b2fc8a9015e3', 'mujer.png', 1, '0000-00-00 00:00:00', 'ARIATNA ', 'eaca930810', 1),
(332, 'KARLA ANAHI', 'ESPINOZA CARRASCO', 'LICENCIATURA EN TERAPIA OCUPACIONAL', 'LICENCIATURA EN TERAPIA OCUPACIONAL', '', 1, 111111111, 'Eick940610', 'eick940610', '', 1, 3, 'doc.karlaespinoza@cus21.edu.mx', 'c789097943725bbc0c9adb5daaa26b13', 'mujer.png', 1, '0000-00-00 00:00:00', 'KARLA ANAHI', 'eick940610', 1),
(333, 'KAREN PAMELA', 'GARC͍A SANDOVAL', 'LICENCIATURA EN CIRUJANO DENTISTA', 'LICENCIATURA EN CIRUJANO DENTISTA', '', 1, 111111111, 'Gask840725', 'gask840725', '', 1, 3, 'doc.karengarcia@cus21.edu.mx', 'ee97ef67fee8e6033ca0eee59644c963', 'mujer.png', 1, '0000-00-00 00:00:00', 'KAREN PAMELA', 'gask840725', 1),
(334, 'ALMA ', 'GARCIA CARRILLO', 'LICENCIATURA EN TERAPIA FISICA Y REHBILITACI?N', 'LICENCIATURA EN TERAPIA FISICA Y REHBILITACI?N', '', 1, 111111111, 'Gaca870925', 'gaca870925', '', 1, 3, 'doc.almagarcia@cus21.edu.mx', '7ff10e1d39f3995049414428d6aa75e6', 'mujer.png', 1, '0000-00-00 00:00:00', 'ALMA ', 'gaca870925', 1),
(335, 'AMALIA ', 'GARC?A GARC?A', 'LICENCIATURA EN CIRUJANO DENTISTA', 'LICENCIATURA EN CIRUJANO DENTISTA', '', 3, 111111111, 'Gaga810710', 'gaga810710', '', 1, 3, 'doc.amaliagarcia@cus21.edu.mx', '258532bdc68f66d29067c7eda0eece92', 'mujer.png', 1, '0000-00-00 00:00:00', 'AMALIA ', 'gaga810710', 1),
(336, 'KAREN PAMELA', 'GARCIA SANDOVAL', 'LICENCIADA EN CIRUJANO DENTISTA', 'LICENCIADA EN CIRUJANO DENTISTA', '', 1, 111111111, 'GASK840725', 'gask840725', '', 1, 3, 'doc.karengarcia@cus21.edu.mx', 'ee97ef67fee8e6033ca0eee59644c963', 'mujer.png', 1, '0000-00-00 00:00:00', 'KAREN PAMELA', 'gask840725', 1),
(337, 'ROSARIO ', 'GARCIA ZARZA', 'CONTADOR PUBLICO', 'CONTADOR PUBLICO', '', 2, 111111111, 'Gazr670906', 'gazr670906', '', 1, 3, 'doc.rosariogarcia@cus21.edu.mx', '2b958211b57e0a07ee025c523260cd34', 'mujer.png', 1, '0000-00-00 00:00:00', 'ROSARIO ', 'gazr670906', 1),
(338, 'BERENICE ', 'GARDUNO BERNAL', 'LICENCIADA EN ADMINISTRACION DE EMPRESAS', 'LICENCIADA EN ADMINISTRACION DE EMPRESAS', '', 2, 111111111, 'Gabb640301', 'gabb640301', '', 1, 3, 'doc.berenicegarduno@cus21.edu.mx', '53dee2289c30ec900ddb7faa6b365e1f', 'mujer.png', 1, '0000-00-00 00:00:00', 'BERENICE ', 'gabb640301', 1),
(339, 'ROCIO ', 'GOMEZ MENDEZ', 'LICENCIADA EN ADMINISTRACION', 'LICENCIADA EN ADMINISTRACION', '', 1, 111111111, 'Gomr750918', 'gomr750918', '', 1, 3, 'doc.rociogomez@cus21.edu.mx', 'afe7c36493ef1f55cc2b702e6d5641fa', 'mujer.png', 1, '0000-00-00 00:00:00', 'ROCIO ', 'gomr750918', 1),
(340, 'PAMELA GUADALUPE', 'GOMEZ MENDOZA', 'MAESTRA EN ECONOM?A APLICADA', 'MAESTRA EN ECONOM?A APLICADA', '', 2, 111111111, 'Gomp850416', 'gomp850416', '', 1, 3, 'doc.pamelagomez@cus21.edu.mx', '2b1ec89de68e98f55bcf0238f65db959', 'mujer.png', 1, '0000-00-00 00:00:00', 'PAMELA GUADALUPE', 'gomp850416', 1),
(341, 'KARLA LIZBETH', 'GOMORA MAYA', 'MEDICO CIRUJANO CON ESPECIALIDAD EN MEDICINA LEGAL', 'MEDICO CIRUJANO CON ESPECIALIDAD EN MEDICINA LEGAL', 'MEDICO CIRUJANO CON ESPECIALIDAD EN MEDICINA LEGAL', 1, 111111111, 'Gomk800728', 'gomk800728', '', 1, 3, 'doc.karlagomora@cus21.edu.mx', 'b5d57dcf845634b92c75c51275fdce63', 'mujer.png', 1, '0000-00-00 00:00:00', 'KARLA LIZBETH', 'gomk800728', 1),
(342, 'LETICIA ', 'GONZALEZ AGUIRRE', 'CONTADOR PUBLICO', 'CONTADOR PUBLICO', '', 1, 111111111, 'Goal660224', 'goal660224', '', 1, 3, 'doc.leticiagonzalez@cus21.edu.mx', 'b5e5fe1f1457982c4d59bd9e5ba4155f', 'mujer.png', 1, '0000-00-00 00:00:00', 'LETICIA ', 'goal660224', 1),
(343, 'SANDRA ', 'GONZALEZ MENDIETA', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', '', 1, 111111111, 'Goms871015', 'goms871015', '', 1, 3, 'sandra.gonzalez@cus21.edu.mx', 'c22c9022abca8159a753f9875c7da23f', 'mujer.png', 1, '0000-00-00 00:00:00', 'SANDRA ', 'goms871015', 1),
(344, 'ROSA MARIA', 'GONZALEZ ROMERO', 'LICNCIATURA EN COMUNICACI?N AUDIOVISUAL', 'LICNCIATURA EN COMUNICACI?N AUDIOVISUAL', '', 1, 111111111, 'Gorr010830', 'gorr010830', '', 1, 3, 'doc.rosagonzalez@cus21.edu.mx', 'f6f20b6ffe5537f4a72efac5fec3f254', 'mujer.png', 1, '0000-00-00 00:00:00', 'ROSA MARIA', 'gorr010830', 1),
(345, 'WENDY GABRIELA', 'GUERRERO ZEA', 'MAESTRA EN FORMACION PERMANENTE', 'MAESTRA EN FORMACION PERMANENTE', '', 2, 111111111, 'GUZW750424', 'guzw750424', '', 1, 3, 'doc.wendyguerrero@cus21.edu.mx', '4c94d993e2680261d5f889be4d0bcb05', 'mujer.png', 1, '0000-00-00 00:00:00', 'WENDY GABRIELA', 'guzw750424', 1),
(346, 'KARINA ', 'GUTIERREZ ALBARRAN', 'LICENCIATURA EN PSICOLOG?A', 'LICENCIATURA EN PSICOLOG?A', '', 1, 111111111, 'Guak880217', 'guak880217', '', 1, 3, 'karina.gutierrez@cus21.edu.mx', '76396e670ad56786b0e7afa254181a5e', 'mujer.png', 1, '0000-00-00 00:00:00', 'KARINA ', 'guak880217', 1),
(347, 'MARIA DEL CARMEN ', 'HERNA?NDEZ COLIN', 'MAESTRIA EN INVESTIGACI?N CRIMINAL Y CIENCIAS FORENSES', 'MAESTRIA EN INVESTIGACI?N CRIMINAL Y CIENCIAS FORENSES', '', 2, 111111111, 'Hecc930925', 'hecc930925', '', 1, 3, 'doc.mariadelcarmenhernandez@cus21.edu.mx', 'a89c32dbcd8b2d620058219b601dc5a0', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARIA DEL CARMEN ', 'hecc930925', 1),
(348, 'JACQUELINE ', 'HERNA?NDEZ LOPEZ', 'PASANTE EN LICENCIATURA EN LENGUAS', 'PASANTE EN LICENCIATURA EN LENGUAS', '', 1, 111111111, 'Helj951125', 'helj951125', '', 1, 3, 'doc.jacquelinehernandez@cus21.edu.mx', '6de5c94d1771aeed74e69523b94e9a5a', 'mujer.png', 1, '0000-00-00 00:00:00', 'JACQUELINE ', 'helj951125', 1),
(349, 'PATRICIA ELIZABETH', 'HERNANDEZ ROJAS', 'MAESTRIA EN CIENCIAS DE LA EDUCACI?N', 'MAESTRIA EN CIENCIAS DE LA EDUCACI?N', '', 2, 111111111, 'HERP811225', 'herp811225', '', 1, 3, 'doc.patriciahernandez@cus21.edu.mx', 'e6750ceadf36cae2ba2553f9e0b948af', 'mujer.png', 1, '0000-00-00 00:00:00', 'PATRICIA ELIZABETH', 'herp811225', 1),
(350, 'ARIANA XIDANI', 'HERNANDEZ GARCIA', 'LICENCIATURA EN ANIMACI?N Y ARTE DIGITAL', 'LICENCIATURA EN ANIMACI?N Y ARTE DIGITAL', '', 1, 111111111, 'Hega000626', 'hega000626', '', 1, 3, 'doc.arianahernandez@cus21.edu.mx', '6f78e44d68f73ae502779987103a7dac', 'mujer.png', 1, '0000-00-00 00:00:00', 'ARIANA XIDANI', 'hega000626', 1),
(351, 'SANDRA ', 'HERNANDEZ GUTIERREZ', 'LICENCIATURA EN ADMINISTRACION DE EMPRESAS / MAESTRIA EN EDUCACION', 'LICENCIATURA EN ADMINISTRACION DE EMPRESAS / MAESTRIA EN EDU', '', 2, 111111111, 'Hegs700102', 'hegs700102', '', 1, 3, 'doc.sandrahernandez@cus21.edu.mx', '42d5095bf6178db7a22be7a3b74ecfba', 'mujer.png', 1, '0000-00-00 00:00:00', 'SANDRA ', 'hegs700102', 1),
(352, 'JACQUELINE ', 'HERNANDEZ LOPEZ', 'PASANTE EN LICENCIATURA EN LENGUAS', 'PASANTE EN LICENCIATURA EN LENGUAS', '', 1, 111111111, 'Helj951125', 'helj951125', '', 1, 3, 'doc.jacquelinehernandez@cus21.edu.mx', '6de5c94d1771aeed74e69523b94e9a5a', 'mujer.png', 1, '0000-00-00 00:00:00', 'JACQUELINE ', 'helj951125', 1),
(353, 'ANEL ', 'HERNANDEZ MONDRAGON', 'DOCTORADO EN EDUCACI?N', 'DOCTORADO EN EDUCACI?N', '', 3, 111111111, 'Hema860529', 'hema860529', '', 1, 3, 'doc.anelhernandez@cus21.edu.mx', '8e4019c790492eebd331701ae43c964a', 'mujer.png', 1, '0000-00-00 00:00:00', 'ANEL ', 'hema860529', 1);
INSERT INTO `usuarios` (`idusuario`, `nombre`, `apellidos`, `licenciatura`, `ultimoGrado`, `especialidad`, `idPag`, `Telefono`, `RFC`, `login`, `clave`, `iddepartamento`, `idtipousuario`, `email`, `password`, `imagen`, `estado`, `fechacreado`, `usuariocreado`, `codigo_persona`, `idmensaje`) VALUES
(354, 'DEYANIRA GUADALUPE', 'HERNANDEZ ORTIZ', 'LICENCIATURA EN LENGUAS', 'LICENCIATURA EN LENGUAS', '', 1, 111111111, 'Heod970819', 'heod970819', '', 1, 3, 'doc.deyanirahernandez@cus21.edu.mx', '14dc43dc124beb708e0a2bddc6724134', 'mujer.png', 1, '0000-00-00 00:00:00', 'DEYANIRA GUADALUPE', 'heod970819', 1),
(355, 'ARACELI ', 'HERNANDEZ RODRIGUEZ', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', '', 1, 111111111, 'Hera880726', 'hera880726', '', 1, 3, 'doc.aracelihernandez@cus21.edu.mx', '079564d89f82eaaf09d136c55e2cd73d', 'mujer.png', 1, '0000-00-00 00:00:00', 'ARACELI ', 'hera880726', 1),
(356, 'RAQUEL GUADALUPE', 'HERNANDEZ SANCHEZ', 'MAESTRIA EN ADMINISTRACION', 'MAESTRIA EN ADMINISTRACION', '', 2, 111111111, 'Hesr630811', 'hesr630811', '', 1, 3, 'doc.raquelhernandez@cus21.edu.mx', '4884afa2a390e1bdb7667a3eca3a8368', 'mujer.png', 1, '0000-00-00 00:00:00', 'RAQUEL GUADALUPE', 'hesr630811', 1),
(357, 'MERCEDES ', 'HUERTA OROZCO', 'LICENCIATURA EN ENFERMERIA', 'LICENCIATURA EN ENFERMERIA', '', 1, 111111111, 'Oohm950923', 'oohm950923', '', 1, 3, 'doc.mercedeshuerta@cus21.edu.mx', 'bac8a430b742a37d936416b47c28cccd', 'mujer.png', 1, '0000-00-00 00:00:00', 'MERCEDES ', 'oohm950923', 1),
(358, 'ERICKA MARGARITA', 'JIMENEZ ARRIAGA', 'DOCTORADO EN EDUCACI?N', 'DOCTORADO EN EDUCACI?N', '', 3, 111111111, 'Jiae841219', 'jiae841219', '', 1, 3, 'doc.erickajimenez@cus21.edu.mx', 'c18afd62a917d4eaa14ecddf24630c24', 'mujer.png', 1, '0000-00-00 00:00:00', 'ERICKA MARGARITA', 'jiae841219', 1),
(359, 'MARIA FERNANDA', 'JIMENEZ MONROY', 'MAESTR?A EN ADMINISTRACI?N DE RECURSOS HUMANOS', 'MAESTR?A EN ADMINISTRACI?N DE RECURSOS HUMANOS', '', 2, 111111111, 'Jimf950120', 'jimf950120', '', 1, 3, 'doc.fernandajimenez@cus21.edu.mx', 'cdc90f2fdaf699ab40c1f97736d1a8ce', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARIA FERNANDA', 'jimf950120', 1),
(360, 'ELIANNE KRISTEN', 'JIMENEZ VALDES', 'LICENCIATURA EN TERAPIA OCUPACIONAL', 'LICENCIATURA EN TERAPIA OCUPACIONAL', '', 1, 111111111, 'Jive800512', 'jive800512', '', 1, 3, 'doc.eliannejimenez@cus21.edu.mx', '5627a921a0ff3a83b45e7419182e99fc', 'mujer.png', 1, '0000-00-00 00:00:00', 'ELIANNE KRISTEN', 'jive800512', 1),
(361, 'MARISOL ', 'JUAREZ GONZALEZ', 'LICENCIATURA EN ADMINISTRACION / MAESTRIA EN ADMINISTRACION PUBLICA', 'LICENCIATURA EN ADMINISTRACION / MAESTRIA EN ADMINISTRACION ', '', 2, 111111111, 'Jugm761007', 'jugm761007', '', 1, 3, 'doc.marisoljuarez@cus21.edu.mx', '4142c8025e41e22f79deec10c12ec020', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARISOL ', 'jugm761007', 1),
(362, 'ARACELI ', 'LAREDO CHAVEZ', 'LICENCIATURA EN DERECHO', 'LICENCIATURA EN DERECHO', '', 1, 111111111, 'Laca711105', 'laca711105', '', 1, 3, 'doc.aracelilaredo@cus21.edu.mx', '90e9c8529d481773c0ccdbf63d399f95', 'mujer.png', 1, '0000-00-00 00:00:00', 'ARACELI ', 'laca711105', 1),
(363, 'MONSERRAT ', 'LECHUGA CERVANTES', 'LICENCIATURA EN PSICOLOGIA / MAESTRIA EN EDUCACION', 'LICENCIATURA EN PSICOLOGIA / MAESTRIA EN EDUCACION', '', 2, 111111111, 'Lecm911214', 'lecm911214', '', 1, 3, 'doc.monserratlechuga@cus21.edu.mx', '456052e2283ff16369d260135c86bc54', 'mujer.png', 1, '0000-00-00 00:00:00', 'MONSERRAT ', 'lecm911214', 1),
(364, 'MONICA VENUS', 'LOPEZ AGUILAR', 'DOCTORADO EN INVESTIGACI?N Y DOCENCIA', 'DOCTORADO EN INVESTIGACI?N Y DOCENCIA', '', 3, 111111111, 'Loam800917', 'loam800917', '', 1, 3, 'doc.monicalopez@cus21.edu.mx', 'cf808a270ff7acc7fe60903a74b42a52', 'mujer.png', 1, '0000-00-00 00:00:00', 'MONICA VENUS', 'loam800917', 1),
(365, 'CYNTHIA JOCELYN', 'LOPEZ GARCIA', 'LICENCIATURA EN CIRUJANO DENTISTA', 'LICENCIATURA EN CIRUJANO DENTISTA', '', 1, 111111111, 'Logc810405', 'logc810405', '', 1, 3, 'doc.cynthialopez@cus21.edu.mx', '2b3a3e7b0a764b817cb2177a12cf829a', 'mujer.png', 1, '0000-00-00 00:00:00', 'CYNTHIA JOCELYN', 'logc810405', 1),
(366, 'ROSA ISELA', 'LOPEZ MONTANO', 'LICENCIATURA EN DERECHO', 'LICENCIATURA EN DERECHO', '', 1, 111111111, 'Lomr720426', 'lomr720426', '', 1, 3, 'doc.rosalopez@cus21.edu.mx', 'db7529d6612e9bfc51838387f6806f2f', 'mujer.png', 1, '0000-00-00 00:00:00', 'ROSA ISELA', 'lomr720426', 1),
(367, 'MISHELLE ', 'LOPEZ RAMIREZ', 'LICENCIATURA EN PSICOLOGIA', 'LICENCIATURA EN PSICOLOGIA', '', 1, 111111111, 'Lorm960828', 'lorm960828', '', 1, 3, 'doc.mishellelopez@cus21.edu.mx', '111dbbb65aa3310a5f0570a7bb02950a', 'mujer.png', 1, '0000-00-00 00:00:00', 'MISHELLE ', 'lorm960828', 1),
(368, 'LAURA ', 'MANCILLA HERNANDEZ', 'LICENCIATURA EN INFORMATICA ADMINISTRATIVA', 'LICENCIATURA EN INFORMATICA ADMINISTRATIVA', '', 1, 111111111, 'Mahl770627', 'mahl770627', '', 1, 3, 'doc.lauramancilla@cus21.edu.mx', 'de72e124acb478f4e53d34514304dfb7', 'mujer.png', 1, '0000-00-00 00:00:00', 'LAURA ', 'mahl770627', 1),
(369, 'MAYRA LIZETH', 'MARTINEZ BARBOSA', 'LICENCIADA EN DERECHO', 'LICENCIADA EN DERECHO', '', 1, 111111111, 'Mabm781206', 'mabm781206', '', 1, 3, 'doc.mayramartinez@cus21.edu.mx', '1c10c163595713da88c4f95ca96b6336', 'mujer.png', 1, '0000-00-00 00:00:00', 'MAYRA LIZETH', 'mabm781206', 1),
(370, 'KATY ', 'MARTINEZ COLIN', 'LICENCIATURA EN TERAPIA FISICA', 'LICENCIATURA EN TERAPIA FISICA', '', 1, 111111111, 'Mack900113', 'mack900113', '', 1, 3, 'doc.katymartinez@cus21.edu.mx', '4da15ce829cefc623589706d5b7254b9', 'mujer.png', 1, '0000-00-00 00:00:00', 'KATY ', 'mack900113', 1),
(371, 'ILSE YESABEL', 'MARTINEZ MU?OZ', 'MAESTRIA EN CIENCIAS DE LA SALUD', 'MAESTRIA EN CIENCIAS DE LA SALUD', '', 2, 111111111, 'Mami911021', 'mami911021', '', 1, 3, 'doc.ilsemartinez@cus21.edu.mx', 'f65facd4bbeb956072cff40f486d6e21', 'mujer.png', 1, '0000-00-00 00:00:00', 'ILSE YESABEL', 'mami911021', 1),
(372, 'THANIA ESTEPHANIE', 'MARTINEZ ZARAGOZA', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', '', 1, 111111111, 'Mazt930422', 'mazt930422', '', 1, 3, 'doc.thaniamartinez@cus21.edu.mx', '68d42dff3998f34f5d2327aece2a3e78', 'mujer.png', 1, '0000-00-00 00:00:00', 'THANIA ESTEPHANIE', 'mazt930422', 1),
(373, 'CARLA LORENA', 'MEDINA PACHECO', 'M?DICO CIRUJANO/ MAESTRIA EN REHABILITACI?N NEUROL?GICA', 'M?DICO CIRUJANO/ MAESTRIA EN REHABILITACI?N NEUROL?GICA', '', 2, 111111111, 'Mepc870115', 'mepc870115', '', 1, 3, 'doc.carlamedina@cus21.edu.mx', 'b869401e9b9986ba0951bfda517818bc', 'mujer.png', 1, '0000-00-00 00:00:00', 'CARLA LORENA', 'mepc870115', 1),
(374, 'ALINE ', 'MENDIETA RAMIREZ', 'LICENCIATURA EN CRIMINOLOG?A', 'LICENCIATURA EN CRIMINOLOG?A', '', 1, 111111111, 'Mera910622', 'mera910622', '', 1, 3, 'doc.alinemendieta@cus21.edu.mx', 'd7fb4772ff003ec7a4ac0a435c5291d2', 'mujer.png', 1, '0000-00-00 00:00:00', 'ALINE ', 'mera910622', 1),
(375, 'GABRIELA ', 'MENDIETA RAMIREZ', 'MAESTRIA EN ADMINISTRACI?N GESTI?N ORGANIZACIONAL', 'MAESTRIA EN ADMINISTRACI?N GESTI?N ORGANIZACIONAL', '', 2, 111111111, 'Merg880811', 'merg880811', '', 1, 3, 'doc.gabrielamendieta@cus21.edu.mx', '9899e3607df08d6a3883702a4f2e1a81', 'mujer.png', 1, '0000-00-00 00:00:00', 'GABRIELA ', 'merg880811', 1),
(376, 'CARLA VICTORIA', 'MENDOZA CHAVEZ', 'LICENCIATURA EN LENGUAS', 'LICENCIATURA EN LENGUAS', '', 1, 111111111, 'Mecc930829', 'mecc930829', '', 1, 3, 'doc.carlavictoriamendoza@cus21.edu.mx', 'b2c5066da479d3d40e73719085b84754', 'mujer.png', 1, '0000-00-00 00:00:00', 'CARLA VICTORIA', 'mecc930829', 1),
(377, 'MARIA TERESA', 'MORALES ARCHUNDIA', 'LICENCIATURA EN ADMINISTRACION / MAESTRIA EN CIENCIAS DE LA EDUCACION', 'LICENCIATURA EN ADMINISTRACION / MAESTRIA EN CIENCIAS DE LA ', '', 2, 111111111, 'Moat800609', 'moat800609', '', 1, 3, 'doc.mariamorales@cus21.edu.mx', '0b97a7e7696aa66e7f522b11470cc6f7', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARIA TERESA', 'moat800609', 1),
(378, 'ROSA MARIA', 'MORALES PALMAS', 'CONTADOR PUBLICO', 'CONTADOR PUBLICO', '', 1, 111111111, 'Mopr840727', 'mopr840727', '', 1, 3, 'doc.rosamorales@cus21.edu.mx', '76bfa2e9382813a8bc2c3d12be41612e', 'mujer.png', 1, '0000-00-00 00:00:00', 'ROSA MARIA', 'mopr840727', 1),
(379, 'ALISON KAREN', 'NAVARRETE CRUZ', 'DOCTORADO EN EDUCACI?N', 'DOCTORADO EN EDUCACI?N', '', 3, 111111111, 'Naca920219', 'naca920219', '', 1, 3, 'doc.alisonnavarrete@cus21.edu.mx', '7696723825e762993b67176994815d2f', 'mujer.png', 1, '0000-00-00 00:00:00', 'ALISON KAREN', 'naca920219', 1),
(380, 'MARTHA IRAIZ', 'NAVIDAD COURCELLE', 'LICENCIATURA EN ECONOMIA / MAESTRA EN ESTUDIOS URBANOS Y REGIONALES', 'LICENCIATURA EN ECONOMIA / MAESTRA EN ESTUDIOS URBANOS Y REG', '', 2, 111111111, 'Nacm731107', 'nacm731107', '', 1, 3, 'doc.marthanavidad@cus21.edu.mx', 'd3e5b2b40a5c33a1352a6bbf64b1ab8f', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARTHA IRAIZ', 'nacm731107', 1),
(381, 'ARACELI ', 'OCAMPO CONTRERAS', 'MAESTRIA EN EDUCACI?N', 'MAESTRIA EN EDUCACI?N', '', 2, 111111111, 'Oaca730501', 'oaca730501', '', 1, 3, 'doc.araceliocampo@cus21.edu.mx', 'a8e054cb63b0c1a04701c041bd812604', 'mujer.png', 1, '0000-00-00 00:00:00', 'ARACELI ', 'oaca730501', 1),
(382, 'ITZEL MARCELA', 'OROZCO GARDU?O', 'LICENCIATURA EN CIRUJANO DENTISTA', 'LICENCIATURA EN CIRUJANO DENTISTA', '', 1, 111111111, 'Oogi950325', 'oogi950325', '', 1, 3, 'doc.itzelorozco@cus21.edu.mx', '0a91a18bb9433900badee70f3db66ea2', 'mujer.png', 1, '0000-00-00 00:00:00', 'ITZEL MARCELA', 'oogi950325', 1),
(383, 'JACKELINE ', 'ORTI?Z MEJI?A', 'QUIMICA FARMACOBIOLOGA', 'QUIMICA FARMACOBIOLOGA', '', 1, 111111111, 'Oimj940210', 'oimj940210', '', 1, 3, 'doc.jackelineortiz@cus21.edu.mx', 'acb6fe0eda1d92a05d9a536369a0dca2', 'mujer.png', 1, '0000-00-00 00:00:00', 'JACKELINE ', 'oimj940210', 1),
(384, 'ROSA MAR?A?A', 'PE?ALOZA ROBLES', 'ESPECIALISTA EN SALUD PUBLICA, MEDICO CIRUJANO ', 'ESPECIALISTA EN SALUD PUBLICA, MEDICO CIRUJANO ', '', 1, 111111111, 'Perr711219', 'perr711219', '', 1, 3, 'doc.rosapenaloza@cus21.edu.mx', '4e63f5e78747320029dd76ee46215cbe', 'mujer.png', 1, '0000-00-00 00:00:00', 'ROSA MAR?A?A', 'perr711219', 1),
(385, 'RUBY DANIELA', 'P?REZ MADERA', 'LICENCIADA EN CIRUJANO DENTISTA', 'LICENCIADA EN CIRUJANO DENTISTA', '', 1, 111111111, 'Pemr810702', 'pemr810702', '', 1, 3, 'doc.rubyperez@cus21.edu.mx', '0582a779de8ea15f24a49a3b1603b816', 'mujer.png', 1, '0000-00-00 00:00:00', 'RUBY DANIELA', 'pemr810702', 1),
(386, 'FERNANDA MAGALY', 'PONCE DE LEON TOVAR', 'LICENCIATURA EN COMUNICACI?N', 'LICENCIATURA EN COMUNICACI?N', '', 1, 111111111, 'Potf940723', 'potf940723', '', 1, 3, 'doc.fernandaponcedeleon@cus21.edu.mx', 'cab5413bf3e0ceac0ed9003f46b68b77', 'mujer.png', 1, '0000-00-00 00:00:00', 'FERNANDA MAGALY', 'potf940723', 1),
(387, 'NOHEMI ', 'RAMIREZ MORENO', 'IDIOMAS', 'IDIOMAS', '', 1, 111111111, 'Ramr960621', 'ramr960621', '', 1, 3, 'doc.nohemiramirez@cus21.edu.mx', 'b56588eeac5a68df698ccac750630046', 'mujer.png', 1, '0000-00-00 00:00:00', 'NOHEMI ', 'ramr960621', 1),
(388, 'GABRIELA ', 'RAMIREZ VALDES', 'LICENCIATURA EN PSICOLOGIA / MAESTRIA EN PSICOTERAPIA GESTALT', 'LICENCIATURA EN PSICOLOGIA / MAESTRIA EN PSICOTERAPIA GESTAL', '', 2, 111111111, 'Ravg811026', 'ravg811026', '', 1, 3, 'doc.gabrielaramirez@cus21.edu.mx', 'dffffc50b5a7515aaea9df18b326c545', 'mujer.png', 1, '0000-00-00 00:00:00', 'GABRIELA ', 'ravg811026', 1),
(389, 'ALEJANDRA ', 'RAMIREZ VILLALVA', 'DRA. EN CIENCIAS QUIMICAS', 'DRA. EN CIENCIAS QUIMICAS', '', 3, 111111111, 'Rava891121', 'rava891121', '', 1, 3, 'doc.alejandraramirezvillalva@cus21.edu.mx', 'fa68a391889a12f2513244b979f8bc02', 'mujer.png', 1, '0000-00-00 00:00:00', 'ALEJANDRA ', 'rava891121', 1),
(390, 'MONICA ', 'REND?N G?MEZ', 'MAESTRA EN EDUCACI?N Y ADMINISTRACION ESCOLAR. LICENCIADO EN CIRUJANO DENTISTA', 'MAESTRA EN EDUCACI?N Y ADMINISTRACION ESCOLAR. LICENCIADO EN', '', 2, 111111111, 'Regg750604', 'regg750604', '', 1, 3, 'monica.rendon@cus21.edu.mx', 'e99729749f2fbdb850de3b9f0c83342a', 'mujer.png', 1, '0000-00-00 00:00:00', 'MONICA ', 'regg750604', 1),
(391, 'DIANA YOLANDA', 'REYES BARRETERO', 'MAESTRIA EN NUTRICION, SALUD Y DIETETICA', 'MAESTRIA EN NUTRICION, SALUD Y DIETETICA', '', 2, 111111111, 'Rebd810419', 'rebd810419', '', 1, 3, 'doc.dianareyes@cus21.edu.mx', '1cb36366b00fae8102be31a1b8ba85e4', 'mujer.png', 1, '0000-00-00 00:00:00', 'DIANA YOLANDA', 'rebd810419', 1),
(392, 'BRENDA KAREN', 'REYES PEREZ', 'MAESTR?A EN PSICOTERAPIA GUESTALT', 'MAESTR?A EN PSICOTERAPIA GUESTALT', '', 2, 111111111, 'Repb900614', 'repb900614', '', 1, 3, 'doc.brendareyes@cus21.edu.mx', 'c7058b749d1f6c5bf47f10c5016746ca', 'mujer.png', 1, '0000-00-00 00:00:00', 'BRENDA KAREN', 'repb900614', 1),
(393, 'AURORA ', 'REYNOSO CARRASCO', 'LICENCIATURA EN COMUNICACI?N', 'LICENCIATURA EN COMUNICACI?N', '', 1, 111111111, 'Reca980505', 'reca980505', '', 1, 3, 'doc.aurorareynoso@cus21.edu.mx', 'e370466f96fd82cc3395be21820b3274', 'mujer.png', 1, '0000-00-00 00:00:00', 'AURORA ', 'reca980505', 1),
(394, 'RITA ', 'RIVERA CASTILLO', 'MAESTR?A EN EDUCACI?N ', 'MAESTR?A EN EDUCACI?N ', '', 2, 111111111, 'Ricr941007', 'ricr941007', '', 1, 3, 'doc.ritarivera@cus21.edu.mx', 'b2fab314efa4b86b588fe4f0a0682a29', 'mujer.png', 1, '0000-00-00 00:00:00', 'RITA ', 'ricr941007', 1),
(395, 'MARIA FERNANDA', 'RODRIGUEZ PALENCIA', 'LICENCIATURA EN FISIOTERAPIA', 'LICENCIATURA EN FISIOTERAPIA', '', 1, 111111111, 'Ropf970117', 'ropf970117', '', 1, 3, 'doc.mariafernandarodriguez@cus21.edu.mx', 'ca58b6beb08ad03b2e6a5b0b83c076cf', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARIA FERNANDA', 'ropf970117', 1),
(396, 'ARIADNA ', 'RODRIGUEZ ROMERO', 'MAESTRA EN DOCENCIA, LICENCIADA EN CIRUJANO DENTISTA', 'MAESTRA EN DOCENCIA, LICENCIADA EN CIRUJANO DENTISTA', '', 2, 111111111, 'RORA820905', 'rora820905', '', 1, 3, 'doc.ariadnarodriguez@cus21.edu.mx', 'f87d7f153e5a68d99d4a5db67e9559dd', 'mujer.png', 1, '0000-00-00 00:00:00', 'ARIADNA ', 'rora820905', 1),
(397, 'SERGIO GABRIEL', 'ROJAS ESTRADA', 'MAESTRO EN FILOSOFIA POLTICA / LICENCIATURA EN CONTADURIA', 'MAESTRO EN FILOSOFIA POLTICA / LICENCIATURA EN CONTADURIA', '', 2, 111111111, 'Roes790324', 'roes790324', '', 1, 3, 'doc.sergiorojas@cus21.edu.mx', '3dd67c614e68393bb9c0a8c497412383', 'mujer.png', 1, '0000-00-00 00:00:00', 'SERGIO GABRIEL', 'roes790324', 1),
(398, 'GABRIELA ', 'ROJAS PADILLA', 'LICENCIADA EN PSICOLOGIA', 'LICENCIADA EN PSICOLOGIA', '', 1, 111111111, 'Ropg950127', 'ropg950127', '', 1, 3, 'doc.gabrielarojas@cus21.edu.mx', '9762f8a8c326c196e023629f38bd7e2d', 'mujer.png', 1, '0000-00-00 00:00:00', 'GABRIELA ', 'ropg950127', 1),
(399, 'JOSELINE MARCELA', 'ROSAS YEVERINO', 'LICENCIATURA EN PSICOLOG?A', 'LICENCIATURA EN PSICOLOG?A', '', 1, 111111111, 'Royj990515', 'royj990515', '', 1, 3, 'doc.joselinerosas@cus21.edu.mx', 'c2ab2d69ea500ec3f02cb241b49b33ed', 'mujer.png', 1, '0000-00-00 00:00:00', 'JOSELINE MARCELA', 'royj990515', 1),
(400, 'MARIA MERCEDES', 'RUIZ FLORES', 'LICENCIATURA EN GERONTOLOG?A', 'LICENCIATURA EN GERONTOLOG?A', '', 1, 111111111, 'Rufm980630', 'rufm980630', '', 1, 3, 'doc.mariamercedesruiz@cus21.edu.mx', 'c1453cac579ed28c3a6d4cf6a34fee7c', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARIA MERCEDES', 'rufm980630', 1),
(401, 'ANGELICA JOCELYN', 'SAENZ JAIMES', 'MAESTRA EN EDUCACI?N M?DICA. MEDICA CIRUJANA', 'MAESTRA EN EDUCACI?N M?DICA. MEDICA CIRUJANA', '', 2, 111111111, 'PD-ADM-07', 'PD-ADM-07', '', 1, 3, 'PD-ADM-07', 'c4405325cb9ebfbebe2402aa21803d66', 'mujer.png', 1, '0000-00-00 00:00:00', 'ANGELICA JOCELYN', 'PD-ADM-07', 1),
(402, 'YARELI ', 'SALAZAR ALVAREZ', 'MAESTRA EN DOCENCIA', 'MAESTRA EN DOCENCIA', '', 2, 111111111, 'Saay850607', 'saay850607', '', 1, 3, 'doc.yarelisalazar@cus21.edu.mx', '8ea0d7cd4c113ea59de2b42241c2ca7e', 'mujer.png', 1, '0000-00-00 00:00:00', 'YARELI ', 'saay850607', 1),
(403, 'GALILEA ', 'SANCHEZ MUNOZ', 'MAESTRIA EN EDUCACION Y DOCENCIA / MAESTRIA PSICOTERAPIA FAMILIAR SISTEMICA', 'MAESTRIA EN EDUCACION Y DOCENCIA / MAESTRIA PSICOTERAPIA FAM', '', 2, 111111111, 'Samg940812', 'samg940812', '', 1, 3, 'galilea.sanchez@cus21.edu.mx', '227ed3a7ef558107dc5bdad9141d9b78', 'mujer.png', 1, '0000-00-00 00:00:00', 'GALILEA ', 'samg940812', 1),
(404, 'ALEJANDRA MARTHA', 'SANCHEZ SOTELO', 'ESPECIALIDAD EN SALUD PUBLICA', 'ESPECIALIDAD EN SALUD PUBLICA', 'ESPECIALIDAD EN SALUD PUBLICA', 1, 111111111, 'Sasa800420', 'sasa800420', '', 1, 3, 'doc.alejandrasanchez@cus21.edu.mx', '40484dc956d5de764d81478cbb5282b5', 'mujer.png', 1, '0000-00-00 00:00:00', 'ALEJANDRA MARTHA', 'sasa800420', 1),
(405, 'VERONICA ', 'SANCHEZ TENORIO', 'LICENCIATURA EN PSICOLOGIA ', 'LICENCIATURA EN PSICOLOGIA ', '', 1, 111111111, 'Satv750710', 'satv750710', '', 1, 3, 'doc.veronicasanchez@cus21.edu.mx', '67989086f656c50254423fb729e68d79', 'mujer.png', 1, '0000-00-00 00:00:00', 'VERONICA ', 'satv750710', 1),
(406, 'MARLENE ', 'SILVA MORENO', 'MAESTRIA EN ADMINISTRACION FINANCIERA', 'MAESTRIA EN ADMINISTRACION FINANCIERA', '', 2, 111111111, 'Simm690309', 'simm690309', '', 1, 3, 'doc.marlenesilva@cus21.edu.mx', 'dc4a4e95ed73c997fb2ef30981c7394d', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARLENE ', 'simm690309', 1),
(407, 'KRISTAL PRISCILA', 'SOTO MONDRAGON', 'LICENCIATURA EN GASTRONOMIA    ', 'LICENCIATURA EN GASTRONOMIA    ', '', 1, 111111111, 'Somk840614', 'somk840614', '', 1, 3, 'doc.kristalsoto@cus21.edu.mx', '4221dd538f8527ab479bb650319bf10c', 'mujer.png', 1, '0000-00-00 00:00:00', 'KRISTAL PRISCILA', 'somk840614', 1),
(408, 'ALEJANDRA ', 'TAPIA HUACUZ', 'LICENCIATURA EN CIRUJANO DENTISTA', 'LICENCIATURA EN CIRUJANO DENTISTA', '', 1, 111111111, 'Taha611115', 'taha611115', '', 1, 3, 'doc.alejandratapia@cus21.edu.mx', 'c8deae9f8ecec2b450b087247ff11097', 'mujer.png', 1, '0000-00-00 00:00:00', 'ALEJANDRA ', 'taha611115', 1),
(409, 'ADRIANA ISABEL', 'TREVI?O LANDEROS', 'LICENCIATURA EN PSICOLOGIA Y DERECHO / MAESTRIA EN DERECHO PENAL Y CRIMINALISTICA / MAESTRIA  EN CRIMINOLOGIA', 'LICENCIATURA EN PSICOLOGIA Y DERECHO / MAESTRIA EN DERECHO P', '', 2, 111111111, 'Tela850728', 'tela850728', '', 1, 3, 'doc.isabeltrevino@cus21.edu.mx', '6d68d8369d718a4a1ea90721f20a96ff', 'mujer.png', 1, '0000-00-00 00:00:00', 'ADRIANA ISABEL', 'tela850728', 1),
(410, 'LAURA PATRICIA', 'VALDES NAVA', 'LICENCIATURA EN RELACIONES ECONOMICAS INTERNACIONALES', 'LICENCIATURA EN RELACIONES ECONOMICAS INTERNACIONALES', '', 1, 111111111, 'Vanl860629', 'vanl860629', '', 1, 3, 'doc.lauravaldes@cus21.edu.mx', 'ecc7710d09cca9a8841124ab2c793dd4', 'mujer.png', 1, '0000-00-00 00:00:00', 'LAURA PATRICIA', 'vanl860629', 1),
(411, 'MARTHA ', 'VALDEZ BERNAL', 'MAESTRIA EN PSIOCTERAPIA GESTALT. LICENCIADA EN NUTRICION', 'MAESTRIA EN PSIOCTERAPIA GESTALT. LICENCIADA EN NUTRICION', '', 2, 111111111, 'Vabm870729', 'vabm870729', '', 1, 3, 'doc.marthavaldez@cus21.edu.mx', 'd09454121c18aaff5a0b9f1aa71a11a5', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARTHA ', 'vabm870729', 1),
(412, 'MARIA FERNANDA', 'VAZQUEZ MARIN', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', 'LICENCIATURA EN TERAPIA FISICA Y REHABILITACION', '', 1, 111111111, 'Vamf931120', 'vamf931120', '', 1, 3, 'doc.mariavazquez@cus21.edu.mx', 'c6178a23992e215843ade81401a08542', 'mujer.png', 1, '0000-00-00 00:00:00', 'MARIA FERNANDA', 'vamf931120', 1),
(413, 'ALEJANDRA LIZBETH', 'VELASCO GARC?A', 'LICENCIATURA EN CIRUJANO DENTISTA /MAESTRIA ESTOMATOLOG?A NORMATIVA Y FORENSE ', 'LICENCIATURA EN CIRUJANO DENTISTA /MAESTRIA ESTOMATOLOG?A NO', '', 2, 111111111, 'Vega660626', 'vega660626', '', 1, 3, 'doc.alejandravelasco@cus21.edu.mx', '47b82f8da117ae9889c978d8df984414', 'mujer.png', 1, '0000-00-00 00:00:00', 'ALEJANDRA LIZBETH', 'vega660626', 1),
(414, 'ANABEL ', 'ZUNIGA SANTIAGO', 'LICENCIATURA EN DERECHO / MAESTRIA EN  CIENCIAS PENALES / DOCTORADO EN DERECHO', 'LICENCIATURA EN DERECHO / MAESTRIA EN  CIENCIAS PENALES / DO', '', 2, 111111111, 'Zusa660808', 'zusa660808', '', 1, 3, 'doc.anabelzuniga@cus21.edu.mx', '454fa98aea100211eb903304cbf461e7', 'mujer.png', 1, '0000-00-00 00:00:00', 'ANABEL ', 'zusa660808', 1),
(415, 'ANA GABRIELA', 'ORNELAS ALVAREZ', 'MEDICO ESPECIALISTA', 'MEDICO ESPECIALISTA', '', 1, 111111111, 'Oeaa900503', 'oeaa900503', '', 1, 3, 'doc.gabrielaornelas@cus21.edu.mx', 'c53c461baa4c6e6c0b1fd4443d24103a', 'mujer.png', 1, '0000-00-00 00:00:00', 'ANA GABRIELA', 'oeaa900503', 1);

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
-- Indices de la tabla `cat1`
--
ALTER TABLE `cat1`
  ADD PRIMARY KEY (`inC`),
  ADD KEY `fk_cat` (`idCat`),
  ADD KEY `fk_doc` (`iddocente`);

--
-- Indices de la tabla `cat2`
--
ALTER TABLE `cat2`
  ADD PRIMARY KEY (`idcat2`),
  ADD KEY `fk_categoria` (`idcat`),
  ADD KEY `fk_doce` (`iddoc`);

--
-- Indices de la tabla `cat3`
--
ALTER TABLE `cat3`
  ADD PRIMARY KEY (`idc`),
  ADD KEY `fk_doc3` (`iddoc`),
  ADD KEY `fk_cat3` (`idcat`);

--
-- Indices de la tabla `cat4`
--
ALTER TABLE `cat4`
  ADD PRIMARY KEY (`idc`),
  ADD KEY `fk_cat4` (`idCat`),
  ADD KEY `fk_doc4` (`iddoc`);

--
-- Indices de la tabla `cat5`
--
ALTER TABLE `cat5`
  ADD PRIMARY KEY (`idc`),
  ADD KEY `fk_cat5` (`idcat`),
  ADD KEY `fk_doc5` (`iddoc`);

--
-- Indices de la tabla `cat6`
--
ALTER TABLE `cat6`
  ADD PRIMARY KEY (`idc`),
  ADD KEY `fk_cat6` (`idcat`),
  ADD KEY `fk_doc6` (`iddoc`);

--
-- Indices de la tabla `cat7`
--
ALTER TABLE `cat7`
  ADD PRIMARY KEY (`idc`),
  ADD KEY `fk_cat7` (`idcat`),
  ADD KEY `fk_doc7` (`iddoc`);

--
-- Indices de la tabla `cat8`
--
ALTER TABLE `cat8`
  ADD PRIMARY KEY (`idc`),
  ADD KEY `fk_cat8` (`idcat`),
  ADD KEY `fk_doc8` (`iddoc`);

--
-- Indices de la tabla `cat9`
--
ALTER TABLE `cat9`
  ADD PRIMARY KEY (`idc`),
  ADD KEY `fk_cat9` (`idcat`),
  ADD KEY `fk_doc9` (`iddoc`);

--
-- Indices de la tabla `cat10`
--
ALTER TABLE `cat10`
  ADD PRIMARY KEY (`idc`),
  ADD KEY `catC10` (`idcat`),
  ADD KEY `docC10` (`iddoc`);

--
-- Indices de la tabla `cat11`
--
ALTER TABLE `cat11`
  ADD PRIMARY KEY (`idc`),
  ADD KEY `catC11` (`idcat`),
  ADD KEY `docC11` (`iddoc`);

--
-- Indices de la tabla `cat12`
--
ALTER TABLE `cat12`
  ADD PRIMARY KEY (`idc`),
  ADD KEY `fk_cat10` (`idCurso`),
  ADD KEY `fk_doc_12` (`iddoc`);

--
-- Indices de la tabla `cat13`
--
ALTER TABLE `cat13`
  ADD PRIMARY KEY (`idc`),
  ADD KEY `fk_cat13` (`idCat`),
  ADD KEY `fk_doc13` (`iddoc`);

--
-- Indices de la tabla `cat14`
--
ALTER TABLE `cat14`
  ADD PRIMARY KEY (`idc`),
  ADD KEY `fk_cat14` (`idCat`),
  ADD KEY `fk_doc14` (`iddoc`);

--
-- Indices de la tabla `cat15`
--
ALTER TABLE `cat15`
  ADD PRIMARY KEY (`idc`),
  ADD KEY `fk_cat15` (`idcat`),
  ADD KEY `fk_doc15` (`idoc`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`idcategoria`);

--
-- Indices de la tabla `cursos`
--
ALTER TABLE `cursos`
  ADD PRIMARY KEY (`idcurso`),
  ADD KEY `cursos_ibfk_1` (`tipocurso`),
  ADD KEY `idusuario` (`idusuario`);

--
-- Indices de la tabla `datosextra`
--
ALTER TABLE `datosextra`
  ADD PRIMARY KEY (`idDato`),
  ADD KEY `fk_plan` (`idplan`),
  ADD KEY `fk_doc_extra` (`iddoc`);

--
-- Indices de la tabla `departamento`
--
ALTER TABLE `departamento`
  ADD PRIMARY KEY (`iddepartamento`);

--
-- Indices de la tabla `disponibilidad`
--
ALTER TABLE `disponibilidad`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `licenciatura`
--
ALTER TABLE `licenciatura`
  ADD PRIMARY KEY (`idlicen`);

--
-- Indices de la tabla `materias`
--
ALTER TABLE `materias`
  ADD PRIMARY KEY (`idMateria`),
  ADD KEY `idusuario` (`idusuario`) USING BTREE,
  ADD KEY `periodo` (`periodo`),
  ADD KEY `idlicen` (`idlicen`),
  ADD KEY `plan_idfk` (`Materia`),
  ADD KEY `fk_planid2` (`idplan`);

--
-- Indices de la tabla `mensajes`
--
ALTER TABLE `mensajes`
  ADD PRIMARY KEY (`idmensaje`),
  ADD KEY `idusuario` (`idusuario`);

--
-- Indices de la tabla `periodo`
--
ALTER TABLE `periodo`
  ADD PRIMARY KEY (`idperiodo`),
  ADD KEY `fk_sede` (`escuela`);

--
-- Indices de la tabla `planact`
--
ALTER TABLE `planact`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `planes`
--
ALTER TABLE `planes`
  ADD PRIMARY KEY (`No`);

--
-- Indices de la tabla `sede`
--
ALTER TABLE `sede`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `tipocurso`
--
ALTER TABLE `tipocurso`
  ADD PRIMARY KEY (`idtipo`);

--
-- Indices de la tabla `tipousuario`
--
ALTER TABLE `tipousuario`
  ADD PRIMARY KEY (`idtipousuario`);

--
-- Indices de la tabla `tpago`
--
ALTER TABLE `tpago`
  ADD PRIMARY KEY (`idPago`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`idusuario`),
  ADD KEY `fk_departamento` (`iddepartamento`),
  ADD KEY `fk_tiposusario` (`idtipousuario`),
  ADD KEY `login` (`login`) USING BTREE,
  ADD KEY `codigo_persona` (`codigo_persona`) USING BTREE,
  ADD KEY `FK_PAGOS` (`idPag`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `asistencia`
--
ALTER TABLE `asistencia`
  MODIFY `idasistencia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1841;

--
-- AUTO_INCREMENT de la tabla `cat1`
--
ALTER TABLE `cat1`
  MODIFY `inC` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `cat2`
--
ALTER TABLE `cat2`
  MODIFY `idcat2` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `cat3`
--
ALTER TABLE `cat3`
  MODIFY `idc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `cat4`
--
ALTER TABLE `cat4`
  MODIFY `idc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `cat5`
--
ALTER TABLE `cat5`
  MODIFY `idc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `cat6`
--
ALTER TABLE `cat6`
  MODIFY `idc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de la tabla `cat7`
--
ALTER TABLE `cat7`
  MODIFY `idc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `cat8`
--
ALTER TABLE `cat8`
  MODIFY `idc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `cat9`
--
ALTER TABLE `cat9`
  MODIFY `idc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `cat10`
--
ALTER TABLE `cat10`
  MODIFY `idc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `cat11`
--
ALTER TABLE `cat11`
  MODIFY `idc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `cat12`
--
ALTER TABLE `cat12`
  MODIFY `idc` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `cat13`
--
ALTER TABLE `cat13`
  MODIFY `idc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `cat14`
--
ALTER TABLE `cat14`
  MODIFY `idc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `cat15`
--
ALTER TABLE `cat15`
  MODIFY `idc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `idcategoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `cursos`
--
ALTER TABLE `cursos`
  MODIFY `idcurso` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `datosextra`
--
ALTER TABLE `datosextra`
  MODIFY `idDato` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `departamento`
--
ALTER TABLE `departamento`
  MODIFY `iddepartamento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT de la tabla `disponibilidad`
--
ALTER TABLE `disponibilidad`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `licenciatura`
--
ALTER TABLE `licenciatura`
  MODIFY `idlicen` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `materias`
--
ALTER TABLE `materias`
  MODIFY `idMateria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `mensajes`
--
ALTER TABLE `mensajes`
  MODIFY `idmensaje` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `periodo`
--
ALTER TABLE `periodo`
  MODIFY `idperiodo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `planact`
--
ALTER TABLE `planact`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `planes`
--
ALTER TABLE `planes`
  MODIFY `No` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=162;

--
-- AUTO_INCREMENT de la tabla `sede`
--
ALTER TABLE `sede`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `tipocurso`
--
ALTER TABLE `tipocurso`
  MODIFY `idtipo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `tipousuario`
--
ALTER TABLE `tipousuario`
  MODIFY `idtipousuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `tpago`
--
ALTER TABLE `tpago`
  MODIFY `idPago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `idusuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=416;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cat1`
--
ALTER TABLE `cat1`
  ADD CONSTRAINT `fk_cat` FOREIGN KEY (`idCat`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_doc` FOREIGN KEY (`iddocente`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cat2`
--
ALTER TABLE `cat2`
  ADD CONSTRAINT `fk_categoria` FOREIGN KEY (`idcat`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_doce` FOREIGN KEY (`iddoc`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cat3`
--
ALTER TABLE `cat3`
  ADD CONSTRAINT `fk_cat3` FOREIGN KEY (`idcat`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_doc3` FOREIGN KEY (`iddoc`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cat4`
--
ALTER TABLE `cat4`
  ADD CONSTRAINT `fk_cat4` FOREIGN KEY (`idCat`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_doc4` FOREIGN KEY (`iddoc`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cat5`
--
ALTER TABLE `cat5`
  ADD CONSTRAINT `fk_cat5` FOREIGN KEY (`idcat`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_doc5` FOREIGN KEY (`iddoc`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cat6`
--
ALTER TABLE `cat6`
  ADD CONSTRAINT `fk_cat6` FOREIGN KEY (`idcat`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_doc6` FOREIGN KEY (`iddoc`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cat7`
--
ALTER TABLE `cat7`
  ADD CONSTRAINT `fk_cat7` FOREIGN KEY (`idcat`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_doc7` FOREIGN KEY (`iddoc`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cat8`
--
ALTER TABLE `cat8`
  ADD CONSTRAINT `fk_cat8` FOREIGN KEY (`idcat`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_doc8` FOREIGN KEY (`iddoc`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cat9`
--
ALTER TABLE `cat9`
  ADD CONSTRAINT `fk_cat9` FOREIGN KEY (`idcat`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_doc9` FOREIGN KEY (`iddoc`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cat10`
--
ALTER TABLE `cat10`
  ADD CONSTRAINT `catC10` FOREIGN KEY (`idcat`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE,
  ADD CONSTRAINT `docC10` FOREIGN KEY (`iddoc`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cat11`
--
ALTER TABLE `cat11`
  ADD CONSTRAINT `catC11` FOREIGN KEY (`idcat`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `docC11` FOREIGN KEY (`iddoc`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cat12`
--
ALTER TABLE `cat12`
  ADD CONSTRAINT `fk_cat10` FOREIGN KEY (`idCurso`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_doc_12` FOREIGN KEY (`iddoc`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cat13`
--
ALTER TABLE `cat13`
  ADD CONSTRAINT `fk_cat13` FOREIGN KEY (`idCat`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_doc13` FOREIGN KEY (`iddoc`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cat14`
--
ALTER TABLE `cat14`
  ADD CONSTRAINT `fk_cat14` FOREIGN KEY (`idCat`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_doc14` FOREIGN KEY (`iddoc`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cat15`
--
ALTER TABLE `cat15`
  ADD CONSTRAINT `fk_cat15` FOREIGN KEY (`idcat`) REFERENCES `categorias` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_doc15` FOREIGN KEY (`idoc`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cursos`
--
ALTER TABLE `cursos`
  ADD CONSTRAINT `cursos_ibfk_1` FOREIGN KEY (`tipocurso`) REFERENCES `tipocurso` (`idtipo`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `cursos_ibfk_2` FOREIGN KEY (`idusuario`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `datosextra`
--
ALTER TABLE `datosextra`
  ADD CONSTRAINT `fk_plan` FOREIGN KEY (`idplan`) REFERENCES `planes` (`No`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `materias`
--
ALTER TABLE `materias`
  ADD CONSTRAINT `fk_planid2` FOREIGN KEY (`idplan`) REFERENCES `planes` (`No`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `materias_ibfk_1` FOREIGN KEY (`idusuario`) REFERENCES `usuarios` (`idusuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `materias_ibfk_2` FOREIGN KEY (`periodo`) REFERENCES `periodo` (`idperiodo`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `plan_idfk` FOREIGN KEY (`Materia`) REFERENCES `planes` (`No`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `mensajes`
--
ALTER TABLE `mensajes`
  ADD CONSTRAINT `mensajes_ibfk_1` FOREIGN KEY (`idusuario`) REFERENCES `usuarios` (`idusuario`);

--
-- Filtros para la tabla `periodo`
--
ALTER TABLE `periodo`
  ADD CONSTRAINT `fk_sede` FOREIGN KEY (`escuela`) REFERENCES `sede` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `FK_PAGOS` FOREIGN KEY (`idPag`) REFERENCES `tpago` (`idPago`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`iddepartamento`) REFERENCES `departamento` (`iddepartamento`),
  ADD CONSTRAINT `usuarios_ibfk_2` FOREIGN KEY (`idtipousuario`) REFERENCES `tipousuario` (`idtipousuario`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
