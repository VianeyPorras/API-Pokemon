-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 27-11-2025 a las 16:20:55
-- Versión del servidor: 8.3.0
-- Versión de PHP: 8.2.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `pokemon`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pokemones`
--

DROP TABLE IF EXISTS `pokemones`;
CREATE TABLE IF NOT EXISTS `pokemones` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `peso` int NOT NULL,
  `altura` int NOT NULL,
  `categoria` varchar(50) NOT NULL,
  `habilidad` varchar(40) NOT NULL,
  `img` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `pokemones`
--

INSERT INTO `pokemones` (`id`, `nombre`, `peso`, `altura`, `categoria`, `habilidad`, `img`) VALUES
(1, 'bulbasaur', 69, 7, 'grass', 'overgrow', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/1.png'),
(2, 'ivysaur', 130, 10, 'grass', 'overgrow', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/2.png'),
(3, 'venusaur', 1000, 20, 'grass', 'overgrow', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/3.png'),
(4, 'charmander', 85, 6, 'fire', 'blaze', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/4.png'),
(5, 'charmeleon', 190, 11, 'fire', 'blaze', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/5.png'),
(6, 'charizard', 905, 17, 'fire', 'blaze', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/6.png'),
(7, 'squirtle', 90, 5, 'water', 'torrent', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/7.png'),
(8, 'wartortle', 225, 10, 'water', 'torrent', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/8.png'),
(9, 'blastoise', 855, 16, 'water', 'torrent', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/9.png'),
(10, 'caterpie', 29, 3, 'bug', 'shield-dust', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/10.png'),
(11, 'metapod', 99, 7, 'bug', 'shed-skin', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/11.png'),
(12, 'butterfree', 320, 11, 'bug', 'compound-eyes', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/12.png'),
(13, 'weedle', 32, 3, 'bug', 'shield-dust', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/13.png'),
(14, 'kakuna', 100, 6, 'bug', 'shed-skin', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/14.png'),
(15, 'beedrill', 295, 10, 'bug', 'swarm', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/15.png'),
(16, 'pidgey', 18, 3, 'normal', 'keen-eye', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/16.png'),
(17, 'pidgeotto', 300, 11, 'normal', 'keen-eye', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/17.png'),
(18, 'pidgeot', 395, 15, 'normal', 'keen-eye', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/18.png'),
(19, 'rattata', 35, 3, 'normal', 'run-away', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/19.png'),
(20, 'raticate', 185, 7, 'normal', 'run-away', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/20.png'),
(21, 'spearow', 20, 3, 'normal', 'keen-eye', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/21.png'),
(22, 'fearow', 380, 12, 'normal', 'keen-eye', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/22.png'),
(23, 'ekans', 69, 20, 'poison', 'intimidate', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/23.png'),
(24, 'arbok', 650, 35, 'poison', 'intimidate', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/24.png'),
(25, 'pikachu', 60, 4, 'electric', 'static', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/25.png'),
(26, 'raichu', 300, 8, 'electric', 'static', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/26.png'),
(27, 'sandshrew', 120, 6, 'ground', 'sand-veil', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/27.png'),
(28, 'sandslash', 295, 10, 'ground', 'sand-veil', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/28.png'),
(29, 'nidoran-f', 70, 4, 'poison', 'poison-point', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/29.png'),
(30, 'nidorina', 200, 8, 'poison', 'poison-point', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/30.png'),
(31, 'nidoqueen', 600, 13, 'poison', 'poison-point', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/31.png'),
(32, 'nidoran-m', 90, 5, 'poison', 'poison-point', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/32.png'),
(33, 'nidorino', 195, 9, 'poison', 'poison-point', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/33.png'),
(34, 'nidoking', 620, 14, 'poison', 'poison-point', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/34.png'),
(35, 'clefairy', 75, 6, 'fairy', 'cute-charm', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/35.png'),
(36, 'clefable', 400, 13, 'fairy', 'cute-charm', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/36.png'),
(37, 'vulpix', 99, 6, 'fire', 'flash-fire', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/37.png'),
(38, 'ninetales', 199, 11, 'fire', 'flash-fire', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/38.png'),
(39, 'jigglypuff', 55, 5, 'normal', 'cute-charm', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/39.png'),
(40, 'wigglytuff', 120, 10, 'normal', 'cute-charm', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/40.png'),
(41, 'zubat', 75, 8, 'poison', 'inner-focus', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/41.png'),
(42, 'golbat', 550, 16, 'poison', 'inner-focus', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/42.png'),
(43, 'oddish', 54, 5, 'grass', 'chlorophyll', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/43.png'),
(44, 'gloom', 86, 8, 'grass', 'chlorophyll', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/44.png'),
(45, 'vileplume', 186, 12, 'grass', 'chlorophyll', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/45.png'),
(46, 'paras', 54, 3, 'bug', 'effect-spore', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/46.png'),
(47, 'parasect', 295, 10, 'bug', 'effect-spore', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/47.png'),
(48, 'venonat', 300, 10, 'bug', 'compound-eyes', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/48.png'),
(49, 'venomoth', 125, 15, 'bug', 'shield-dust', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/49.png'),
(50, 'diglett', 8, 2, 'ground', 'sand-veil', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/50.png'),
(51, 'dugtrio', 333, 7, 'ground', 'sand-veil', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/51.png'),
(52, 'meowth', 42, 4, 'normal', 'pickup', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/52.png'),
(53, 'persian', 320, 10, 'normal', 'limber', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/53.png'),
(54, 'psyduck', 196, 8, 'water', 'damp', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/54.png'),
(55, 'golduck', 766, 17, 'water', 'damp', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/55.png'),
(56, 'mankey', 280, 5, 'fighting', 'vital-spirit', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/56.png'),
(57, 'primeape', 320, 10, 'fighting', 'vital-spirit', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/57.png'),
(58, 'growlithe', 190, 7, 'fire', 'intimidate', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/58.png'),
(59, 'arcanine', 1550, 19, 'fire', 'intimidate', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/59.png'),
(60, 'poliwag', 124, 6, 'water', 'water-absorb', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/60.png'),
(61, 'poliwhirl', 200, 10, 'water', 'water-absorb', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/61.png'),
(62, 'poliwrath', 540, 13, 'water', 'water-absorb', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/62.png'),
(63, 'abra', 195, 9, 'psychic', 'synchronize', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/63.png'),
(64, 'kadabra', 565, 13, 'psychic', 'synchronize', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/64.png'),
(65, 'alakazam', 480, 15, 'psychic', 'synchronize', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/65.png'),
(66, 'machop', 195, 8, 'fighting', 'guts', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/66.png'),
(67, 'machoke', 705, 15, 'fighting', 'guts', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/67.png'),
(68, 'machamp', 1300, 16, 'fighting', 'guts', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/68.png'),
(69, 'bellsprout', 40, 7, 'grass', 'chlorophyll', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/69.png'),
(70, 'weepinbell', 64, 10, 'grass', 'chlorophyll', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/70.png'),
(71, 'victreebel', 155, 17, 'grass', 'chlorophyll', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/71.png'),
(72, 'tentacool', 455, 9, 'water', 'clear-body', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/72.png'),
(73, 'tentacruel', 550, 16, 'water', 'clear-body', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/73.png'),
(74, 'geodude', 200, 4, 'rock', 'rock-head', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/74.png'),
(75, 'graveler', 1050, 10, 'rock', 'rock-head', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/75.png'),
(76, 'golem', 3000, 14, 'rock', 'rock-head', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/76.png'),
(77, 'ponyta', 300, 10, 'fire', 'run-away', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/77.png'),
(78, 'rapidash', 950, 17, 'fire', 'run-away', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/78.png'),
(79, 'slowpoke', 360, 12, 'water', 'oblivious', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/79.png'),
(80, 'slowbro', 785, 16, 'water', 'oblivious', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/80.png'),
(81, 'magnemite', 60, 3, 'electric', 'magnet-pull', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/81.png'),
(82, 'magneton', 600, 10, 'electric', 'magnet-pull', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/82.png'),
(83, 'farfetchd', 150, 8, 'normal', 'keen-eye', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/83.png'),
(84, 'doduo', 392, 14, 'normal', 'run-away', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/84.png'),
(85, 'dodrio', 852, 18, 'normal', 'run-away', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/85.png'),
(86, 'seel', 900, 11, 'water', 'thick-fat', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/86.png'),
(87, 'dewgong', 1200, 17, 'water', 'thick-fat', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/87.png'),
(88, 'grimer', 300, 9, 'poison', 'stench', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/88.png'),
(89, 'muk', 300, 12, 'poison', 'stench', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/89.png'),
(90, 'shellder', 40, 3, 'water', 'shell-armor', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/90.png'),
(91, 'cloyster', 1325, 15, 'water', 'shell-armor', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/91.png'),
(92, 'gastly', 1, 13, 'ghost', 'levitate', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/92.png'),
(93, 'haunter', 1, 16, 'ghost', 'levitate', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/93.png'),
(94, 'gengar', 405, 15, 'ghost', 'cursed-body', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/94.png'),
(95, 'onix', 2100, 88, 'rock', 'rock-head', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/95.png'),
(96, 'drowzee', 324, 10, 'psychic', 'insomnia', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/96.png'),
(97, 'hypno', 756, 16, 'psychic', 'insomnia', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/97.png'),
(98, 'krabby', 65, 4, 'water', 'hyper-cutter', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/98.png'),
(99, 'kingler', 600, 13, 'water', 'hyper-cutter', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/99.png'),
(100, 'voltorb', 104, 5, 'electric', 'soundproof', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/100.png'),
(101, 'electrode', 666, 12, 'electric', 'soundproof', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/101.png'),
(102, 'exeggcute', 25, 4, 'grass', 'chlorophyll', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/102.png'),
(103, 'exeggutor', 1200, 20, 'grass', 'chlorophyll', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/103.png'),
(104, 'cubone', 65, 4, 'ground', 'rock-head', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/104.png'),
(105, 'marowak', 450, 10, 'ground', 'rock-head', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/105.png'),
(106, 'hitmonlee', 498, 15, 'fighting', 'limber', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/106.png'),
(107, 'hitmonchan', 502, 14, 'fighting', 'keen-eye', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/107.png'),
(108, 'lickitung', 655, 12, 'normal', 'own-tempo', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/108.png'),
(109, 'koffing', 10, 6, 'poison', 'levitate', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/109.png'),
(110, 'weezing', 95, 12, 'poison', 'levitate', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/110.png'),
(111, 'rhyhorn', 1150, 10, 'ground', 'lightning-rod', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/111.png'),
(112, 'rhydon', 1200, 19, 'ground', 'lightning-rod', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/112.png'),
(113, 'chansey', 346, 11, 'normal', 'natural-cure', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/113.png'),
(114, 'tangela', 350, 10, 'grass', 'chlorophyll', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/114.png'),
(115, 'kangaskhan', 800, 22, 'normal', 'early-bird', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/115.png'),
(116, 'horsea', 80, 4, 'water', 'swift-swim', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/116.png'),
(117, 'seadra', 250, 12, 'water', 'poison-point', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/117.png'),
(118, 'goldeen', 150, 6, 'water', 'swift-swim', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/118.png'),
(119, 'seaking', 390, 13, 'water', 'swift-swim', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/119.png'),
(120, 'staryu', 345, 8, 'water', 'illuminate', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/120.png'),
(121, 'starmie', 800, 11, 'water', 'illuminate', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/121.png'),
(122, 'mr-mime', 545, 13, 'psychic', 'soundproof', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/122.png'),
(123, 'scyther', 560, 15, 'bug', 'swarm', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/123.png'),
(124, 'jynx', 406, 14, 'ice', 'oblivious', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/124.png'),
(125, 'electabuzz', 300, 11, 'electric', 'static', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/125.png'),
(126, 'magmar', 445, 13, 'fire', 'flame-body', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/126.png'),
(127, 'pinsir', 550, 15, 'bug', 'hyper-cutter', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/127.png'),
(128, 'tauros', 884, 14, 'normal', 'intimidate', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/128.png'),
(129, 'magikarp', 100, 9, 'water', 'swift-swim', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/129.png'),
(130, 'gyarados', 2350, 65, 'water', 'intimidate', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/130.png'),
(131, 'lapras', 2200, 25, 'water', 'water-absorb', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/131.png'),
(132, 'ditto', 40, 3, 'normal', 'limber', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/132.png'),
(133, 'eevee', 65, 3, 'normal', 'run-away', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/133.png'),
(134, 'vaporeon', 290, 10, 'water', 'water-absorb', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/134.png'),
(135, 'jolteon', 245, 8, 'electric', 'volt-absorb', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/135.png'),
(136, 'flareon', 250, 9, 'fire', 'flash-fire', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/136.png'),
(137, 'porygon', 365, 8, 'normal', 'trace', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/137.png'),
(138, 'omanyte', 75, 4, 'rock', 'swift-swim', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/138.png'),
(139, 'omastar', 350, 10, 'rock', 'swift-swim', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/139.png'),
(140, 'kabuto', 115, 5, 'rock', 'swift-swim', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/140.png'),
(141, 'kabutops', 405, 13, 'rock', 'swift-swim', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/141.png'),
(142, 'aerodactyl', 590, 18, 'rock', 'rock-head', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/142.png'),
(143, 'snorlax', 4600, 21, 'normal', 'immunity', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/143.png'),
(144, 'articuno', 554, 17, 'ice', 'pressure', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/144.png'),
(145, 'zapdos', 526, 16, 'electric', 'pressure', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/145.png'),
(146, 'moltres', 600, 20, 'fire', 'pressure', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/146.png'),
(147, 'dratini', 33, 18, 'dragon', 'shed-skin', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/147.png'),
(148, 'dragonair', 165, 40, 'dragon', 'shed-skin', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/148.png'),
(149, 'dragonite', 2100, 22, 'dragon', 'inner-focus', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/149.png'),
(150, 'mewtwo', 1220, 20, 'psychic', 'pressure', 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/150.png');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
