-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Gép: localhost:8889
-- Létrehozás ideje: 2025. Nov 14. 16:48
-- Kiszolgáló verziója: 8.0.40
-- PHP verzió: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Adatbázis: `velemenycseredb`
--
CREATE DATABASE IF NOT EXISTS `velemenycseredb` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `velemenycseredb`;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `Felhasznalo`
--

CREATE TABLE `Felhasznalo` (
  `felhasznalo_id` int NOT NULL,
  `felhasznalonev` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jelszo_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `regisztracio_datuma` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `Felhasznalo`
--

INSERT INTO `Felhasznalo` (`felhasznalo_id`, `felhasznalonev`, `email`, `jelszo_hash`, `regisztracio_datuma`) VALUES
(1, 'Nagy_Elek', 'nagy.elek@pelda.hu', 'hash123a', '2025-11-14 17:47:57'),
(2, 'Kozos_Nikolett', 'kozos.nikolett@pelda.hu', 'hash456b', '2025-11-14 17:47:57'),
(3, 'Toth_Bela', 'toth.bela@pelda.hu', 'hash789c', '2025-11-14 17:47:57'),
(4, 'Kiss_Orsolya', 'kiss.o@pelda.hu', 'hash012d', '2025-11-14 17:47:57'),
(5, 'Farkas_Peter', 'farkas.p@pelda.hu', 'hash345e', '2025-11-14 17:47:57'),
(6, 'Varga_Zsuzsa', 'varga.zs@pelda.hu', 'hash678f', '2025-11-14 17:47:57'),
(7, 'Horvath_Adam', 'horvath.a@pelda.hu', 'hash901g', '2025-11-14 17:47:57'),
(8, 'Szabo_Anna', 'szabo.a@pelda.hu', 'hash234h', '2025-11-14 17:47:57'),
(9, 'Molnar_David', 'molnar.d@pelda.hu', 'hash567i', '2025-11-14 17:47:57'),
(10, 'Kovacs_Eszter', 'kovacs.e@pelda.hu', 'hash890j', '2025-11-14 17:47:57');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `Hozzaszolas`
--

CREATE TABLE `Hozzaszolas` (
  `hozzaszolas_id` int NOT NULL,
  `szoveg` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `letrehozas_datuma` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `felhasznalo_id` int NOT NULL,
  `velemeny_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `Hozzaszolas`
--

INSERT INTO `Hozzaszolas` (`hozzaszolas_id`, `szoveg`, `letrehozas_datuma`, `felhasznalo_id`, `velemeny_id`) VALUES
(1, 'Én megvettem és elégedett vagyok vele, főleg az akkumulátor üzemideje miatt.', '2025-11-14 17:47:57', 2, 1),
(2, 'Abszolút, a védelem katasztrofális volt.', '2025-11-14 17:47:57', 1, 2),
(3, 'Amióta bevezették, mindig késik a buszom...', '2025-11-14 17:47:57', 3, 3),
(4, 'Szerintem csak minimális a különbség.', '2025-11-14 17:47:57', 5, 1),
(5, 'Ez egy nehéz kérdés, de a változás elkerülhetetlen.', '2025-11-14 17:47:57', 10, 4),
(6, 'Én ellenzem a vasárnapi edzéseket.', '2025-11-14 17:47:57', 6, 2);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `Temakor`
--

CREATE TABLE `Temakor` (
  `temakor_id` int NOT NULL,
  `nev` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `leiras` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `Temakor`
--

INSERT INTO `Temakor` (`temakor_id`, `nev`, `leiras`) VALUES
(1, 'Sport', 'Beszélgetések a legújabb sporteseményekről és meccsekről.'),
(2, 'Tech', 'Hardver, szoftver és az IT világ újdonságai.'),
(3, 'Kozélet', 'Politika és társadalmi kérdések.');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `Velemeny`
--

CREATE TABLE `Velemeny` (
  `velemeny_id` int NOT NULL,
  `cim` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `szoveg` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `letrehozas_datuma` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `felhasznalo_id` int NOT NULL,
  `temakor_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `Velemeny`
--

INSERT INTO `Velemeny` (`velemeny_id`, `cim`, `szoveg`, `letrehozas_datuma`, `felhasznalo_id`, `temakor_id`) VALUES
(1, 'Tényleg megéri a legújabb telefon?', 'Szerintetek érdemes lecserélni a tavalyi modellt?', '2025-11-14 17:47:57', 1, 2),
(2, 'A hétvégi focimeccs eredménye', 'Meglepő fordulat volt a 85. percben!', '2025-11-14 17:47:57', 3, 1),
(3, 'Milyen az új tömegközlekedési menetrend?', 'Pozitív tapasztalatai vannak valakinek?', '2025-11-14 17:47:57', 2, 3),
(4, 'A mesterséges intelligencia hatása a munkaerőpiacra', 'Mit gondoltok a hosszú távú következményekről?', '2025-11-14 17:47:57', 4, 2),
(5, 'Hírek a helyi választásokról', 'Ki a legesélyesebb jelölt?', '2025-11-14 17:47:57', 5, 3);

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `Felhasznalo`
--
ALTER TABLE `Felhasznalo`
  ADD PRIMARY KEY (`felhasznalo_id`),
  ADD UNIQUE KEY `felhasznalonev` (`felhasznalonev`),
  ADD UNIQUE KEY `email` (`email`);

--
-- A tábla indexei `Hozzaszolas`
--
ALTER TABLE `Hozzaszolas`
  ADD PRIMARY KEY (`hozzaszolas_id`),
  ADD KEY `felhasznalo_id` (`felhasznalo_id`),
  ADD KEY `idx_hozzaszolas_velemeny` (`velemeny_id`);

--
-- A tábla indexei `Temakor`
--
ALTER TABLE `Temakor`
  ADD PRIMARY KEY (`temakor_id`),
  ADD UNIQUE KEY `nev` (`nev`);

--
-- A tábla indexei `Velemeny`
--
ALTER TABLE `Velemeny`
  ADD PRIMARY KEY (`velemeny_id`),
  ADD KEY `idx_velemeny_felhasznalo` (`felhasznalo_id`),
  ADD KEY `idx_velemeny_temakor` (`temakor_id`);

--
-- A kiírt táblák AUTO_INCREMENT értéke
--

--
-- AUTO_INCREMENT a táblához `Felhasznalo`
--
ALTER TABLE `Felhasznalo`
  MODIFY `felhasznalo_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT a táblához `Hozzaszolas`
--
ALTER TABLE `Hozzaszolas`
  MODIFY `hozzaszolas_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT a táblához `Temakor`
--
ALTER TABLE `Temakor`
  MODIFY `temakor_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT a táblához `Velemeny`
--
ALTER TABLE `Velemeny`
  MODIFY `velemeny_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Megkötések a kiírt táblákhoz
--

--
-- Megkötések a táblához `Hozzaszolas`
--
ALTER TABLE `Hozzaszolas`
  ADD CONSTRAINT `hozzaszolas_ibfk_1` FOREIGN KEY (`felhasznalo_id`) REFERENCES `Felhasznalo` (`felhasznalo_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hozzaszolas_ibfk_2` FOREIGN KEY (`velemeny_id`) REFERENCES `Velemeny` (`velemeny_id`) ON DELETE CASCADE;

--
-- Megkötések a táblához `Velemeny`
--
ALTER TABLE `Velemeny`
  ADD CONSTRAINT `velemeny_ibfk_1` FOREIGN KEY (`felhasznalo_id`) REFERENCES `Felhasznalo` (`felhasznalo_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `velemeny_ibfk_2` FOREIGN KEY (`temakor_id`) REFERENCES `Temakor` (`temakor_id`) ON DELETE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
