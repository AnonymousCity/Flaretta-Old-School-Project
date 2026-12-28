-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 103.155.224.173
-- Waktu pembuatan: 15 Agu 2025 pada 16.07
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `s55_Flaretta`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `actors`
--

CREATE TABLE `actors` (
  `id` int(11) NOT NULL,
  `name` varchar(54) NOT NULL DEFAULT 'None',
  `skinid` int(11) NOT NULL DEFAULT 10,
  `bizid` tinyint(3) NOT NULL DEFAULT -1,
  `posx` float DEFAULT 0,
  `posy` float DEFAULT 0,
  `posz` float DEFAULT 0,
  `posa` float DEFAULT 0,
  `vuln` int(11) NOT NULL DEFAULT 10,
  `interior` int(11) NOT NULL DEFAULT 10,
  `world` int(11) NOT NULL DEFAULT 10,
  `anim` int(11) NOT NULL DEFAULT 10
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `actors`
--

INSERT INTO `actors` (`id`, `name`, `skinid`, `bizid`, `posx`, `posy`, `posz`, `posa`, `vuln`, `interior`, `world`, `anim`) VALUES
(6, 'Business Cashier', 172, 8, 2.38, -30.7, 1003.54, 356.98, 1, 10, 8, 0),
(5, 'Business Cashier', 240, 7, 204.45, -157.83, 1000.52, 177.71, 1, 14, 7, 0),
(4, 'Business Cashier', 168, 6, 293.54, -83.38, 1001.51, 88.49, 1, 4, 6, 0),
(3, 'Business Cashier', 240, 5, 207.6, -98.7, 1005.25, 183.06, 1, 15, 5, 0),
(2, 'Business Cashier', 168, 2, 311.95, -167.95, 999.59, 358.81, 1, 6, 2, 0),
(1, 'Business Cashier', 172, 1, -23.28, -57.39, 1003.54, 0.189999, 1, 6, 1, 0),
(0, 'Business Cashier', 205, 0, 376.53, -65.5, 1001.5, 180.41, 1, 10, 0, 0),
(7, 'Business Cashier', 168, 9, 311.95, -167.95, 999.59, 358.81, 1, 6, 9, 0),
(8, 'Pengepul Ikan', 56, -1, 2843.56, -1518.52, 11.2705, 358.268, 1, 0, 0, 0),
(9, 'Jualiana', 63, -1, -2662.61, 1409.99, 906.273, 86.25, 1, 3, 0, 5);

-- --------------------------------------------------------

--
-- Struktur dari tabel `atms`
--

CREATE TABLE `atms` (
  `id` int(11) NOT NULL,
  `posx` float NOT NULL,
  `posy` float NOT NULL,
  `posz` float NOT NULL,
  `posrx` float NOT NULL,
  `posry` float NOT NULL,
  `posrz` float NOT NULL,
  `interior` int(11) NOT NULL DEFAULT 0,
  `world` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `atms`
--

INSERT INTO `atms` (`id`, `posx`, `posy`, `posz`, `posrx`, `posry`, `posrz`, `interior`, `world`) VALUES
(0, 1306.94, -1861.93, 13.2569, 0, 0, 179, 0, 0),
(1, 1690.4, -1527.26, 13.2369, 0, 0, 79.3001, 0, 0),
(2, 1172.63, -1328.61, 15.0047, 0, 0, -180, 0, 0),
(3, 1964.45, -1643.91, 14.3436, 0, 0, 0, 0, 0),
(4, 2228.33, -1717.52, 13.0205, 0, 0, -88.5, 0, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `baju`
--

CREATE TABLE `baju` (
  `id` int(10) NOT NULL,
  `Owner` varchar(40) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `slot_baju0` int(8) NOT NULL DEFAULT -1,
  `slot_baju1` int(8) NOT NULL DEFAULT -1,
  `slot_baju2` int(8) NOT NULL DEFAULT -1,
  `slot_baju3` int(8) NOT NULL DEFAULT -1,
  `slot_baju4` int(8) NOT NULL DEFAULT -1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `baju`
--

INSERT INTO `baju` (`id`, `Owner`, `slot_baju0`, `slot_baju1`, `slot_baju2`, `slot_baju3`, `slot_baju4`) VALUES
(1, 'Shan_Rucker', -1, -1, -1, -1, -1),
(2, 'Shan_Rucker', -1, -1, -1, -1, -1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `banneds`
--

CREATE TABLE `banneds` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(24) DEFAULT 'None',
  `ip` varchar(24) DEFAULT 'None',
  `longip` int(11) DEFAULT 0,
  `ban_expire` bigint(20) DEFAULT 0,
  `ban_date` bigint(20) DEFAULT 0,
  `last_activity_timestamp` bigint(20) DEFAULT 0,
  `admin` varchar(40) DEFAULT 'Server',
  `reason` varchar(128) DEFAULT 'None'
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `bill`
--

CREATE TABLE `bill` (
  `bid` int(11) NOT NULL,
  `type` int(11) NOT NULL DEFAULT -1,
  `name` varchar(128) NOT NULL DEFAULT 'None',
  `target` int(11) NOT NULL DEFAULT -1,
  `ammount` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `bisnis`
--

CREATE TABLE `bisnis` (
  `ID` int(11) NOT NULL,
  `owner` varchar(40) NOT NULL DEFAULT '-',
  `ownerid` int(11) NOT NULL DEFAULT 0,
  `name` varchar(40) NOT NULL DEFAULT 'Bisnis',
  `price` int(11) NOT NULL DEFAULT 500000,
  `type` int(11) NOT NULL DEFAULT 1,
  `locked` int(11) NOT NULL DEFAULT 1,
  `money` int(11) NOT NULL DEFAULT 0,
  `prod` int(11) NOT NULL DEFAULT 50,
  `bprice0` int(11) NOT NULL DEFAULT 500,
  `bprice1` int(11) NOT NULL DEFAULT 500,
  `bprice2` int(11) NOT NULL DEFAULT 500,
  `bprice3` int(11) NOT NULL DEFAULT 500,
  `bprice4` int(11) NOT NULL DEFAULT 500,
  `bprice5` int(11) NOT NULL DEFAULT 500,
  `bprice6` int(11) NOT NULL DEFAULT 500,
  `bprice7` int(11) NOT NULL DEFAULT 500,
  `bprice8` int(11) NOT NULL DEFAULT 500,
  `bprice9` int(11) NOT NULL DEFAULT 500,
  `bint` int(11) NOT NULL DEFAULT 0,
  `extposx` float NOT NULL DEFAULT 0,
  `extposy` float NOT NULL DEFAULT 0,
  `extposz` float NOT NULL DEFAULT 0,
  `extposa` float NOT NULL DEFAULT 0,
  `intposx` float NOT NULL DEFAULT 0,
  `intposy` float NOT NULL DEFAULT 0,
  `intposz` float NOT NULL DEFAULT 0,
  `intposa` float NOT NULL DEFAULT 0,
  `pointx` float DEFAULT 0,
  `pointy` float DEFAULT 0,
  `pointz` float DEFAULT 0,
  `visit` bigint(20) NOT NULL DEFAULT 0,
  `restock` tinyint(4) NOT NULL DEFAULT 0,
  `stream` varchar(40) NOT NULL DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `bisnis`
--

INSERT INTO `bisnis` (`ID`, `owner`, `ownerid`, `name`, `price`, `type`, `locked`, `money`, `prod`, `bprice0`, `bprice1`, `bprice2`, `bprice3`, `bprice4`, `bprice5`, `bprice6`, `bprice7`, `bprice8`, `bprice9`, `bint`, `extposx`, `extposy`, `extposz`, `extposa`, `intposx`, `intposy`, `intposz`, `intposa`, `pointx`, `pointy`, `pointz`, `visit`, `restock`, `stream`) VALUES
(0, 'Shaquille_Howard', 102, '-', 90000000, 1, 0, 4463, 296, 1500, 1000, 500, 750, 0, 0, 0, 0, 0, 0, 10, 2105.03, -1806.56, 13.5547, 279.689, 363.22, -74.86, 1001.5, 319.72, 376.436, -67.4358, 1001.51, 0, 0, '0'),
(1, 'Shaquille_Howard', 102, '-', 90000000, 2, 0, 13392, 285, 500, 500, 3500, 750, 0, 0, 0, 0, 0, 0, 6, 1832.81, -1842.76, 13.5781, 291.566, -26.68, -57.92, 1003.54, 357.58, -23.3591, -55.6382, 1003.55, 0, 0, '0'),
(2, 'Shaquille_Howard', 102, '-', 90000000, 4, 0, 962475, 86, 4500, 4000, 4500, 4500, 3000, 500, 5000, 500, 75000, 0, 6, 1832.62, -1855.76, 13.5781, 250.88, 316.34, -169.6, 999.6, 357.73, 311.975, -166.039, 999.594, 0, 0, '0'),
(3, 'Shaquille_Howard', 102, '-', 90000000, 3, 0, 35700, 288, 3500, 2500, 4000, 4500, 0, 0, 0, 0, 0, 0, 1, 2244.29, -1665.52, 15.4844, 156.173, 203.862, -50.3517, 1001.8, 197.803, 203.84, -43.3603, 1001.8, 0, 0, '0'),
(4, 'Zean_Flaryuz', 98, 'Electrick Bizz', 90000000, 5, 0, 462835, 200, 10000, 12000, 11000, 11000, 15000, 15000, 0, 0, 0, 0, 6, 1832.4, -1875.9, 13.5781, 257.976, -2240.39, 137.399, 1035.41, 270.259, -2236.81, 130.177, 1035.41, 0, 0, ''),
(6, 'Jackson_Christopher', 90, 'Montgomery', 20, 4, 0, 2554250, 93, 20000, 25000, 20000, 20000, 40000, 20000, 20000, 5000, 500000, 0, 4, 1416.86, 261.18, 19.5418, 248.91, 285.93, -86, 1001.52, 352.95, 291.827, -83.3712, 1001.52, 0, 0, ''),
(7, 'Ahmed_Naheim', 153, 'Ahmed Thrifting', 2, 3, 0, 103700, 82, 7000, 5000, 5000, 8000, 0, 0, 0, 0, 0, 0, 14, 1285.56, -1861.62, 13.5469, 159.068, 204.49, -168.26, 1000.52, 358.74, 204.385, -159.354, 1000.52, 1752508731, 0, 'http://g.top4top.io/m_3240slcy77.mp3'),
(5, 'Jackson_Christopher', 90, 'Commerce', 1, 3, 0, 97750, 86, 7000, 9000, 10000, 10000, 0, 0, 0, 0, 0, 0, 15, 1679.91, -1839.06, 13.543, 89.0231, 207.55, -110.67, 1005.13, 0.159998, 207.562, -100.327, 1005.26, 0, 0, ''),
(8, 'Albern_Ace', 152, 'STV MARKET', 0, 2, 0, 27200, 196, 5000, 5000, 10000, 12000, 0, 0, 0, 0, 0, 0, 10, 1971.1, -1643.85, 14.7436, 19.5475, 5.73, -31.04, 1003.54, 355.73, 2.41792, -29.0228, 1003.55, 0, 0, ''),
(9, 'Jackson_Christopher', 90, 'Santa Maria Beach', 3, 4, 0, 11900, 86, 0, 0, 0, 0, 0, 0, 1000, 1000, 500000, 0, 6, 375.99, -2056.43, 8.01562, 167.833, 316.34, -169.6, 999.6, 357.73, 312.213, -166.142, 999.594, 0, 0, '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `clothes_wardrobe`
--

CREATE TABLE `clothes_wardrobe` (
  `IDs` int(11) DEFAULT -1,
  `clothesName` varchar(64) NOT NULL DEFAULT 'N/A',
  `clothesModel` int(11) DEFAULT 0,
  `acc0_model` int(11) DEFAULT 0,
  `acc0_bone` int(11) DEFAULT 0,
  `acc0_posX` float DEFAULT 0,
  `acc0_posY` float DEFAULT 0,
  `acc0_posZ` float DEFAULT 0,
  `acc0_posRX` float DEFAULT 0,
  `acc0_posRY` float DEFAULT 0,
  `acc0_posRZ` float DEFAULT 0,
  `acc0_posSX` float DEFAULT 0,
  `acc0_posSY` float DEFAULT 0,
  `acc0_posSZ` float DEFAULT 0,
  `acc1_model` int(11) DEFAULT 0,
  `acc1_bone` int(11) DEFAULT 0,
  `acc1_posX` float DEFAULT 0,
  `acc1_posY` float DEFAULT 0,
  `acc1_posZ` float DEFAULT 0,
  `acc1_posRX` float DEFAULT 0,
  `acc1_posRY` float DEFAULT 0,
  `acc1_posRZ` float DEFAULT 0,
  `acc1_posSX` float DEFAULT 0,
  `acc1_posSY` float DEFAULT 0,
  `acc1_posSZ` float DEFAULT 0,
  `acc2_model` int(11) DEFAULT 0,
  `acc2_bone` int(11) DEFAULT 0,
  `acc2_posX` float DEFAULT 0,
  `acc2_posY` float DEFAULT 0,
  `acc2_posZ` float DEFAULT 0,
  `acc2_posRX` float DEFAULT 0,
  `acc2_posRY` float DEFAULT 0,
  `acc2_posRZ` float DEFAULT 0,
  `acc2_posSX` float DEFAULT 0,
  `acc2_posSY` float DEFAULT 0,
  `acc2_posSZ` float DEFAULT 0,
  `acc3_model` int(11) DEFAULT 0,
  `acc3_bone` int(11) DEFAULT 0,
  `acc3_posX` float DEFAULT 0,
  `acc3_posY` float DEFAULT 0,
  `acc3_posZ` float DEFAULT 0,
  `acc3_posRX` float DEFAULT 0,
  `acc3_posRY` float DEFAULT 0,
  `acc3_posRZ` float DEFAULT 0,
  `acc3_posSX` float DEFAULT 0,
  `acc3_posSY` float DEFAULT 0,
  `acc3_posSZ` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `contacts`
--

CREATE TABLE `contacts` (
  `ID` int(11) DEFAULT 0,
  `contactID` int(11) NOT NULL,
  `contactName` varchar(32) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `contactNumber` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `crimerecord`
--

CREATE TABLE `crimerecord` (
  `id` int(11) NOT NULL,
  `owner` int(11) NOT NULL DEFAULT -1,
  `reason` varchar(128) NOT NULL DEFAULT 'None',
  `issue` varchar(128) NOT NULL DEFAULT 'None',
  `date` varchar(128) NOT NULL DEFAULT 'None'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `dealership`
--

CREATE TABLE `dealership` (
  `id` int(11) NOT NULL,
  `owner` varchar(40) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '-',
  `name` varchar(40) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT 'Dealership',
  `price` int(11) NOT NULL DEFAULT 1,
  `type` int(11) NOT NULL DEFAULT 1,
  `locked` int(11) NOT NULL DEFAULT 1,
  `money` int(11) NOT NULL DEFAULT 0,
  `stock` int(11) NOT NULL DEFAULT 100,
  `posx` float NOT NULL DEFAULT 0,
  `posy` float NOT NULL DEFAULT 0,
  `posz` float NOT NULL DEFAULT 0,
  `posa` float NOT NULL DEFAULT 0,
  `pospx` float DEFAULT 0,
  `pospy` float DEFAULT 0,
  `pospz` float DEFAULT 0,
  `visit` int(11) NOT NULL DEFAULT 0,
  `restock` tinyint(2) NOT NULL DEFAULT 0,
  `product` int(11) NOT NULL DEFAULT 0,
  `veh1` int(11) NOT NULL DEFAULT 0,
  `veh2` int(11) NOT NULL DEFAULT 0,
  `veh3` int(11) NOT NULL DEFAULT 0,
  `veh4` int(11) NOT NULL DEFAULT 0,
  `veh5` int(11) NOT NULL DEFAULT 0,
  `veh6` int(11) NOT NULL DEFAULT 0,
  `veh7` int(11) NOT NULL DEFAULT 0,
  `veh8` int(11) NOT NULL DEFAULT 0,
  `veh9` int(11) NOT NULL DEFAULT 0,
  `veh10` int(11) NOT NULL DEFAULT 0,
  `veh11` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `deer_data`
--

CREATE TABLE `deer_data` (
  `id` int(11) NOT NULL,
  `posX` float NOT NULL DEFAULT 0,
  `posY` float NOT NULL DEFAULT 0,
  `posZ` float NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `deer_data`
--

INSERT INTO `deer_data` (`id`, `posX`, `posY`, `posZ`, `status`) VALUES
(1, 1447.76, 311.009, 18.8438, 1),
(2, 1458.32, 294.22, 19.0538, 1),
(3, 1448.46, 298.246, 19.0498, 1),
(4, 1457.35, 285.979, 19.2068, 1),
(5, 1448.67, 290.403, 19.1967, 1),
(6, 1442.13, 280.99, 19.4153, 1),
(7, 1437.71, 291.376, 19.2585, 1),
(8, 1441.17, 296.237, 19.1412, 1),
(9, 1439.5, 306.483, 18.9596, 1),
(11, 1459.49, 307.097, 18.8438, 1),
(12, -582.798, -1211.18, 22.439, 1),
(13, 1936.73, -819.596, 120.654, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `doors`
--

CREATE TABLE `doors` (
  `ID` int(11) NOT NULL,
  `name` varchar(50) DEFAULT 'None',
  `password` varchar(50) DEFAULT '',
  `icon` int(11) DEFAULT 19130,
  `mapicon` tinyint(4) NOT NULL DEFAULT 0,
  `locked` int(11) NOT NULL DEFAULT 0,
  `admin` int(11) NOT NULL DEFAULT 0,
  `vip` int(11) NOT NULL DEFAULT 0,
  `faction` int(11) NOT NULL DEFAULT 0,
  `family` int(11) NOT NULL DEFAULT -1,
  `garage` tinyint(4) NOT NULL DEFAULT 0,
  `custom` int(11) NOT NULL DEFAULT 0,
  `extvw` int(11) DEFAULT 0,
  `extint` int(11) DEFAULT 0,
  `extposx` float DEFAULT 0,
  `extposy` float DEFAULT 0,
  `extposz` float DEFAULT 0,
  `extposa` float DEFAULT 0,
  `intvw` int(11) DEFAULT 0,
  `intint` int(11) NOT NULL DEFAULT 0,
  `intposx` float DEFAULT 0,
  `intposy` float DEFAULT 0,
  `intposz` float DEFAULT 0,
  `intposa` float DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `doors`
--

INSERT INTO `doors` (`ID`, `name`, `password`, `icon`, `mapicon`, `locked`, `admin`, `vip`, `faction`, `family`, `garage`, `custom`, `extvw`, `extint`, `extposx`, `extposy`, `extposz`, `extposa`, `intvw`, `intint`, `intposx`, `intposy`, `intposz`, `intposa`) VALUES
(0, 'San Andreas Police Departement', '', 19130, 30, 0, 0, 0, 0, -1, 0, 1, 0, 0, 1563, -1663.11, 13.3311, 271.67, 5, 5, 101.813, 1073.54, -48.9141, 173.595),
(1, '[ Heli Pad ]', '', 19130, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 1565.5, -1674.82, 23.2942, 180.228, 5, 5, 115.088, 1064.61, -48.9141, 90.1024),
(2, '[ Basement ]', '', 19130, 0, 0, 0, 0, 0, -1, 0, 1, 0, 0, 1642.4, -1640.3, 0.954162, 88.3998, 5, 5, 86.2733, 1063.16, -48.9141, 354.993),
(3, 'City Hall', '', 19130, 19, 0, 0, 0, 0, -1, 0, 1, 0, 0, 1481.08, -1772.31, 18.7958, 180.479, 0, 1, 1483.8, -1792.27, 10156.9, 268.925),
(4, 'San Andreas Goverment Service', '', 19130, 0, 0, 0, 0, 2, -1, 0, 1, 0, 0, 1485.14, -1824.97, 13.5469, 183.735, 0, 5, -2064.97, 2709.98, 1500.98, 186.444),
(6, 'Helipad Medic', '', 19130, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1163.35, -1330.14, 31.4845, 177.968, 0, 1, -1763.03, -1995.71, 1500.79, 1.03929),
(8, 'ASGH Medical Departement', '', 19130, 22, 0, 0, 0, 0, -1, 0, 1, 0, 0, 1172.08, -1323.39, 15.4031, 88.0259, 0, 1, -1772.4, -2019.09, 1500.79, 178.183),
(5, 'Basement Medic', '', 19130, 0, 0, 0, 0, 0, -1, 0, 0, 0, 1, -1768.14, -1992.14, 1500.79, 273.182, 0, 0, 1145.01, -1324.3, 13.583, 272.554),
(11, 'San Andreas News Agency', '', 19130, 56, 0, 0, 0, 0, -1, 0, 1, 0, 0, 649.326, -1353.91, 14.1636, 269.055, 5, 5, -192.46, 1345.33, 1500.98, 172.375),
(12, 'San Andreas News Agency Studio', '', 19130, 0, 0, 0, 0, 0, -1, 0, 1, 0, 0, 740.15, -1351.26, 14.7142, 265.1, 5, 5, -204.038, 1314.5, 1500.98, 358.955),
(13, 'Bank Los Santos', '', 19130, 52, 0, 0, 0, 0, -1, 0, 1, 0, 0, 1462.14, -1010.19, 26.8438, 185.578, 5, 5, -2693.79, 796.65, 1500.97, 268.851),
(14, 'Taxi Longue', '', 19130, 0, 0, 0, 0, 0, -1, 0, 1, 0, 0, 1752.63, -1894.08, 13.5574, 276.873, 0, 1, -2158.5, 642.905, 1052.38, 184.752),
(15, 'VIP Longue', '', 19130, 0, 0, 0, 1, 0, -1, 0, 1, 0, 0, 1797.65, -1578.89, 14.0861, 280.855, 0, 1, -4107.23, 906.906, 3.10072, 176.818),
(16, 'SANEWS', '', 19130, 0, 0, 0, 0, 4, -1, 0, 0, 0, 1, 2473.41, 2278.42, 91.6868, 178.715, 5, 5, -212.877, 1310.36, 1507.66, 272.933),
(17, 'SANews Base', '', 19130, 0, 0, 0, 0, 0, -1, 0, 0, 5, 5, -212.263, 1326.9, 1500.99, 274.5, 0, 1, 2467.58, 2253.87, 91.6868, 89.1242),
(19, 'Alhambra', '', 19130, 48, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1837.03, -1682.21, 13.323, 87.4758, 0, 3, -2636.87, 1402.56, 906.461, 12.1067),
(22, 'Pengadilan San Andreas', '', 19130, 0, 0, 0, 0, 0, -1, 0, 1, 0, 0, 1411.69, -1699.7, 13.5395, 56.7037, 0, 1, 1356.01, 717.951, -15.7573, 260.304),
(23, 'Willowfield Gym', '', 19130, 54, 0, 0, 0, 0, -1, 0, 0, 0, 0, 2493.03, -1958.55, 13.5827, 3.07504, 0, 5, 772.306, -5.07513, 1000.73, 179.483),
(25, 'Newbie School [ OOZ ZONE ]', '', 19130, 36, 1, 0, 0, 0, -1, 0, 0, 0, 0, 1286.6, -1329.32, 13.554, 262.649, 0, 1, 2177.65, -1010.05, 1021.69, 178.971),
(26, 'Production (Perbaikan)', '', 19130, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 694.907, -500.133, 16.3359, 178.709, 0, 1, 770.935, -1108, -43.26, 179.937),
(27, 'San Fierro Police Department', '', 19130, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, -1605.76, 710.886, 13.8672, 179.148, 1, 10, 246.593, 107.298, 1003.22, 2.36836),
(28, 'San Fierro Police Department ( Garage )', '', 19130, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, -1606.13, 672.063, -4.90625, 167.803, 1, 10, 227.231, 117.499, 999.029, 265.716),
(29, 'Police Departement [ Dillimore ]', '', 19130, 30, 0, 0, 0, 0, -1, 0, 0, 0, 0, 626.965, -571.794, 17.9207, 89.5109, 29, 29, -1464.99, 2609.88, 19.631, 178.087),
(30, 'Rooftop', '', 19130, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 621.289, -568.999, 26.1432, 179.897, 29, 29, -1479.84, 2605.28, 19.781, 187.487),
(31, 'Parkiran', '', 19130, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 611.09, -583.501, 18.2109, 181.44, 29, 29, -1475.76, 2593.04, 15.9518, 184.353),
(35, 'Department of Motor Vehicles', '', 19130, 0, 0, 0, 0, 0, -1, 0, 1, 0, 0, 1216.44, -1811.71, 16.5938, 354.697, 5, 5, -2572.28, -1376.14, 1500.76, 83.6231),
(36, 'Las Venturas Schematic Factory', '', 19130, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1590.81, 688.192, 10.8203, 89.1129, 0, 0, 1062.31, 2077.53, 10.8203, 357.764),
(37, 'Palomino Bank', '', 19130, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 2303.82, -16.1489, 26.4844, 271.276, 0, 0, 0, 0, 0, 0),
(18, 'Orion Company', 'barakaze', 19130, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 914.932, -1037.3, 31.8984, 3.35806, 111, 1, -661.783, -2180.01, 1501.1, 356.655),
(33, 'Outdoor House.', '', 19130, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1298.48, -797.982, 84.1406, 358.071, 37, 1, -414.627, -2066.42, 1504.88, 269.724),
(34, 'Garasi Tongkrongan', '', 19130, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 2036.36, -1305.21, 20.9073, 272.57, 0, 1, -577.299, 127.128, 1501.09, 92.4539),
(7, 'Black Market', 'exrp', 19197, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 2487.75, 2397.1, 4.21094, 86.3261, 0, 6, 297.128, -111.619, 1001.52, 0.052339),
(10, 'ASGH San Fiero', '', 19197, 0, 0, 0, 0, 0, -1, 0, 0, 9, 1, -1359.09, 12.1274, 1601.09, 100.323, 0, 0, -2655.14, 639.982, 14.4531, 5.59475),
(9, 'house ', '', 19197, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1673.57, -2122.36, 14.146, 127.145, 0, 253, -720.37, 1945.4, 1.51594, 180.586),
(20, 'Drive License Car', '', 19197, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 2062.96, -1897.54, 13.5538, 2.13488, 0, 3, 1494.5, 1303.86, 1093.29, 355.242);

-- --------------------------------------------------------

--
-- Struktur dari tabel `dynamic_rusun`
--

CREATE TABLE `dynamic_rusun` (
  `rID` int(11) NOT NULL,
  `RusunOwner` varchar(64) NOT NULL DEFAULT 'N/A',
  `RusunName` varchar(64) NOT NULL DEFAULT 'N/A',
  `RusunOwnerID` int(12) DEFAULT 0,
  `RusunPrice` int(12) DEFAULT 0,
  `RusunInterior` int(12) DEFAULT 0,
  `RusunExtInterior` int(12) DEFAULT 0,
  `RusunWorld` int(12) DEFAULT 0,
  `ExtPosX` float DEFAULT 0,
  `ExtPosY` float DEFAULT 0,
  `ExtPosZ` float DEFAULT 0,
  `ExtPosA` float DEFAULT 0,
  `IntPosX` float DEFAULT 0,
  `IntPosY` float DEFAULT 0,
  `IntPosZ` float DEFAULT 0,
  `IntPosA` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `familys`
--

CREATE TABLE `familys` (
  `ID` int(11) NOT NULL DEFAULT 0,
  `name` varchar(50) NOT NULL DEFAULT 'None',
  `leader` varchar(50) NOT NULL DEFAULT 'None',
  `motd` varchar(100) NOT NULL DEFAULT 'None',
  `color` int(11) DEFAULT 0,
  `extposx` float DEFAULT 0,
  `extposy` float DEFAULT 0,
  `extposz` float DEFAULT 0,
  `extposa` float DEFAULT 0,
  `intposx` float DEFAULT 0,
  `intposy` float DEFAULT 0,
  `intposz` float DEFAULT 0,
  `intposa` float DEFAULT 0,
  `fint` int(11) NOT NULL DEFAULT 0,
  `Weapon1` int(11) NOT NULL DEFAULT 0,
  `Ammo1` int(11) NOT NULL DEFAULT 0,
  `Weapon2` int(11) NOT NULL DEFAULT 0,
  `Ammo2` int(11) NOT NULL DEFAULT 0,
  `Weapon3` int(11) NOT NULL DEFAULT 0,
  `Ammo3` int(11) NOT NULL DEFAULT 0,
  `Weapon4` int(11) NOT NULL DEFAULT 0,
  `Ammo4` int(11) NOT NULL DEFAULT 0,
  `Weapon5` int(11) NOT NULL DEFAULT 0,
  `Ammo5` int(11) NOT NULL DEFAULT 0,
  `Weapon6` int(11) NOT NULL DEFAULT 0,
  `Ammo6` int(11) NOT NULL DEFAULT 0,
  `Weapon7` int(11) NOT NULL DEFAULT 0,
  `Ammo7` int(11) NOT NULL DEFAULT 0,
  `Weapon8` int(11) NOT NULL DEFAULT 0,
  `Ammo8` int(11) NOT NULL DEFAULT 0,
  `Weapon9` int(11) NOT NULL DEFAULT 0,
  `Ammo9` int(11) NOT NULL DEFAULT 0,
  `Weapon10` int(11) NOT NULL DEFAULT 0,
  `Ammo10` int(11) NOT NULL DEFAULT 0,
  `safex` float DEFAULT 0,
  `safey` float DEFAULT 0,
  `safez` float DEFAULT 0,
  `money` int(11) NOT NULL DEFAULT 0,
  `marijuana` int(11) NOT NULL DEFAULT 0,
  `component` int(11) NOT NULL DEFAULT 0,
  `material` int(11) NOT NULL DEFAULT 0,
  `Weapon11` int(11) NOT NULL DEFAULT 0,
  `Ammo11` int(11) NOT NULL DEFAULT 0,
  `Weapon12` int(11) NOT NULL DEFAULT 0,
  `Ammo12` int(11) NOT NULL DEFAULT 0,
  `Weapon13` int(11) NOT NULL DEFAULT 0,
  `Ammo13` int(11) NOT NULL DEFAULT 0,
  `Weapon14` int(11) NOT NULL DEFAULT 0,
  `Ammo14` int(11) NOT NULL DEFAULT 0,
  `Weapon15` int(11) NOT NULL DEFAULT 0,
  `Ammo15` int(11) NOT NULL DEFAULT 0,
  `famtype` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `flat`
--

CREATE TABLE `flat` (
  `ID` int(11) NOT NULL,
  `Name` varchar(32) DEFAULT NULL,
  `Type` int(11) NOT NULL DEFAULT 0,
  `World` int(11) NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `IntWorld` int(11) NOT NULL DEFAULT 0,
  `IntInterior` int(11) NOT NULL DEFAULT 0,
  `Position` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00',
  `IntPosition` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00',
  `GaragePos` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `flatroom`
--

CREATE TABLE `flatroom` (
  `ID` int(11) NOT NULL,
  `FlatID` int(11) NOT NULL DEFAULT 0,
  `Owner` int(11) NOT NULL DEFAULT 0,
  `Locked` int(11) NOT NULL DEFAULT 0,
  `Price` int(11) NOT NULL DEFAULT 0,
  `World` int(11) NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `Seal` int(11) NOT NULL DEFAULT 0,
  `Money` int(11) NOT NULL DEFAULT 0,
  `Position` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00',
  `AreaPos` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00|0.00|0.00',
  `DoorPosition` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00',
  `DoorRotation` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00',
  `LastVisited` int(11) NOT NULL DEFAULT 0,
  `Builder` varchar(24) NOT NULL DEFAULT '0|0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `flat_furniture`
--

CREATE TABLE `flat_furniture` (
  `ID` int(11) NOT NULL,
  `Flatid` int(11) NOT NULL DEFAULT 0,
  `Model` int(11) NOT NULL DEFAULT 0,
  `Name` varchar(128) NOT NULL DEFAULT '0',
  `Unused` int(11) NOT NULL DEFAULT 0,
  `Position` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00',
  `Rotation` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00',
  `Materials` varchar(128) NOT NULL DEFAULT '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `flat_marjun`
--

CREATE TABLE `flat_marjun` (
  `posX` float NOT NULL,
  `posY` float NOT NULL,
  `posZ` float NOT NULL,
  `status` int(11) NOT NULL DEFAULT 0,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `flat_storage`
--

CREATE TABLE `flat_storage` (
  `ID` int(11) NOT NULL DEFAULT 0,
  `itemID` int(11) NOT NULL,
  `itemName` varchar(32) DEFAULT NULL,
  `itemModel` int(11) NOT NULL DEFAULT 0,
  `itemQuantity` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `flat_structure`
--

CREATE TABLE `flat_structure` (
  `ID` int(11) NOT NULL,
  `Static` int(11) NOT NULL DEFAULT 0,
  `Flatid` int(11) NOT NULL DEFAULT 0,
  `Model` int(11) NOT NULL DEFAULT 0,
  `Position` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00	',
  `Rotation` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00	',
  `Material` varchar(128) NOT NULL DEFAULT '0|0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `flat_structure`
--

INSERT INTO `flat_structure` (`ID`, `Static`, `Flatid`, `Model`, `Position`, `Rotation`, `Material`) VALUES
(1449, 1, 51, 1502, '1767.43|-2505.26|12.71', '0.00|0.00|91.29', '0|0'),
(1450, 1, 51, 19379, '1772.02|-2507.65|12.62', '0.00|90.00|0.00', '0|0'),
(1451, 1, 51, 19379, '1782.52|-2507.65|12.62', '0.00|90.00|0.00', '0|0'),
(1452, 1, 51, 19379, '1793.01|-2507.65|12.62', '0.00|90.00|0.00', '0|0'),
(1453, 1, 51, 19447, '1772.45|-2496.50|14.47', '-0.00|180.00|90.00', '0|0'),
(1454, 1, 51, 19447, '1772.45|-2512.37|14.47', '0.00|180.00|90.00', '0|0'),
(1455, 1, 51, 19355, '1767.57|-2510.86|14.47', '0.00|-0.00|0.00', '0|0'),
(1456, 1, 51, 19355, '1767.57|-2507.65|14.47', '0.00|-0.00|0.00', '0|0'),
(1457, 1, 51, 19447, '1782.08|-2512.37|14.47', '0.00|180.00|90.00', '0|0'),
(1458, 1, 51, 19385, '1767.55|-2504.44|14.47', '0.00|0.00|0.00', '0|0'),
(1459, 1, 51, 19355, '1787.06|-2512.38|14.47', '0.00|180.00|90.00', '0|0'),
(1460, 1, 51, 19447, '1793.44|-2512.37|14.47', '0.00|180.00|90.00', '0|0'),
(1461, 1, 51, 19447, '1782.08|-2496.50|14.47', '-0.00|180.00|90.00', '0|0'),
(1462, 1, 51, 19355, '1787.06|-2496.51|14.47', '-0.00|180.00|90.00', '0|0'),
(1463, 1, 51, 19447, '1793.44|-2496.50|14.47', '-0.00|180.00|90.00', '0|0'),
(1464, 1, 51, 19355, '1767.57|-2501.23|14.47', '0.00|-0.00|0.00', '0|0'),
(1465, 1, 51, 19355, '1767.57|-2498.02|14.47', '0.00|-0.00|0.00', '0|0'),
(1466, 1, 51, 19379, '1772.02|-2501.18|12.61', '0.00|90.00|0.00', '0|0'),
(1467, 1, 51, 19379, '1782.52|-2501.18|12.61', '0.00|90.00|0.00', '0|0'),
(1468, 1, 51, 19379, '1793.01|-2501.18|12.61', '0.00|90.00|0.00', '0|0'),
(1469, 1, 51, 19447, '1798.17|-2507.46|14.45', '0.00|180.00|180.00', '0|0'),
(1470, 1, 51, 19447, '1798.18|-2501.30|14.47', '0.00|180.00|180.00', '0|0'),
(1471, 1, 51, 19379, '1772.70|-2507.65|16.31', '0.00|90.00|0.00', '0|0'),
(1472, 1, 51, 19379, '1783.20|-2507.65|16.31', '0.00|90.00|0.00', '0|0'),
(1473, 1, 51, 19379, '1793.70|-2507.65|16.31', '0.00|90.00|0.00', '0|0'),
(1474, 1, 51, 19379, '1772.70|-2501.18|16.30', '0.00|90.00|0.00', '0|0'),
(1475, 1, 51, 19379, '1783.20|-2501.18|16.30', '0.00|90.00|0.00', '0|0'),
(1476, 1, 51, 19379, '1793.70|-2501.18|16.30', '0.00|90.00|0.00', '0|0'),
(1477, 1, 52, 1502, '1767.43|-2489.20|12.70', '0.00|0.00|89.60', '0|0'),
(1479, 1, 52, 19379, '1772.02|-2491.65|12.62', '0.00|90.00|0.00', '0|0'),
(1480, 1, 52, 19379, '1782.52|-2491.65|12.62', '0.00|90.00|0.00', '0|0'),
(1481, 1, 52, 19379, '1793.01|-2491.65|12.62', '0.00|90.00|0.00', '0|0'),
(1482, 1, 52, 19447, '1772.45|-2480.50|14.47', '-0.00|180.00|90.00', '0|0'),
(1483, 1, 52, 19447, '1772.45|-2496.37|14.47', '-0.00|180.00|90.00', '0|0'),
(1484, 1, 52, 19355, '1767.57|-2494.86|14.47', '0.00|-0.00|0.00', '0|0'),
(1485, 1, 52, 19355, '1767.57|-2491.65|14.47', '0.00|-0.00|0.00', '0|0'),
(1486, 1, 52, 19447, '1782.08|-2496.37|14.47', '-0.00|180.00|90.00', '0|0'),
(1487, 1, 52, 19385, '1767.55|-2488.44|14.47', '0.00|-0.00|0.00', '0|0'),
(1488, 1, 52, 19355, '1787.06|-2496.38|14.47', '-0.00|180.00|90.00', '0|0'),
(1489, 1, 52, 19447, '1793.44|-2496.37|14.47', '-0.00|180.00|90.00', '0|0'),
(1490, 1, 52, 19447, '1782.08|-2480.50|14.47', '-0.00|180.00|90.00', '0|0'),
(1491, 1, 52, 19355, '1787.06|-2480.51|14.47', '-0.00|180.00|90.00', '0|0'),
(1492, 1, 52, 19447, '1793.44|-2480.50|14.47', '-0.00|180.00|90.00', '0|0'),
(1493, 1, 52, 19355, '1767.57|-2485.23|14.47', '0.00|-0.00|0.00', '0|0'),
(1494, 1, 52, 19355, '1767.57|-2482.02|14.47', '0.00|-0.00|0.00', '0|0'),
(1495, 1, 52, 19379, '1772.02|-2485.19|12.61', '0.00|90.00|0.00', '0|0'),
(1496, 1, 52, 19379, '1782.52|-2485.19|12.61', '0.00|90.00|0.00', '0|0'),
(1497, 1, 52, 19379, '1793.01|-2485.19|12.61', '0.00|90.00|0.00', '0|0'),
(1498, 1, 52, 19447, '1798.17|-2491.46|14.45', '0.00|180.00|-179.99', '0|0'),
(1499, 1, 52, 19447, '1798.18|-2485.30|14.47', '0.00|180.00|-179.99', '0|0'),
(1500, 1, 52, 19379, '1772.70|-2491.65|16.31', '0.00|90.00|0.00', '0|0'),
(1501, 1, 52, 19379, '1783.20|-2491.65|16.31', '0.00|90.00|0.00', '0|0'),
(1502, 1, 52, 19379, '1793.70|-2491.65|16.31', '0.00|90.00|0.00', '0|0'),
(1503, 1, 52, 19379, '1772.70|-2485.19|16.30', '0.00|90.00|0.00', '0|0'),
(1504, 1, 52, 19379, '1783.20|-2485.19|16.30', '0.00|90.00|0.00', '0|0'),
(1505, 1, 52, 19379, '1793.70|-2485.19|16.30', '0.00|90.00|0.00', '0|0'),
(1506, 1, 53, 1502, '1757.01|-2489.13|12.76', '0.00|0.00|89.70', '0|0'),
(1507, 1, 53, 19379, '1752.27|-2501.23|12.62', '0.00|90.00|-179.99', '0|0'),
(1508, 1, 53, 19447, '1751.83|-2496.51|14.47', '-0.00|180.00|-89.99', '0|0'),
(1509, 1, 53, 19355, '1756.71|-2498.01|14.47', '0.00|-0.00|-179.99', '0|0'),
(1510, 1, 53, 19355, '1756.71|-2501.22|14.47', '0.00|-0.00|-179.99', '0|0'),
(1511, 1, 53, 19447, '1742.20|-2496.51|14.47', '-0.00|180.00|-89.99', '0|0'),
(1512, 1, 53, 19385, '1756.72|-2504.43|14.47', '0.00|-0.00|-179.99', '0|0'),
(1513, 1, 53, 19355, '1737.22|-2496.50|14.47', '-0.00|180.00|-89.99', '0|0'),
(1514, 1, 53, 19447, '1730.84|-2496.51|14.47', '-0.00|180.00|-89.99', '0|0'),
(1515, 1, 53, 19447, '1742.20|-2512.38|14.47', '-0.00|180.00|-89.99', '0|0'),
(1516, 1, 53, 19355, '1737.22|-2512.37|14.47', '-0.00|180.00|-89.99', '0|0'),
(1517, 1, 53, 19447, '1730.84|-2512.38|14.47', '-0.00|180.00|-89.99', '0|0'),
(1518, 1, 53, 19355, '1756.71|-2507.65|14.47', '0.00|-0.00|-179.99', '0|0'),
(1519, 1, 53, 19355, '1756.71|-2510.86|14.47', '0.00|-0.00|-179.99', '0|0'),
(1520, 1, 53, 19379, '1752.27|-2507.69|12.61', '0.00|90.00|-179.99', '0|0'),
(1521, 1, 53, 19379, '1741.76|-2507.69|12.61', '0.00|90.00|-179.99', '0|0'),
(1522, 1, 53, 19379, '1731.27|-2507.69|12.61', '0.00|90.00|-179.99', '0|0'),
(1523, 1, 53, 19447, '1726.11|-2501.41|14.47', '0.00|180.00|0.00', '0|0'),
(1524, 1, 53, 19447, '1726.10|-2507.58|14.44', '0.00|180.00|0.00', '0|0'),
(1525, 1, 53, 19379, '1751.58|-2501.23|16.31', '0.00|90.00|-179.99', '0|0'),
(1526, 1, 53, 19379, '1741.08|-2501.23|16.31', '0.00|90.00|-179.99', '0|0'),
(1527, 1, 53, 19379, '1730.58|-2501.23|16.31', '0.00|90.00|-179.99', '0|0'),
(1528, 1, 53, 19379, '1751.58|-2507.69|16.30', '0.00|90.00|-179.99', '0|0'),
(1529, 1, 53, 19379, '1741.08|-2507.69|16.30', '0.00|90.00|-179.99', '0|0'),
(1530, 1, 53, 19379, '1730.58|-2507.69|16.30', '0.00|90.00|-179.99', '0|0'),
(1531, 1, 53, 19379, '1741.76|-2501.23|12.62', '0.00|90.00|-179.99', '0|0'),
(1532, 1, 53, 19379, '1731.27|-2501.23|12.62', '0.00|90.00|-179.99', '0|0'),
(1533, 1, 53, 19447, '1751.83|-2512.38|14.47', '-0.00|180.00|-89.99', '0|0'),
(1534, 1, 53, 19379, '1752.27|-2485.18|12.62', '0.00|90.00|-179.99', '0|0'),
(1535, 1, 53, 19447, '1751.83|-2480.46|14.47', '-0.00|180.00|-89.99', '0|0'),
(1536, 1, 53, 19355, '1756.71|-2481.97|14.47', '0.00|-0.00|-179.99', '0|0'),
(1537, 1, 53, 19355, '1756.71|-2485.18|14.47', '0.00|-0.00|-179.99', '0|0'),
(1538, 1, 53, 19447, '1742.20|-2480.46|14.47', '-0.00|180.00|-89.99', '0|0'),
(1539, 1, 53, 19385, '1756.72|-2488.39|14.47', '0.00|-0.00|-179.99', '0|0'),
(1540, 1, 53, 19355, '1737.22|-2480.45|14.47', '-0.00|180.00|-89.99', '0|0'),
(1541, 1, 53, 19447, '1730.84|-2480.46|14.47', '-0.00|180.00|-89.99', '0|0'),
(1542, 1, 53, 19447, '1742.20|-2496.33|14.47', '-0.00|180.00|-89.99', '0|0'),
(1543, 1, 53, 19355, '1737.22|-2496.32|14.47', '-0.00|180.00|-89.99', '0|0'),
(1544, 1, 53, 19447, '1730.84|-2496.33|14.47', '-0.00|180.00|-89.99', '0|0'),
(1545, 1, 53, 19355, '1756.71|-2491.60|14.47', '0.00|-0.00|-179.99', '0|0'),
(1546, 1, 53, 19355, '1756.71|-2494.81|14.47', '0.00|-0.00|-179.99', '0|0'),
(1547, 1, 53, 19379, '1752.27|-2491.64|12.61', '0.00|90.00|-179.99', '0|0'),
(1548, 1, 53, 19379, '1741.76|-2491.64|12.61', '0.00|90.00|-179.99', '0|0'),
(1549, 1, 53, 19379, '1731.27|-2491.64|12.61', '0.00|90.00|-179.99', '0|0'),
(1550, 1, 53, 19447, '1726.11|-2485.37|14.47', '0.00|180.00|0.00', '0|0'),
(1551, 1, 53, 19447, '1726.10|-2491.53|14.44', '0.00|180.00|0.00', '0|0'),
(1552, 1, 53, 19379, '1751.58|-2485.18|16.31', '0.00|90.00|-179.99', '0|0'),
(1553, 1, 53, 19379, '1741.08|-2485.18|16.31', '0.00|90.00|-179.99', '0|0'),
(1554, 1, 53, 19379, '1730.58|-2485.18|16.31', '0.00|90.00|-179.99', '0|0'),
(1555, 1, 53, 19379, '1751.58|-2491.64|16.30', '0.00|90.00|-179.99', '0|0'),
(1556, 1, 54, 1502, '1756.84|-2503.64|12.71', '0.00|0.00|-90.60', '0|0'),
(1557, 1, 54, 19379, '1752.27|-2485.18|12.62', '0.00|90.00|-179.99', '0|0'),
(1558, 1, 54, 19447, '1751.83|-2480.46|14.47', '-0.00|180.00|-89.99', '0|0'),
(1559, 1, 54, 19355, '1756.71|-2481.97|14.47', '0.00|-0.00|-179.99', '0|0'),
(1560, 1, 54, 19355, '1756.71|-2485.18|14.47', '0.00|-0.00|-179.99', '0|0'),
(1561, 1, 54, 19447, '1742.20|-2480.46|14.47', '-0.00|180.00|-89.99', '0|0'),
(1562, 1, 54, 19385, '1756.72|-2488.39|14.47', '0.00|-0.00|-179.99', '0|0'),
(1563, 1, 54, 19355, '1737.22|-2480.45|14.47', '-0.00|180.00|-89.99', '0|0'),
(1564, 1, 54, 19447, '1730.84|-2480.46|14.47', '-0.00|180.00|-89.99', '0|0'),
(1565, 1, 54, 19447, '1742.20|-2496.33|14.47', '-0.00|180.00|-89.99', '0|0'),
(1566, 1, 54, 19355, '1737.22|-2496.32|14.47', '-0.00|180.00|-89.99', '0|0'),
(1567, 1, 54, 19447, '1730.84|-2496.33|14.47', '-0.00|180.00|-89.99', '0|0'),
(1568, 1, 54, 19355, '1756.71|-2491.60|14.47', '0.00|-0.00|-179.99', '0|0'),
(1569, 1, 54, 19355, '1756.71|-2494.81|14.47', '0.00|-0.00|-179.99', '0|0'),
(1570, 1, 54, 19379, '1752.27|-2491.64|12.61', '0.00|90.00|-179.99', '0|0'),
(1571, 1, 54, 19379, '1741.76|-2491.64|12.61', '0.00|90.00|-179.99', '0|0'),
(1572, 1, 54, 19379, '1731.27|-2491.64|12.61', '0.00|90.00|-179.99', '0|0'),
(1573, 1, 54, 19447, '1726.11|-2485.37|14.47', '0.00|180.00|0.00', '0|0'),
(1574, 1, 54, 19447, '1726.10|-2491.53|14.44', '0.00|180.00|0.00', '0|0'),
(1575, 1, 54, 19379, '1751.58|-2485.18|16.31', '0.00|90.00|-179.99', '0|0'),
(1576, 1, 54, 19379, '1741.08|-2485.18|16.31', '0.00|90.00|-179.99', '0|0'),
(1577, 1, 54, 19379, '1730.58|-2485.18|16.31', '0.00|90.00|-179.99', '0|0'),
(1578, 1, 54, 19379, '1751.58|-2491.64|16.30', '0.00|90.00|-179.99', '0|0'),
(1579, 1, 54, 19379, '1741.08|-2491.64|16.30', '0.00|90.00|-179.99', '0|0'),
(1580, 1, 54, 19379, '1730.58|-2491.64|16.30', '0.00|90.00|-179.99', '0|0'),
(1581, 1, 54, 19379, '1741.76|-2485.18|12.62', '0.00|90.00|-179.99', '0|0'),
(1582, 1, 54, 19379, '1731.27|-2485.18|12.62', '0.00|90.00|-179.99', '0|0'),
(1583, 1, 54, 19447, '1751.83|-2496.33|14.47', '-0.00|180.00|-89.99', '0|0'),
(1584, 1, 54, 19379, '1752.27|-2501.23|12.62', '0.00|90.00|-179.99', '0|0'),
(1585, 1, 54, 19447, '1751.83|-2496.51|14.47', '-0.00|180.00|-89.99', '0|0'),
(1586, 1, 54, 19355, '1756.71|-2498.01|14.47', '0.00|-0.00|-179.99', '0|0'),
(1587, 1, 54, 19355, '1756.71|-2501.22|14.47', '0.00|-0.00|-179.99', '0|0'),
(1588, 1, 54, 19447, '1742.20|-2496.51|14.47', '-0.00|180.00|-89.99', '0|0'),
(1589, 1, 54, 19385, '1756.72|-2504.43|14.47', '0.00|-0.00|-179.99', '0|0'),
(1590, 1, 54, 19355, '1737.22|-2496.50|14.47', '-0.00|180.00|-89.99', '0|0'),
(1591, 1, 54, 19447, '1730.84|-2496.51|14.47', '-0.00|180.00|-89.99', '0|0'),
(1592, 1, 54, 19447, '1742.20|-2512.38|14.47', '-0.00|180.00|-89.99', '0|0'),
(1593, 1, 54, 19355, '1737.22|-2512.37|14.47', '-0.00|180.00|-89.99', '0|0'),
(1594, 1, 54, 19447, '1730.84|-2512.38|14.47', '-0.00|180.00|-89.99', '0|0'),
(1595, 1, 54, 19355, '1756.71|-2507.65|14.47', '0.00|-0.00|-179.99', '0|0'),
(1596, 1, 54, 19355, '1756.71|-2510.86|14.47', '0.00|-0.00|-179.99', '0|0'),
(1597, 1, 54, 19379, '1752.27|-2507.69|12.61', '0.00|90.00|-179.99', '0|0'),
(1598, 1, 54, 19379, '1741.76|-2507.69|12.61', '0.00|90.00|-179.99', '0|0'),
(1599, 1, 54, 19379, '1731.27|-2507.69|12.61', '0.00|90.00|-179.99', '0|0'),
(1600, 1, 54, 19447, '1726.11|-2501.41|14.47', '0.00|180.00|0.00', '0|0'),
(1601, 1, 54, 19447, '1726.10|-2507.58|14.44', '0.00|180.00|0.00', '0|0'),
(1602, 1, 54, 19379, '1751.58|-2501.23|16.31', '0.00|90.00|-179.99', '0|0'),
(1603, 1, 54, 19379, '1741.08|-2501.23|16.31', '0.00|90.00|-179.99', '0|0'),
(1604, 1, 54, 19379, '1730.58|-2501.23|16.31', '0.00|90.00|-179.99', '0|0'),
(1605, 1, 54, 19379, '1751.58|-2507.69|16.30', '0.00|90.00|-179.99', '0|0'),
(1657, 1, 57, 1502, '1767.30|-2487.64|12.71', '0.00|-0.19|-90.19', '0|0'),
(1658, 1, 57, 19379, '1772.02|-2491.65|12.62', '0.00|90.00|0.00', '0|0'),
(1659, 1, 57, 19379, '1782.52|-2491.65|12.62', '0.00|90.00|0.00', '0|0'),
(1660, 1, 57, 19379, '1793.01|-2491.65|12.62', '0.00|90.00|0.00', '0|0'),
(1661, 1, 57, 19447, '1772.45|-2480.50|14.47', '-0.00|180.00|90.00', '0|0'),
(1662, 1, 57, 19447, '1772.45|-2496.37|14.47', '-0.00|180.00|90.00', '0|0'),
(1663, 1, 57, 19355, '1767.57|-2494.86|14.47', '0.00|-0.00|0.00', '0|0'),
(1664, 1, 57, 19355, '1767.57|-2491.65|14.47', '0.00|-0.00|0.00', '0|0'),
(1665, 1, 57, 19447, '1782.08|-2496.37|14.47', '-0.00|180.00|90.00', '0|0'),
(1666, 1, 57, 19385, '1767.55|-2488.44|14.47', '0.00|-0.00|0.00', '0|0'),
(1667, 1, 57, 19355, '1787.06|-2496.38|14.47', '-0.00|180.00|90.00', '0|0'),
(1668, 1, 57, 19447, '1793.44|-2496.37|14.47', '-0.00|180.00|90.00', '0|0'),
(1669, 1, 57, 19447, '1782.08|-2480.50|14.47', '-0.00|180.00|90.00', '0|0'),
(1670, 1, 57, 19355, '1787.06|-2480.51|14.47', '-0.00|180.00|90.00', '0|0'),
(1671, 1, 57, 19447, '1793.44|-2480.50|14.47', '-0.00|180.00|90.00', '0|0'),
(1672, 1, 57, 19355, '1767.57|-2485.23|14.47', '0.00|-0.00|0.00', '0|0'),
(1673, 1, 57, 19355, '1767.57|-2482.02|14.47', '0.00|-0.00|0.00', '0|0'),
(1674, 1, 57, 19379, '1772.02|-2485.19|12.61', '0.00|90.00|0.00', '0|0'),
(1675, 1, 57, 19379, '1782.52|-2485.19|12.61', '0.00|90.00|0.00', '0|0'),
(1676, 1, 57, 19379, '1793.01|-2485.19|12.61', '0.00|90.00|0.00', '0|0'),
(1677, 1, 57, 19447, '1798.17|-2491.46|14.45', '0.00|180.00|-179.99', '0|0'),
(1678, 1, 57, 19447, '1798.18|-2485.30|14.47', '0.00|180.00|-179.99', '0|0'),
(1679, 1, 57, 19379, '1772.70|-2491.65|16.31', '0.00|90.00|0.00', '0|0'),
(1680, 1, 57, 19379, '1783.20|-2491.65|16.31', '0.00|90.00|0.00', '0|0'),
(1681, 1, 57, 19379, '1793.70|-2491.65|16.31', '0.00|90.00|0.00', '0|0'),
(1682, 1, 57, 19379, '1772.70|-2485.19|16.30', '0.00|90.00|0.00', '0|0'),
(1683, 1, 57, 19379, '1783.20|-2485.19|16.30', '0.00|90.00|0.00', '0|0'),
(1684, 1, 57, 19379, '1793.70|-2485.19|16.30', '0.00|90.00|0.00', '0|0'),
(1685, 1, 58, 1502, '1756.97|-2503.63|12.72', '0.00|0.00|-91.69', '0|0'),
(1686, 1, 58, 19379, '1752.27|-2501.23|12.62', '0.00|90.00|-179.99', '0|0'),
(1687, 1, 58, 19447, '1751.83|-2496.51|14.47', '-0.00|180.00|-89.99', '0|0'),
(1688, 1, 58, 19355, '1756.71|-2498.01|14.47', '0.00|-0.00|-179.99', '0|0'),
(1689, 1, 58, 19355, '1756.71|-2501.22|14.47', '0.00|-0.00|-179.99', '0|0'),
(1690, 1, 58, 19447, '1742.20|-2496.51|14.47', '-0.00|180.00|-89.99', '0|0'),
(1691, 1, 58, 19385, '1756.72|-2504.43|14.47', '0.00|-0.00|-179.99', '0|0'),
(1692, 1, 58, 19355, '1737.22|-2496.50|14.47', '-0.00|180.00|-89.99', '0|0'),
(1693, 1, 58, 19447, '1730.84|-2496.51|14.47', '-0.00|180.00|-89.99', '0|0'),
(1694, 1, 58, 19447, '1742.20|-2512.38|14.47', '-0.00|180.00|-89.99', '0|0'),
(1695, 1, 58, 19355, '1737.22|-2512.37|14.47', '-0.00|180.00|-89.99', '0|0'),
(1696, 1, 58, 19447, '1730.84|-2512.38|14.47', '-0.00|180.00|-89.99', '0|0'),
(1697, 1, 58, 19355, '1756.71|-2507.65|14.47', '0.00|-0.00|-179.99', '0|0'),
(1698, 1, 58, 19355, '1756.71|-2510.86|14.47', '0.00|-0.00|-179.99', '0|0'),
(1699, 1, 58, 19379, '1752.27|-2507.69|12.61', '0.00|90.00|-179.99', '0|0'),
(1700, 1, 58, 19379, '1741.76|-2507.69|12.61', '0.00|90.00|-179.99', '0|0'),
(1701, 1, 58, 19379, '1731.27|-2507.69|12.61', '0.00|90.00|-179.99', '0|0'),
(1702, 1, 58, 19447, '1726.11|-2501.41|14.47', '0.00|180.00|0.00', '0|0'),
(1703, 1, 58, 19447, '1726.10|-2507.58|14.44', '0.00|180.00|0.00', '0|0'),
(1704, 1, 58, 19379, '1751.58|-2501.23|16.31', '0.00|90.00|-179.99', '0|0'),
(1705, 1, 58, 19379, '1741.08|-2501.23|16.31', '0.00|90.00|-179.99', '0|0'),
(1706, 1, 58, 19379, '1730.58|-2501.23|16.31', '0.00|90.00|-179.99', '0|0'),
(1707, 1, 58, 19379, '1751.58|-2507.69|16.30', '0.00|90.00|-179.99', '0|0'),
(1708, 1, 58, 19379, '1741.08|-2507.69|16.30', '0.00|90.00|-179.99', '0|0'),
(1709, 1, 58, 19379, '1730.58|-2507.69|16.30', '0.00|90.00|-179.99', '0|0'),
(1710, 1, 58, 19379, '1741.76|-2501.23|12.62', '0.00|90.00|-179.99', '0|0'),
(1711, 1, 58, 19379, '1731.27|-2501.23|12.62', '0.00|90.00|-179.99', '0|0'),
(1712, 1, 58, 19447, '1751.83|-2512.38|14.47', '-0.00|180.00|-89.99', '0|0'),
(1713, 1, 59, 1502, '1756.92|-2487.58|12.68', '0.00|0.00|-92.19', '0|0'),
(1714, 1, 59, 19379, '1752.27|-2485.18|12.62', '0.00|90.00|-179.99', '0|0'),
(1715, 1, 59, 19447, '1751.83|-2480.46|14.47', '-0.00|180.00|-89.99', '0|0'),
(1716, 1, 59, 19355, '1756.71|-2481.97|14.47', '0.00|-0.00|-179.99', '0|0'),
(1717, 1, 59, 19355, '1756.71|-2485.18|14.47', '0.00|-0.00|-179.99', '0|0'),
(1718, 1, 59, 19447, '1742.20|-2480.46|14.47', '-0.00|180.00|-89.99', '0|0'),
(1719, 1, 59, 19385, '1756.72|-2488.39|14.47', '0.00|-0.00|-179.99', '0|0'),
(1720, 1, 59, 19355, '1737.22|-2480.45|14.47', '-0.00|180.00|-89.99', '0|0'),
(1721, 1, 59, 19447, '1730.84|-2480.46|14.47', '-0.00|180.00|-89.99', '0|0'),
(1722, 1, 59, 19447, '1742.20|-2496.33|14.47', '-0.00|180.00|-89.99', '0|0'),
(1723, 1, 59, 19355, '1737.22|-2496.32|14.47', '-0.00|180.00|-89.99', '0|0'),
(1724, 1, 59, 19447, '1730.84|-2496.33|14.47', '-0.00|180.00|-89.99', '0|0'),
(1725, 1, 59, 19355, '1756.71|-2491.60|14.47', '0.00|-0.00|-179.99', '0|0'),
(1726, 1, 59, 19355, '1756.71|-2494.81|14.47', '0.00|-0.00|-179.99', '0|0'),
(1727, 1, 59, 19379, '1752.27|-2491.64|12.61', '0.00|90.00|-179.99', '0|0'),
(1728, 1, 59, 19379, '1741.76|-2491.64|12.61', '0.00|90.00|-179.99', '0|0'),
(1729, 1, 59, 19379, '1731.27|-2491.64|12.61', '0.00|90.00|-179.99', '0|0'),
(1730, 1, 59, 19447, '1726.11|-2485.37|14.47', '0.00|180.00|0.00', '0|0'),
(1731, 1, 59, 19447, '1726.10|-2491.53|14.44', '0.00|180.00|0.00', '0|0'),
(1732, 1, 59, 19379, '1751.58|-2485.18|16.31', '0.00|90.00|-179.99', '0|0'),
(1733, 1, 59, 19379, '1741.08|-2485.18|16.31', '0.00|90.00|-179.99', '0|0'),
(1734, 1, 59, 19379, '1730.58|-2485.18|16.31', '0.00|90.00|-179.99', '0|0'),
(1735, 1, 59, 19379, '1751.58|-2491.64|16.30', '0.00|90.00|-179.99', '0|0'),
(1736, 1, 59, 19379, '1741.08|-2491.64|16.30', '0.00|90.00|-179.99', '0|0'),
(1737, 1, 59, 19379, '1730.58|-2491.64|16.30', '0.00|90.00|-179.99', '0|0'),
(1738, 1, 59, 19379, '1741.76|-2485.18|12.62', '0.00|90.00|-179.99', '0|0'),
(1739, 1, 59, 19379, '1731.27|-2485.18|12.62', '0.00|90.00|-179.99', '0|0'),
(1740, 1, 59, 19447, '1751.83|-2496.33|14.47', '-0.00|180.00|-89.99', '0|0'),
(1741, 1, 60, 1502, '1756.92|-2489.13|18.87', '0.00|0.00|91.79', '0|0'),
(1742, 1, 61, 1502, '1756.92|-2503.62|18.89', '0.00|0.00|-90.49', '0|0'),
(1743, 1, 62, 1502, '1767.33|-2505.22|18.86', '0.00|0.00|88.40', '0|0'),
(1794, 1, 62, 19379, '1772.02|-2507.65|18.78', '0.00|90.00|0.00', '0|0'),
(1795, 1, 62, 19379, '1782.52|-2507.65|18.78', '0.00|90.00|0.00', '0|0'),
(1796, 1, 62, 19379, '1793.01|-2507.65|18.78', '0.00|90.00|0.00', '0|0'),
(1797, 1, 62, 19447, '1772.45|-2496.50|20.63', '-0.00|180.00|90.00', '0|0'),
(1798, 1, 62, 19447, '1772.45|-2512.37|20.63', '-0.00|180.00|90.00', '0|0'),
(1799, 1, 62, 19355, '1767.57|-2510.86|20.63', '0.00|-0.00|0.00', '0|0'),
(1800, 1, 62, 19355, '1767.57|-2507.65|20.63', '0.00|-0.00|0.00', '0|0'),
(1801, 1, 62, 19447, '1782.08|-2512.37|20.63', '-0.00|180.00|90.00', '0|0'),
(1802, 1, 62, 19385, '1767.55|-2504.44|20.63', '0.00|-0.00|0.00', '0|0'),
(1803, 1, 62, 19355, '1787.06|-2512.38|20.63', '-0.00|180.00|90.00', '0|0'),
(1804, 1, 62, 19447, '1793.44|-2512.37|20.63', '-0.00|180.00|90.00', '0|0'),
(1805, 1, 62, 19447, '1782.08|-2496.50|20.63', '-0.00|180.00|90.00', '0|0'),
(1806, 1, 62, 19355, '1787.06|-2496.51|20.63', '-0.00|180.00|90.00', '0|0'),
(1807, 1, 62, 19447, '1793.44|-2496.50|20.63', '-0.00|180.00|90.00', '0|0'),
(1808, 1, 62, 19355, '1767.57|-2501.23|20.63', '0.00|-0.00|0.00', '0|0'),
(1809, 1, 62, 19355, '1767.57|-2498.02|20.63', '0.00|-0.00|0.00', '0|0'),
(1810, 1, 62, 19379, '1772.02|-2501.18|18.77', '0.00|90.00|0.00', '0|0'),
(1811, 1, 62, 19379, '1782.52|-2501.18|18.77', '0.00|90.00|0.00', '0|0'),
(1812, 1, 62, 19379, '1793.01|-2501.18|18.77', '0.00|90.00|0.00', '0|0'),
(1813, 1, 62, 19447, '1798.17|-2507.46|20.60', '0.00|180.00|-179.99', '0|0'),
(1814, 1, 62, 19447, '1798.18|-2501.30|20.60', '0.00|180.00|-179.99', '0|0'),
(1815, 1, 62, 19379, '1772.70|-2507.65|22.47', '0.00|90.00|0.00', '0|0'),
(1816, 1, 62, 19379, '1783.20|-2507.65|22.47', '0.00|90.00|0.00', '0|0'),
(1817, 1, 62, 19379, '1793.70|-2507.65|22.47', '0.00|90.00|0.00', '0|0'),
(1818, 1, 62, 19379, '1772.70|-2501.18|22.46', '0.00|90.00|0.00', '0|0'),
(1819, 1, 62, 19379, '1783.20|-2501.18|22.46', '0.00|90.00|0.00', '0|0'),
(1820, 1, 62, 19379, '1793.70|-2501.18|22.46', '0.00|90.00|0.00', '0|0'),
(1821, 1, 64, 1502, '1767.45|-2489.19|18.91', '0.00|0.00|90.79', '0|0'),
(1822, 1, 64, 19379, '1772.02|-2491.65|18.78', '0.00|90.00|0.00', '0|0'),
(1823, 1, 64, 19379, '1782.52|-2491.65|18.78', '0.00|90.00|0.00', '0|0'),
(1824, 1, 64, 19379, '1793.01|-2491.65|18.78', '0.00|90.00|0.00', '0|0'),
(1825, 1, 64, 19447, '1772.45|-2480.50|20.63', '-0.00|180.00|90.00', '0|0'),
(1826, 1, 64, 19447, '1772.45|-2496.37|20.63', '-0.00|180.00|90.00', '0|0'),
(1827, 1, 64, 19355, '1767.57|-2494.86|20.63', '0.00|-0.00|0.00', '0|0'),
(1828, 1, 64, 19355, '1767.57|-2491.65|20.63', '0.00|-0.00|0.00', '0|0'),
(1829, 1, 64, 19447, '1782.08|-2496.37|20.63', '-0.00|180.00|90.00', '0|0'),
(1830, 1, 64, 19385, '1767.55|-2488.44|20.63', '0.00|-0.00|0.00', '0|0'),
(1831, 1, 64, 19355, '1787.06|-2496.38|20.63', '-0.00|180.00|90.00', '0|0'),
(1832, 1, 64, 19447, '1793.44|-2496.37|20.63', '-0.00|180.00|90.00', '0|0'),
(1833, 1, 64, 19447, '1782.08|-2480.50|20.63', '-0.00|180.00|90.00', '0|0'),
(1834, 1, 64, 19355, '1787.06|-2480.51|20.63', '-0.00|180.00|90.00', '0|0'),
(1835, 1, 64, 19447, '1793.44|-2480.50|20.63', '-0.00|180.00|90.00', '0|0'),
(1836, 1, 64, 19355, '1767.57|-2485.23|20.63', '0.00|-0.00|0.00', '0|0'),
(1837, 1, 64, 19355, '1767.57|-2482.02|20.63', '0.00|-0.00|0.00', '0|0'),
(1838, 1, 64, 19379, '1772.02|-2485.19|18.77', '0.00|90.00|0.00', '0|0'),
(1839, 1, 64, 19379, '1782.52|-2485.19|18.77', '0.00|90.00|0.00', '0|0'),
(1840, 1, 64, 19379, '1793.01|-2485.19|18.77', '0.00|90.00|0.00', '0|0'),
(1841, 1, 64, 19447, '1798.17|-2491.46|20.61', '0.00|180.00|-179.99', '0|0'),
(1842, 1, 64, 19447, '1798.18|-2485.30|20.60', '0.00|180.00|-179.99', '0|0'),
(1843, 1, 64, 19379, '1772.70|-2491.65|22.47', '0.00|90.00|0.00', '0|0'),
(1844, 1, 64, 19379, '1783.20|-2491.65|22.47', '0.00|90.00|0.00', '0|0'),
(1845, 1, 64, 19379, '1793.70|-2491.65|22.47', '0.00|90.00|0.00', '0|0'),
(1846, 1, 64, 19379, '1772.70|-2485.19|22.46', '0.00|90.00|0.00', '0|0'),
(1847, 1, 64, 19379, '1783.20|-2485.19|22.46', '0.00|90.00|0.00', '0|0'),
(1848, 1, 64, 19379, '1793.70|-2485.19|22.46', '0.00|90.00|0.00', '0|0'),
(1849, 1, 61, 19379, '1752.27|-2501.23|18.78', '0.00|90.00|-179.99', '0|0'),
(1850, 1, 61, 19447, '1751.83|-2496.51|20.63', '-0.00|180.00|-89.99', '0|0'),
(1851, 1, 61, 19355, '1756.71|-2498.01|20.63', '0.00|-0.00|-179.99', '0|0'),
(1852, 1, 61, 19355, '1756.71|-2501.22|20.63', '0.00|-0.00|-179.99', '0|0'),
(1853, 1, 61, 19447, '1742.20|-2496.51|20.63', '-0.00|180.00|-89.99', '0|0'),
(1854, 1, 61, 19385, '1756.72|-2504.43|20.63', '0.00|-0.00|-179.99', '0|0'),
(1855, 1, 61, 19355, '1737.22|-2496.50|20.63', '-0.00|180.00|-89.99', '0|0'),
(1856, 1, 61, 19447, '1730.84|-2496.51|20.63', '-0.00|180.00|-89.99', '0|0'),
(1857, 1, 61, 19447, '1742.20|-2512.38|20.63', '-0.00|180.00|-89.99', '0|0'),
(1858, 1, 61, 19355, '1737.22|-2512.37|20.63', '-0.00|180.00|-89.99', '0|0'),
(1859, 1, 61, 19447, '1730.84|-2512.38|20.63', '-0.00|180.00|-89.99', '0|0'),
(1860, 1, 61, 19355, '1756.71|-2507.65|20.63', '0.00|-0.00|-179.99', '0|0'),
(1861, 1, 61, 19355, '1756.71|-2510.86|20.63', '0.00|-0.00|-179.99', '0|0'),
(1862, 1, 61, 19379, '1752.27|-2507.69|18.77', '0.00|90.00|-179.99', '0|0'),
(1863, 1, 61, 19379, '1741.76|-2507.69|18.77', '0.00|90.00|-179.99', '0|0'),
(1864, 1, 61, 19379, '1731.27|-2507.69|18.77', '0.00|90.00|-179.99', '0|0'),
(1865, 1, 61, 19447, '1726.11|-2501.41|20.61', '0.00|180.00|0.00', '0|0'),
(1866, 1, 61, 19447, '1726.10|-2507.58|20.60', '0.00|180.00|0.00', '0|0'),
(1867, 1, 61, 19379, '1751.58|-2501.23|22.47', '0.00|90.00|-179.99', '0|0'),
(1868, 1, 61, 19379, '1741.08|-2501.23|22.47', '0.00|90.00|-179.99', '0|0'),
(1869, 1, 61, 19379, '1730.58|-2501.23|22.47', '0.00|90.00|-179.99', '0|0'),
(1870, 1, 61, 19379, '1751.58|-2507.69|22.46', '0.00|90.00|-179.99', '0|0'),
(1871, 1, 61, 19379, '1741.08|-2507.69|22.46', '0.00|90.00|-179.99', '0|0'),
(1872, 1, 61, 19379, '1730.58|-2507.69|22.46', '0.00|90.00|-179.99', '0|0'),
(1873, 1, 61, 19379, '1741.76|-2501.23|18.78', '0.00|90.00|-179.99', '0|0'),
(1874, 1, 61, 19379, '1731.27|-2501.23|18.78', '0.00|90.00|-179.99', '0|0'),
(1875, 1, 61, 19447, '1751.83|-2512.38|20.63', '-0.00|180.00|-89.99', '0|0'),
(1876, 1, 60, 19379, '1752.27|-2485.18|18.78', '0.00|90.00|-179.99', '0|0'),
(1877, 1, 60, 19447, '1751.83|-2480.46|20.63', '0.00|180.00|-89.99', '0|0'),
(1878, 1, 60, 19355, '1756.71|-2481.97|20.63', '0.00|-0.00|-179.99', '0|0'),
(1879, 1, 60, 19355, '1756.71|-2485.18|20.63', '0.00|-0.00|-179.99', '0|0'),
(1880, 1, 60, 19447, '1742.20|-2480.46|20.63', '0.00|180.00|-89.99', '0|0'),
(1881, 1, 60, 19385, '1756.72|-2488.39|20.63', '0.00|0.00|-179.99', '0|0'),
(1882, 1, 60, 19355, '1737.22|-2480.45|20.63', '0.00|180.00|-89.99', '0|0'),
(1883, 1, 60, 19447, '1730.84|-2480.46|20.63', '0.00|180.00|-89.99', '0|0'),
(1884, 1, 60, 19447, '1742.20|-2496.33|20.63', '-0.00|180.00|-89.99', '0|0'),
(1885, 1, 60, 19355, '1737.22|-2496.32|20.63', '-0.00|180.00|-89.99', '0|0'),
(1886, 1, 60, 19447, '1730.84|-2496.33|20.63', '-0.00|180.00|-89.99', '0|0'),
(1887, 1, 60, 19355, '1756.71|-2491.60|20.63', '0.00|-0.00|-179.99', '0|0'),
(1888, 1, 60, 19355, '1756.71|-2494.81|20.63', '0.00|-0.00|-179.99', '0|0'),
(1889, 1, 60, 19379, '1752.27|-2491.64|18.77', '0.00|90.00|-179.99', '0|0'),
(1890, 1, 60, 19379, '1741.76|-2491.64|18.77', '0.00|90.00|-179.99', '0|0'),
(1891, 1, 60, 19379, '1731.27|-2491.64|18.77', '0.00|90.00|-179.99', '0|0'),
(1892, 1, 60, 19447, '1726.11|-2485.37|20.61', '0.00|180.00|0.00', '0|0'),
(1893, 1, 60, 19447, '1726.10|-2491.53|20.60', '0.00|180.00|0.00', '0|0'),
(1894, 1, 60, 19379, '1751.58|-2485.18|22.47', '0.00|90.00|-179.99', '0|0'),
(1895, 1, 60, 19379, '1741.08|-2485.18|22.47', '0.00|90.00|-179.99', '0|0'),
(1896, 1, 60, 19379, '1730.58|-2485.18|22.47', '0.00|90.00|-179.99', '0|0'),
(1897, 1, 60, 19379, '1751.58|-2491.64|22.46', '0.00|90.00|-179.99', '0|0'),
(1898, 1, 60, 19379, '1741.08|-2491.64|22.46', '0.00|90.00|-179.99', '0|0'),
(1899, 1, 60, 19379, '1730.58|-2491.64|22.46', '0.00|90.00|-179.99', '0|0'),
(1900, 1, 60, 19379, '1741.76|-2485.18|18.78', '0.00|90.00|-179.99', '0|0'),
(1901, 1, 60, 19379, '1731.27|-2485.18|18.78', '0.00|90.00|-179.99', '0|0'),
(1902, 1, 60, 19447, '1751.83|-2496.33|20.63', '-0.00|180.00|-89.99', '0|0'),
(1903, 1, 65, 1502, '1767.32|-2505.27|25.06', '0.00|0.00|86.09', '0|0'),
(1904, 1, 66, 1502, '1767.54|-2489.20|25.09', '0.00|0.00|94.90', '0|0'),
(1905, 1, 67, 1502, '1756.95|-2503.65|25.05', '0.00|0.00|-90.80', '0|0'),
(1906, 1, 68, 1502, '1756.90|-2487.63|25.03', '0.00|0.00|-91.50', '0|0'),
(1907, 1, 65, 19379, '1772.02|-2507.65|24.98', '0.00|90.00|0.00', '0|0'),
(1908, 1, 65, 19379, '1782.52|-2507.65|24.98', '0.00|90.00|0.00', '0|0'),
(1909, 1, 65, 19379, '1793.01|-2507.65|24.98', '0.00|90.00|0.00', '0|0'),
(1910, 1, 65, 19447, '1772.45|-2496.50|26.83', '-0.00|180.00|90.00', '0|0'),
(1911, 1, 65, 19447, '1772.45|-2512.37|26.83', '-0.00|180.00|90.00', '0|0'),
(1912, 1, 65, 19355, '1767.57|-2510.86|26.83', '0.00|-0.00|0.00', '0|0'),
(1913, 1, 65, 19355, '1767.57|-2507.65|26.83', '0.00|-0.00|0.00', '0|0'),
(1914, 1, 65, 19447, '1782.08|-2512.37|26.83', '-0.00|180.00|90.00', '0|0'),
(1915, 1, 65, 19385, '1767.55|-2504.44|26.83', '0.00|-0.00|0.00', '0|0'),
(1916, 1, 65, 19355, '1787.06|-2512.38|26.83', '-0.00|180.00|90.00', '0|0'),
(1917, 1, 65, 19447, '1793.44|-2512.37|26.83', '-0.00|180.00|90.00', '0|0'),
(1918, 1, 65, 19447, '1782.08|-2496.50|26.83', '-0.00|180.00|90.00', '0|0'),
(1919, 1, 65, 19355, '1787.06|-2496.51|26.83', '-0.00|180.00|90.00', '0|0'),
(1920, 1, 65, 19447, '1793.44|-2496.50|26.83', '-0.00|180.00|90.00', '0|0'),
(1921, 1, 65, 19355, '1767.57|-2501.23|26.83', '0.00|-0.00|0.00', '0|0'),
(1922, 1, 65, 19355, '1767.57|-2498.02|26.83', '0.00|-0.00|0.00', '0|0'),
(1923, 1, 65, 19379, '1772.02|-2501.18|24.97', '0.00|90.00|0.00', '0|0'),
(1924, 1, 65, 19379, '1782.52|-2501.18|24.97', '0.00|90.00|0.00', '0|0'),
(1925, 1, 65, 19379, '1793.01|-2501.18|24.97', '0.00|90.00|0.00', '0|0'),
(1926, 1, 65, 19447, '1798.17|-2507.46|26.81', '0.00|180.00|-179.99', '0|0'),
(1927, 1, 65, 19447, '1798.18|-2501.30|26.80', '0.00|180.00|-179.99', '0|0'),
(1928, 1, 65, 19379, '1772.70|-2507.65|28.67', '0.00|90.00|0.00', '0|0'),
(1929, 1, 65, 19379, '1783.20|-2507.65|28.67', '0.00|90.00|0.00', '0|0'),
(1930, 1, 65, 19379, '1793.70|-2507.65|28.67', '0.00|90.00|0.00', '0|0'),
(1931, 1, 65, 19379, '1772.70|-2501.18|28.66', '0.00|90.00|0.00', '0|0'),
(1932, 1, 65, 19379, '1783.20|-2501.18|28.66', '0.00|90.00|0.00', '0|0'),
(1933, 1, 65, 19379, '1793.70|-2501.18|28.66', '0.00|90.00|0.00', '0|0'),
(1934, 1, 66, 19379, '1772.02|-2491.65|24.98', '0.00|90.00|0.00', '0|0'),
(1935, 1, 66, 19379, '1782.52|-2491.65|24.98', '0.00|90.00|0.00', '0|0'),
(1936, 1, 66, 19379, '1793.01|-2491.65|24.98', '0.00|90.00|0.00', '0|0'),
(1937, 1, 66, 19447, '1772.45|-2480.50|26.83', '-0.00|180.00|90.00', '0|0'),
(1938, 1, 66, 19447, '1772.45|-2496.37|26.83', '-0.00|180.00|90.00', '0|0'),
(1939, 1, 66, 19355, '1767.57|-2494.86|26.83', '0.00|-0.00|0.00', '0|0'),
(1940, 1, 66, 19355, '1767.57|-2491.65|26.83', '0.00|-0.00|0.00', '0|0'),
(1941, 1, 66, 19447, '1782.08|-2496.37|26.83', '-0.00|180.00|90.00', '0|0'),
(1942, 1, 66, 19385, '1767.55|-2488.44|26.83', '0.00|-0.00|0.00', '0|0'),
(1943, 1, 66, 19355, '1787.06|-2496.38|26.83', '-0.00|180.00|90.00', '0|0'),
(1944, 1, 66, 19447, '1793.44|-2496.37|26.83', '-0.00|180.00|90.00', '0|0'),
(1945, 1, 66, 19447, '1782.08|-2480.50|26.83', '-0.00|180.00|90.00', '0|0'),
(1946, 1, 66, 19355, '1787.06|-2480.51|26.83', '-0.00|180.00|90.00', '0|0'),
(1947, 1, 66, 19447, '1793.44|-2480.50|26.83', '-0.00|180.00|90.00', '0|0'),
(1948, 1, 66, 19355, '1767.57|-2485.23|26.83', '0.00|-0.00|0.00', '0|0'),
(1949, 1, 66, 19355, '1767.57|-2482.02|26.83', '0.00|-0.00|0.00', '0|0'),
(1950, 1, 66, 19379, '1772.02|-2485.19|24.97', '0.00|90.00|0.00', '0|0'),
(1951, 1, 66, 19379, '1782.52|-2485.19|24.97', '0.00|90.00|0.00', '0|0'),
(1952, 1, 66, 19379, '1793.01|-2485.19|24.97', '0.00|90.00|0.00', '0|0'),
(1953, 1, 66, 19447, '1798.17|-2491.46|26.82', '0.00|180.00|-179.99', '0|0'),
(1954, 1, 66, 19447, '1798.18|-2485.30|26.80', '0.00|180.00|-179.99', '0|0'),
(1955, 1, 66, 19379, '1772.70|-2491.65|28.67', '0.00|90.00|0.00', '0|0'),
(1956, 1, 66, 19379, '1783.20|-2491.65|28.67', '0.00|90.00|0.00', '0|0'),
(1957, 1, 66, 19379, '1793.70|-2491.65|28.67', '0.00|90.00|0.00', '0|0'),
(1958, 1, 66, 19379, '1772.70|-2485.19|28.66', '0.00|90.00|0.00', '0|0'),
(1959, 1, 66, 19379, '1783.20|-2485.19|28.66', '0.00|90.00|0.00', '0|0'),
(1960, 1, 66, 19379, '1793.70|-2485.19|28.66', '0.00|90.00|0.00', '0|0'),
(1961, 1, 67, 19379, '1752.27|-2501.23|24.98', '0.00|90.00|-179.99', '0|0'),
(1962, 1, 67, 19447, '1751.83|-2496.51|26.83', '0.00|180.00|-89.99', '0|0'),
(1963, 1, 67, 19355, '1756.71|-2498.01|26.83', '0.00|-0.00|-179.99', '0|0'),
(1964, 1, 67, 19355, '1756.71|-2501.22|26.83', '0.00|-0.00|-179.99', '0|0'),
(1965, 1, 67, 19447, '1742.20|-2496.51|26.83', '0.00|180.00|-89.99', '0|0'),
(1966, 1, 67, 19385, '1756.72|-2504.43|26.83', '0.00|0.00|-179.99', '0|0'),
(1967, 1, 67, 19355, '1737.22|-2496.50|26.83', '0.00|180.00|-89.99', '0|0'),
(1968, 1, 67, 19447, '1730.84|-2496.51|26.83', '0.00|180.00|-89.99', '0|0'),
(1969, 1, 67, 19447, '1742.20|-2512.38|26.83', '-0.00|180.00|-89.99', '0|0'),
(1970, 1, 67, 19355, '1737.22|-2512.37|26.83', '-0.00|180.00|-89.99', '0|0'),
(1971, 1, 67, 19447, '1730.84|-2512.38|26.83', '-0.00|180.00|-89.99', '0|0'),
(1972, 1, 67, 19355, '1756.71|-2507.65|26.83', '0.00|-0.00|-179.99', '0|0'),
(1973, 1, 67, 19355, '1756.71|-2510.86|26.83', '0.00|-0.00|-179.99', '0|0'),
(1974, 1, 67, 19379, '1752.27|-2507.69|24.97', '0.00|90.00|-179.99', '0|0'),
(1975, 1, 67, 19379, '1741.76|-2507.69|24.97', '0.00|90.00|-179.99', '0|0'),
(1976, 1, 67, 19379, '1731.27|-2507.69|24.97', '0.00|90.00|-179.99', '0|0'),
(1977, 1, 67, 19447, '1726.11|-2501.41|26.82', '0.00|180.00|0.00', '0|0'),
(1978, 1, 67, 19447, '1726.10|-2507.58|26.80', '0.00|180.00|0.00', '0|0'),
(1979, 1, 67, 19379, '1751.58|-2501.23|28.67', '0.00|90.00|-179.99', '0|0'),
(1980, 1, 67, 19379, '1741.08|-2501.23|28.67', '0.00|90.00|-179.99', '0|0'),
(1981, 1, 67, 19379, '1730.58|-2501.23|28.67', '0.00|90.00|-179.99', '0|0'),
(1982, 1, 67, 19379, '1751.58|-2507.69|28.66', '0.00|90.00|-179.99', '0|0'),
(1983, 1, 67, 19379, '1741.08|-2507.69|28.66', '0.00|90.00|-179.99', '0|0'),
(1984, 1, 67, 19379, '1730.58|-2507.69|28.66', '0.00|90.00|-179.99', '0|0'),
(1985, 1, 67, 19379, '1741.76|-2501.23|24.98', '0.00|90.00|-179.99', '0|0'),
(1986, 1, 67, 19379, '1731.27|-2501.23|24.98', '0.00|90.00|-179.99', '0|0'),
(1987, 1, 67, 19447, '1751.83|-2512.38|26.83', '-0.00|180.00|-89.99', '0|0'),
(1988, 1, 68, 19379, '1752.27|-2485.18|24.97', '0.00|90.00|-179.99', '0|0'),
(1989, 1, 68, 19447, '1751.83|-2480.46|26.82', '0.00|180.00|-89.99', '0|0'),
(1990, 1, 68, 19355, '1756.71|-2481.97|26.82', '0.00|0.00|-179.99', '0|0'),
(1991, 1, 68, 19355, '1756.71|-2485.18|26.82', '0.00|0.00|-179.99', '0|0'),
(1992, 1, 68, 19447, '1742.20|-2480.46|26.82', '0.00|180.00|-89.99', '0|0'),
(1993, 1, 68, 19385, '1756.72|-2488.39|26.82', '0.00|0.00|-179.99', '0|0'),
(1994, 1, 68, 19355, '1737.22|-2480.45|26.82', '0.00|180.00|-89.99', '0|0'),
(1995, 1, 68, 19447, '1730.84|-2480.46|26.82', '0.00|180.00|-89.99', '0|0'),
(1996, 1, 68, 19447, '1742.20|-2496.33|26.82', '-0.00|180.00|-89.99', '0|0'),
(1997, 1, 68, 19355, '1737.22|-2496.32|26.82', '-0.00|180.00|-89.99', '0|0'),
(1998, 1, 68, 19447, '1730.84|-2496.33|26.82', '-0.00|180.00|-89.99', '0|0'),
(1999, 1, 68, 19355, '1756.71|-2491.60|26.82', '0.00|-0.00|-179.99', '0|0'),
(2000, 1, 68, 19355, '1756.71|-2494.81|26.82', '0.00|-0.00|-179.99', '0|0'),
(2001, 1, 68, 19379, '1752.27|-2491.64|24.96', '0.00|90.00|-179.99', '0|0'),
(2002, 1, 68, 19379, '1741.76|-2491.64|24.96', '0.00|90.00|-179.99', '0|0'),
(2003, 1, 68, 19379, '1731.27|-2491.64|24.96', '0.00|90.00|-179.99', '0|0'),
(2004, 1, 68, 19447, '1726.11|-2485.37|26.81', '0.00|180.00|0.00', '0|0'),
(2005, 1, 68, 19447, '1726.10|-2491.53|26.79', '0.00|180.00|0.00', '0|0'),
(2006, 1, 68, 19379, '1751.58|-2485.18|28.66', '0.00|90.00|-179.99', '0|0'),
(2007, 1, 68, 19379, '1741.08|-2485.18|28.66', '0.00|90.00|-179.99', '0|0'),
(2008, 1, 68, 19379, '1730.58|-2485.18|28.66', '0.00|90.00|-179.99', '0|0'),
(2009, 1, 68, 19379, '1751.58|-2491.64|28.65', '0.00|90.00|-179.99', '0|0'),
(2010, 1, 68, 19379, '1741.08|-2491.64|28.65', '0.00|90.00|-179.99', '0|0'),
(2011, 1, 68, 19379, '1730.58|-2491.64|28.65', '0.00|90.00|-179.99', '0|0'),
(2012, 1, 68, 19379, '1741.76|-2485.18|24.97', '0.00|90.00|-179.99', '0|0'),
(2013, 1, 68, 19379, '1731.27|-2485.18|24.97', '0.00|90.00|-179.99', '0|0'),
(2014, 1, 68, 19447, '1751.83|-2496.33|26.82', '-0.00|180.00|-89.99', '0|0'),
(2015, 1, 69, 1502, '1767.31|-2505.21|31.23', '0.00|0.00|88.50', '0|0'),
(2016, 1, 70, 1502, '1767.43|-2489.17|31.27', '0.00|0.00|91.30', '0|0'),
(2017, 1, 71, 1502, '1756.86|-2487.60|31.25', '0.00|0.00|-90.50', '0|0'),
(2019, 1, 69, 19379, '1772.02|-2507.65|31.16', '0.00|90.00|0.00', '0|0'),
(2020, 1, 69, 19379, '1782.52|-2507.65|31.16', '0.00|90.00|0.00', '0|0'),
(2021, 1, 69, 19379, '1793.01|-2507.65|31.16', '0.00|90.00|0.00', '0|0'),
(2022, 1, 69, 19447, '1772.45|-2496.50|33.01', '-0.00|180.00|90.00', '0|0'),
(2023, 1, 69, 19447, '1772.45|-2512.37|33.01', '-0.00|180.00|90.00', '0|0'),
(2024, 1, 69, 19355, '1767.57|-2510.86|33.01', '0.00|-0.00|0.00', '0|0'),
(2025, 1, 69, 19355, '1767.57|-2507.65|33.01', '0.00|-0.00|0.00', '0|0'),
(2026, 1, 69, 19447, '1782.08|-2512.37|33.01', '-0.00|180.00|90.00', '0|0'),
(2027, 1, 69, 19385, '1767.55|-2504.44|33.01', '0.00|-0.00|0.00', '0|0'),
(2028, 1, 69, 19355, '1787.06|-2512.38|33.01', '-0.00|180.00|90.00', '0|0'),
(2029, 1, 69, 19447, '1793.44|-2512.37|33.01', '-0.00|180.00|90.00', '0|0'),
(2030, 1, 69, 19447, '1782.08|-2496.50|33.01', '-0.00|180.00|90.00', '0|0'),
(2031, 1, 69, 19355, '1787.06|-2496.51|33.01', '-0.00|180.00|90.00', '0|0'),
(2032, 1, 69, 19447, '1793.44|-2496.50|33.01', '-0.00|180.00|90.00', '0|0'),
(2033, 1, 69, 19355, '1767.57|-2501.23|33.01', '0.00|-0.00|0.00', '0|0'),
(2034, 1, 69, 19355, '1767.57|-2498.02|33.01', '0.00|-0.00|0.00', '0|0'),
(2035, 1, 69, 19379, '1772.02|-2501.18|31.15', '0.00|90.00|0.00', '0|0'),
(2036, 1, 69, 19379, '1782.52|-2501.18|31.15', '0.00|90.00|0.00', '0|0'),
(2037, 1, 69, 19379, '1793.01|-2501.18|31.15', '0.00|90.00|0.00', '0|0'),
(2038, 1, 69, 19447, '1798.17|-2507.46|32.99', '0.00|180.00|-179.99', '0|0'),
(2039, 1, 69, 19447, '1798.18|-2501.30|32.98', '0.00|180.00|-179.99', '0|0'),
(2040, 1, 69, 19379, '1772.70|-2507.65|34.85', '0.00|90.00|0.00', '0|0'),
(2041, 1, 69, 19379, '1783.20|-2507.65|34.85', '0.00|90.00|0.00', '0|0'),
(2042, 1, 69, 19379, '1793.70|-2507.65|34.85', '0.00|90.00|0.00', '0|0'),
(2043, 1, 69, 19379, '1772.70|-2501.18|34.84', '0.00|90.00|0.00', '0|0'),
(2044, 1, 69, 19379, '1783.20|-2501.18|34.84', '0.00|90.00|0.00', '0|0'),
(2045, 1, 69, 19379, '1793.70|-2501.18|34.84', '0.00|90.00|0.00', '0|0'),
(2046, 1, 70, 19379, '1772.02|-2491.65|31.15', '0.00|90.00|0.00', '0|0'),
(2047, 1, 70, 19379, '1782.52|-2491.65|31.15', '0.00|90.00|0.00', '0|0'),
(2048, 1, 70, 19379, '1793.01|-2491.65|31.15', '0.00|90.00|0.00', '0|0'),
(2049, 1, 70, 19447, '1772.45|-2480.50|33.00', '-0.00|180.00|90.00', '0|0'),
(2050, 1, 70, 19447, '1772.45|-2496.37|33.00', '-0.00|180.00|90.00', '0|0'),
(2051, 1, 70, 19355, '1767.57|-2494.86|33.00', '0.00|-0.00|0.00', '0|0'),
(2052, 1, 70, 19355, '1767.57|-2491.65|33.00', '0.00|-0.00|0.00', '0|0'),
(2053, 1, 70, 19447, '1782.08|-2496.37|33.00', '-0.00|180.00|90.00', '0|0'),
(2054, 1, 70, 19385, '1767.55|-2488.44|33.00', '0.00|-0.00|0.00', '0|0'),
(2055, 1, 70, 19355, '1787.06|-2496.38|33.00', '-0.00|180.00|90.00', '0|0'),
(2056, 1, 70, 19447, '1793.44|-2496.37|33.00', '-0.00|180.00|90.00', '0|0'),
(2057, 1, 70, 19447, '1782.08|-2480.50|33.00', '-0.00|180.00|90.00', '0|0'),
(2058, 1, 70, 19355, '1787.06|-2480.51|33.00', '-0.00|180.00|90.00', '0|0'),
(2059, 1, 70, 19447, '1793.44|-2480.50|33.00', '-0.00|180.00|90.00', '0|0'),
(2060, 1, 70, 19355, '1767.57|-2485.23|33.00', '0.00|-0.00|0.00', '0|0'),
(2061, 1, 70, 19355, '1767.57|-2482.02|33.00', '0.00|-0.00|0.00', '0|0'),
(2062, 1, 70, 19379, '1772.02|-2485.19|31.14', '0.00|90.00|0.00', '0|0'),
(2063, 1, 70, 19379, '1782.52|-2485.19|31.14', '0.00|90.00|0.00', '0|0'),
(2064, 1, 70, 19379, '1793.01|-2485.19|31.14', '0.00|90.00|0.00', '0|0'),
(2065, 1, 70, 19447, '1798.17|-2491.46|33.00', '0.00|180.00|-179.99', '0|0'),
(2066, 1, 70, 19447, '1798.18|-2485.30|32.97', '0.00|180.00|-179.99', '0|0'),
(2067, 1, 70, 19379, '1772.70|-2491.65|34.84', '0.00|90.00|0.00', '0|0'),
(2068, 1, 70, 19379, '1783.20|-2491.65|34.84', '0.00|90.00|0.00', '0|0'),
(2069, 1, 70, 19379, '1793.70|-2491.65|34.84', '0.00|90.00|0.00', '0|0'),
(2070, 1, 70, 19379, '1772.70|-2485.19|34.83', '0.00|90.00|0.00', '0|0'),
(2071, 1, 70, 19379, '1783.20|-2485.19|34.83', '0.00|90.00|0.00', '0|0'),
(2072, 1, 70, 19379, '1793.70|-2485.19|34.83', '0.00|90.00|0.00', '0|0'),
(2100, 1, 71, 19379, '1752.27|-2485.18|31.17', '0.00|90.00|-179.99', '0|0'),
(2101, 1, 71, 19447, '1751.83|-2480.46|33.02', '0.00|180.00|-89.99', '0|0'),
(2102, 1, 71, 19355, '1756.71|-2481.97|33.02', '0.00|0.00|-179.99', '0|0'),
(2103, 1, 71, 19355, '1756.71|-2485.18|33.02', '0.00|0.00|-179.99', '0|0'),
(2104, 1, 71, 19447, '1742.20|-2480.46|33.02', '0.00|180.00|-89.99', '0|0'),
(2105, 1, 71, 19385, '1756.72|-2488.39|33.02', '0.00|0.00|-179.99', '0|0'),
(2106, 1, 71, 19355, '1737.22|-2480.45|33.02', '0.00|180.00|-89.99', '0|0'),
(2107, 1, 71, 19447, '1730.84|-2480.46|33.02', '0.00|180.00|-89.99', '0|0'),
(2108, 1, 71, 19447, '1742.20|-2496.33|33.02', '-0.00|180.00|-89.99', '0|0'),
(2109, 1, 71, 19355, '1737.22|-2496.32|33.02', '-0.00|180.00|-89.99', '0|0'),
(2110, 1, 71, 19447, '1730.84|-2496.33|33.02', '-0.00|180.00|-89.99', '0|0'),
(2111, 1, 71, 19355, '1756.71|-2491.60|33.02', '0.00|0.00|-179.99', '0|0'),
(2112, 1, 71, 19355, '1756.71|-2494.81|33.02', '0.00|0.00|-179.99', '0|0'),
(2113, 1, 71, 19379, '1752.27|-2491.64|31.16', '0.00|90.00|-179.99', '0|0'),
(2114, 1, 71, 19379, '1741.76|-2491.64|31.16', '0.00|90.00|-179.99', '0|0'),
(2115, 1, 71, 19379, '1731.27|-2491.64|31.16', '0.00|90.00|-179.99', '0|0'),
(2116, 1, 71, 19447, '1726.11|-2485.37|32.99', '0.00|180.00|0.00', '0|0'),
(2117, 1, 71, 19447, '1726.10|-2491.53|32.99', '0.00|180.00|0.00', '0|0'),
(2118, 1, 71, 19379, '1751.58|-2485.18|34.86', '0.00|90.00|-179.99', '0|0'),
(2119, 1, 71, 19379, '1741.08|-2485.18|34.86', '0.00|90.00|-179.99', '0|0'),
(2120, 1, 71, 19379, '1730.58|-2485.18|34.86', '0.00|90.00|-179.99', '0|0'),
(2121, 1, 71, 19379, '1751.58|-2491.64|34.85', '0.00|90.00|-179.99', '0|0'),
(2122, 1, 71, 19379, '1741.08|-2491.64|34.85', '0.00|90.00|-179.99', '0|0'),
(2123, 1, 71, 19379, '1730.58|-2491.64|34.85', '0.00|90.00|-179.99', '0|0'),
(2124, 1, 71, 19379, '1741.76|-2485.18|31.17', '0.00|90.00|-179.99', '0|0'),
(2125, 1, 71, 19379, '1731.27|-2485.18|31.17', '0.00|90.00|-179.99', '0|0'),
(2126, 1, 71, 19447, '1751.83|-2496.33|33.02', '-0.00|180.00|-89.99', '0|0'),
(2141, 0, 59, 19385, '1748.88|-2489.16|14.20', '0.00|0.00|89.75', '0|0'),
(2142, 0, 59, 19428, '1751.25|-2489.15|14.20', '0.00|0.00|91.69', '0|0'),
(2143, 0, 59, 19428, '1746.54|-2489.21|14.20', '0.00|0.00|-86.04', '0|0'),
(2144, 1, 73, 1502, '1437.19|1563.81|15.75', '0.00|0.00|89.54', '0|0'),
(2226, 0, 59, 19428, '1752.08|-2488.36|14.20', '0.00|0.00|3.84', '0|0'),
(2231, 0, 59, 19428, '1752.62|-2486.77|13.70', '0.00|0.00|92.71', '0|0'),
(2232, 1, 84, 1502, '1432.06|1563.77|10.82', '0.00|0.00|0.00', '0|0'),
(2233, 1, 85, 1502, '1436.85|1563.86|10.95', '0.00|0.00|0.00', '0|0'),
(2234, 1, 86, 1502, '1432.42|1580.03|10.95', '0.00|0.00|0.00', '0|0'),
(2235, 1, 87, 1502, '1437.32|1580.01|10.82', '0.00|0.00|0.00', '0|0');

-- --------------------------------------------------------

--
-- Struktur dari tabel `flat_weapon`
--

CREATE TABLE `flat_weapon` (
  `id` int(10) UNSIGNED NOT NULL,
  `flatroomid` int(10) UNSIGNED NOT NULL,
  `weaponid` tinyint(3) UNSIGNED NOT NULL,
  `ammo` int(10) UNSIGNED NOT NULL,
  `durability` int(10) UNSIGNED NOT NULL,
  `typeammo` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `furnobject`
--

CREATE TABLE `furnobject` (
  `id` int(10) UNSIGNED NOT NULL,
  `model` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `name` varchar(32) DEFAULT NULL,
  `x` float DEFAULT NULL,
  `y` float DEFAULT NULL,
  `z` float DEFAULT NULL,
  `rx` float DEFAULT NULL,
  `ry` float DEFAULT NULL,
  `rz` float DEFAULT NULL,
  `price` int(10) UNSIGNED DEFAULT 0,
  `stock` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `storeid` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `materials` varchar(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `furnobject`
--

INSERT INTO `furnobject` (`id`, `model`, `name`, `x`, `y`, `z`, `rx`, `ry`, `rz`, `price`, `stock`, `storeid`, `materials`) VALUES
(48, 2205, '{0000FF}Meja Belajar', 1464.33, 1791.55, 9.836, 0, 0, 89, 100, 3, 4, '1339|1339|0|0|0|0|0|0|0|0|0|0|0|'),
(49, 1715, 'kursi bar', 1465.28, 1792.26, 9.875, 0, 0, -87.901, 1000, 5, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(54, 1797, 'Single Bed', 1467.28, 1783.54, 9.911, 0, 0.298, 89.9, 100, 10, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(118, 19787, 'Tv LED', 1484.54, 1777.87, 12.034, 0, 179.998, -90.597, 100, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(121, 1736, 'Banteng Merah', 1484.38, 1775.03, 12.364, 0, 0, -89.097, 95, 10, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(122, 1745, 'Double Bed 2', 1467.29, 1787.95, 9.854, 0, 0, 89.999, 100, 9, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(124, 2518, 'Wastafel', 1479.13, 1794.8, 10.116, 0, 0, -0.1, 100, 8, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(125, 2514, 'Closet', 1480.48, 1794.77, 9.885, 0, 0, -2.801, 100, 9, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(126, 2522, 'Bathub', 1482.77, 1794.84, 9.855, 0, 0, 179.901, 100, 8, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(127, 2066, 'Cabinet Book', 1463.93, 1789.99, 9.906, 0, 0, -88.499, 100, 7, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(142, 1661, 'Kipas Gantung', 1473.71, 1778.54, 13.055, 0, 0, 0, 90, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(143, 2002, 'Dispenser', 1477.63, 1767.23, 9.895, 0, 0, -179.7, 80, 7, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(144, 2627, 'Treadmill', 1475.53, 1794.22, 9.866, 0, 0, 0.7, 100, 8, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(145, 2629, 'Bench Press', 1470.59, 1794.67, 9.864, 0, 0, -0.1, 100, 8, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(146, 2254, 'MAP', 1484.46, 1776.24, 12.324, 0, 0, -90.499, 90, 8, 4, '110|0|0|0|0|0|0|0|0|0|0|0|0|0|0|'),
(147, 1829, 'Brankas uang', 1468.78, 1794.56, 10.376, 0, 0, 0, 100, 9, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(165, 2630, 'Sepeda Statis', 1472.81, 1794.58, 9.885, 0, 0, -178.9, 100, 9, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(166, 2069, 'Lampu Batang', 1464.67, 1780.12, 9.944, 0, 0, 0, 85, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(169, 2106, 'Lampu Belajar', 1478.45, 1767.12, 10.944, 0, 0, 0, 80, 9, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(189, 2517, 'Shower', 1483.85, 1793.76, 9.854, 0, 0, -0.199, 100, 8, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(215, 2820, 'Mangkuk Dan Gelas', 1473.83, 1775.94, 10.946, 0, 0, 0, 75, 9, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(571, 2575, '{8B4513}[SYN] Modern Bed Set', 1466.3, 1781.45, 10.295, 0, 0, 89.999, 150, 26, 1, '463|8704|0|0|0|0|0|0|0|0|0|0|0|0'),
(572, 1797, '{8B4513}[SYN] Roundless Bed', 1467.31, 1785.34, 9.895, 0, 0, 89.999, 125, 20, 1, '463|8702|8704|0|0|0|0|0|0|0|0|0|'),
(577, 2576, '{8B4513}[SYN] Darktone Cabinet', 1464.28, 1788.41, 9.906, 0, 0, 90, 125, 20, 1, '8704|8698|8698|0|0|0|0|0|0|0|0|0'),
(578, 2067, '{8B4513}[SYN] Light Wood Rack', 1464.3, 1792.43, 9.885, 0, 0, 90.097, 125, 20, 1, '229|455|455|455|455|455|0|0|0|0|'),
(579, 2108, '{8B4513}[SYN] Wood Stand Lamp', 1464.16, 1793.48, 9.916, 0, 0, 0, 125, 20, 1, '463|1067|1310|0|0|0|0|0|0|0|0|0|'),
(580, 2069, '{8B4513}[SYN] Wood Frame Lamp', 1464.17, 1794.4, 9.965, 0, 0, 0, 125, 20, 1, '463|1067|0|0|0|0|0|0|0|0|0|0|0|0'),
(581, 2815, '{8B4513}[SYN] Long Mirror', 1466.45, 1795.31, 10.93, -0.398, -89.999, 89.999, 125, 20, 1, '220|0|0|0|0|0|0|0|0|0|0|0|0|0|0|'),
(582, 11737, '{8B4513}[SYN] Square Mirror', 1467.19, 1795.31, 11.423, 0, -89.899, 89.999, 125, 20, 1, '220|5266|0|0|0|0|0|0|8273|0|42|0'),
(584, 1753, '{8B4513}[SYN] Long Soft Sofa', 1468.68, 1794.76, 9.895, 0, 0, 0, 150, 20, 1, '229|4118|4118|4118|4118|4118|0|0'),
(585, 1713, '{8B4513}[SYN] Satin Long Sofa', 1471.9, 1794.76, 9.895, 0, 0, 0, 125, 20, 1, '455|1067|463|0|0|0|0|0|0|0|0|0|0'),
(586, 1754, '{8B4513}[SYN] Single Soft Sofa', 1470.67, 1793.75, 9.895, 0, 0, -90, 125, 20, 1, '229|0|0|0|0|0|0|0|0|0|0|0|0|0|0|'),
(587, 2293, '{8B4513}[SYN] Unrest Soft Sofa', 1470.67, 1792.74, 9.895, 0, 0, 0, 125, 20, 1, '229|0|0|0|0|0|0|0|0|0|0|0|0|0|0|'),
(588, 1708, '{8B4513}[SYN] Single Satin Sofa', 1474.58, 1794, 9.885, 0, 0, -90.097, 125, 20, 1, '455|1067|463|0|0|0|0|0|0|0|0|0|0'),
(589, 2632, '{8B4513}[SYN] Marble Carpet', 1468.61, 1793.51, 9.895, 0, 0, 0, 125, 20, 1, '4670|4118|4118|4118|4118|4118|4|'),
(590, 2315, '{8B4513}[SYN] Grey Round Table', 1467.69, 1793.48, 9.946, 0, 0, 0, 125, 20, 1, '8704|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(591, 2631, '{8B4513}[SYN] Abstract Carpet', 1473.22, 1793.59, 9.885, 0, 0, 0, 125, 20, 1, '7034|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(592, 2311, '{8B4513}[SYN] Classic Table', 1471.95, 1793.48, 9.935, 0, 0, 0, 125, 20, 1, '1868|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(600, 2184, 'Meja Kerja', 1465.31, 1770.89, 9.906, 0, 0, 55.098, 110, 8, 4, '455|52|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(604, 19786, 'TV 45 INCH', 1484.59, 1779.96, 12.126, 0.097, -179.699, -89.999, 110, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(605, 19999, 'Kursi Kerja', 1464.85, 1772.44, 9.885, 0, 0, 51.199, 100, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(610, 14866, 'Double Bed', 1465.18, 1774.83, 10.496, 0, 0, 88.899, 100, 5, 4, '1328|463|0|287|287|455|455|0|0|0'),
(612, 2307, 'Vintage Cupbord', 1465.37, 1785.74, 9.906, 0, 0, 89.999, 100, 4, 4, '0|463|0|0|0|0|0|0|0|0|0|0|0|0|0|'),
(613, 2257, 'Picture', 1464.83, 1794.52, 10.845, -14.899, 0, 29.499, 90, 10, 4, '0|0|8357|0|0|0|0|0|0|0|0|0|0|0|0'),
(616, 2576, 'Cupboard White Set', 1484.01, 1785.07, 9.895, 0, 0, -89.499, 100, 5, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(618, 1788, 'Lgay DVD', 1484.19, 1780.47, 11.015, 0, 0, -90.399, 100, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(621, 1703, 'Family Sofa Vintage', 1473.37, 1786.38, 9.906, 0, 0, 0, 110, 3, 4, '0|1339|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(624, 19786, '{8B4513}[SYN] LCD TV 32 Inch', 1477.27, 1795.44, 12.036, 0, 0, 0, 150, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(625, 19787, '{8B4513}[SYN] LCD TV 24 Inch', 1479.89, 1795.37, 11.916, 0, 0, 0, 100, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(627, 2514, '{8B4513}[SYN] White Toilet', 1481.63, 1794.69, 9.895, 0, 0, 0, 100, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(628, 2516, '{8B4513}[SYN] White Bathtub', 1482.61, 1794.88, 9.916, 0, 0, 0, 150, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(629, 2517, '{8B4513}[SYN] White Shower', 1483.82, 1792.54, 9.965, 0, 0, 0, 150, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(630, 2523, '{8B4513}[SYN] Stand White Sink', 1484.07, 1792, 9.965, 0, 0, -91.195, 100, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(631, 2518, '{8B4513}[SYN] White Marble Sink', 1484.06, 1790.63, 10.196, 0, 0, -88.999, 100, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(633, 2332, '{8B4513}[SYN] Big White Safe', 1484.09, 1785.47, 10.354, 0, 0, -90.5, 100, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(634, 2229, '{8B4513}[SYN] \" I \" Speaker', 1479.11, 1795.42, 9.906, 0, 0, 4.8, 125, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(635, 19174, '{8B4513}[SYN] Big Map', 1484.48, 1783.19, 12.175, 0, 0, -89.999, 100, 20, 1, '110|0|0|0|0|0|0|0|0|0|0|0|0|0|0|'),
(636, 1808, '{8B4513}[SYN] Water Cooler', 1484.25, 1784.24, 9.916, 0, 0, -92.097, 130, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(638, 2269, '{8B4513}[SYN] Potrait 2', 1484.01, 1778.49, 11.765, 0, 0, -91.899, 100, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(639, 19173, '{8B4513}[SYN] Potrait 1', 1484.51, 1780.33, 12.104, 0, 0, -90.097, 100, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(641, 2820, '{8B4513}[SYN] Plate', 1482.48, 1767.27, 10.965, 0, 0, -45.395, 100, 20, 1, '463|0|0|0|0|0|0|0|0|0|0|0|0|0|0|'),
(644, 2030, '{8B4513}[SYN] Round Table', 1464.7, 1777.08, 10.305, 0, 0, 0, 80, 20, 1, '0|102|0|0|0|0|0|0|0|0|0|0|0|0|0|'),
(645, 2184, '{8B4513}[SYN] Desk', 1465.94, 1773.03, 9.916, 0, 0, 75.194, 200, 20, 1, '0|102|0|0|0|0|0|0|0|0|0|0|0|0|0|'),
(646, 19999, '{8B4513}[SYN] Office Chair', 1464.66, 1774.3, 9.895, 0, 0, 83.8, 100, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(647, 11706, '{8B4513}[SYN] Trash Bin', 1484.28, 1768.4, 9.885, 0, 0, 90.597, 100, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(648, 11707, '{8B4513}[SYN] Towel Hanging', 1483.08, 1795.24, 10.965, 0, 0, 0, 125, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(649, 2123, '{8B4513}[SYN] White Chair', 1464.83, 1776.16, 10.484, 0, 0, -95, 125, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(666, 1828, 'Tiger Coat', 1474.49, 1784.66, 9.906, 0, 0, 0, 100, 10, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(685, 2151, '{8B4513}[SYN] Kitchen 2', 1482.67, 1766.97, 9.906, 0, 0, 179.8, 125, 20, 1, '455|463|455|463|463|463|463|463|'),
(691, 2272, '{8B4513}[SYN] Potrait 7', 1483.99, 1773.1, 11.616, 0, 0, -89.799, 100, 20, 1, '463|528|0|0|0|0|0|0|0|0|0|0|0|0|'),
(692, 2263, '{8B4513}[SYN] Potrait 4', 1484.01, 1776.44, 11.746, 0, 0, -90.195, 100, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(693, 2284, '{8B4513}[SYN] Potrait 5', 1484, 1775.44, 11.685, 0, 0, -90, 100, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(709, 2160, '{8B4513}[SYN] Kitchen Faucet', 1481.29, 1766.97, 9.895, 0, 0, -179.899, 125, 20, 1, '463|463|463|455|455|455|455|0|0|'),
(724, 2135, '{8B4513}[SYN] Kitchen Stove', 1479.94, 1767.16, 9.786, 0, 0, 180, 125, 20, 1, '97|463|455|463|463|463|0|0|0|0|0'),
(730, 2147, '{8B4513}[SYN] Fridge', 1478.93, 1767.17, 9.776, 0, 0, 179.5, 150, 20, 1, '1052|5708|5708|8273|138|10|10|1|'),
(750, 2149, '{8B4513}[SYN] Microwave', 1483.91, 1769.98, 11.126, 0, 0, -91.5, 125, 20, 1, '5708|5708|5708|5708|5708|5708|5|'),
(763, 2230, '{8B4513}[SYN] Air Conditioner', 1463.63, 1783.56, 12.715, 1.7, -90.097, 89.8, 200, 20, 1, '995|455|463|631|631|455|268|268|'),
(824, 2357, '{8B4513}[SYN] Long Marble Table', 1476.29, 1781.98, 10.345, 0, 0, 92.399, 125, 21, 1, '1339|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(848, 1828, '{8B4513}[SYN] Tiger Skin', 1465.98, 1779.42, 9.895, 0, 0, 0, 125, 20, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(930, 1742, 'Wine rak', 1476.99, 1766.51, 10.906, 0, 0, 179.8, 200, 30, 1, '2709|2709|335|0|0|0|0|0|0|0|0|0|'),
(943, 2566, 'Kasur Serba Guna', 1466.63, 1779.53, 10.465, 0, 0, 88.698, 120, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(957, 2140, 'kithcenset 5', 1479.38, 1767.16, 9.854, 0, 0, 179.5, 100, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(958, 2138, 'kithcenset 6', 1481.36, 1767.22, 9.906, 0, 0, 178.899, 100, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(960, 2139, 'kithcenset 7', 1478.39, 1767.18, 9.852, 0, 0.097, -179.399, 90, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(961, 1706, 'Black Kursi Premium', 1474.93, 1782.99, 9.965, 0, 0, -179.6, 110, 3, 4, '0|0|8693|0|0|0|0|0|0|0|0|0|0|0|0'),
(962, 1704, 'Kursi Kecil Premium', 1476.64, 1783.49, 9.786, 0, 0, -151.899, 100, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(963, 1705, 'Unnamed', 1472.94, 1783.07, 9.906, 0, 0, 145, 100, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(965, 2109, 'meja bundar premium', 1474.33, 1784.76, 10.116, 0, 0, 0, 100, 3, 4, '1339|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(969, 2135, 'kithcenset 1', 1480.37, 1767.21, 9.876, 0, 0, 178.6, 100, 3, 4, '96|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(970, 2136, 'kithcenset 2', 1483.34, 1767.12, 9.895, 0, 0, 178.298, 100, 3, 4, '1339|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(973, 2108, 'lampu tiyang kecil', 1464.13, 1790.7, 9.876, 0, 0, 0, 80, 4, 4, '463|0|0|0|0|0|0|0|0|0|0|0|0|0|0|'),
(975, 2229, 'speaker', 1484.44, 1781.08, 10.946, 0, 0, -87.299, 100, 3, 4, '1339|287|0|0|0|0|0|0|0|0|0|0|0|0'),
(977, 2573, 'lemari dan meja', 1464.18, 1776.05, 9.776, 0, 0, 90.9, 120, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(978, 2632, 'karpet permadani motif', 1474.66, 1779.28, 9.906, 0, 0, 0, 100, 3, 4, '785|0|0|0|0|0|0|0|0|0|0|0|0|0|0|'),
(979, 11707, 'handuk', 1479.72, 1795.27, 11.956, 0, 0, 0, 85, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(980, 19173, 'lukisan pemandangan', 1484.51, 1773.49, 12.366, 0, 0, 89.699, 85, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(981, 2313, 'meja tv', 1475.07, 1777.27, 9.916, 0, 0, -179.899, 100, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(990, 2032, 'meja makan', 1473.92, 1775.1, 9.866, 0, 0, 0, 110, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(992, 2123, 'kursi', 1474.28, 1774.36, 10.476, 0, 0, -85.899, 100, 3, 4, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(993, 2827, 'Komik Doujin', 1484.01, 1781.04, 10.986, 0, 0, 0, 1500, 5, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(994, 2226, 'BoomBox', 1484.07, 1780.17, 10.916, 0.298, 0, -108.399, 3000, 5, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(995, 2114, 'Bola Basket', 1484.08, 1779.14, 11.076, 0, 0, 0, 1500, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(996, 2812, 'Piring&Gelas', 1472.87, 1778.97, 10.774, 0, 0, 82.297, 1700, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(997, 1828, 'Kulit Macan', 1471.96, 1772.3, 9.935, 0, 0, 0, 2000, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(998, 1481, 'BBQ Toast', 1484.02, 1791.81, 10.475, 0, 0, -90.401, 130, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1000, 2135, 'Kitchen Set 1', 1478.99, 1794.81, 9.776, 0, 0, 0, 130, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1001, 2136, 'Kitchen Set 2', 1476.97, 1794.81, 9.765, 0, 0, 0, 130, 6, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1002, 14720, 'Kitchen Set Besar', 1484, 1793.83, 9.876, 0, 0, -179, 150, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1006, 11706, 'Tempat Sampah', 1484.1, 1790.9, 9.869, 0, -2.099, -90.499, 100, 4, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1007, 2002, 'Dispenser', 1483.75, 1790.2, 9.806, 0, 0, -88.399, 120, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1008, 2828, 'Foto Kenangan', 1484.15, 1778.3, 10.946, 0, 0, 84.499, 100, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1009, 2566, 'Bed Set 1', 1464.19, 1792.8, 10.466, 0, 0, 0, 140, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1010, 2298, 'Bed Set 2', 1468.23, 1791.35, 9.886, 0, 0, 0, 140, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1012, 1797, 'Bed Set 3', 1472.02, 1791.83, 9.896, 0, 0, 0, 140, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1013, 2106, 'Lampu Tidur', 1468.12, 1795.1, 10.406, 0, 0, 0, 100, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1014, 2069, 'Lampu Panjang', 1467.62, 1793.37, 10.016, 0, 0, 0, 100, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1015, 2257, 'Picture 1', 1465.73, 1795.29, 12.165, 0, 48.999, 0, 110, 5, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1016, 2522, 'BathTub', 1464.38, 1784.36, 9.876, 0, 0, -91, 130, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1018, 2517, 'Shower', 1465.33, 1785.77, 9.936, 0, 0, 88.399, 130, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1020, 2514, 'Toilet', 1464.65, 1787.2, 9.896, 0, 0, 91.8, 110, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1021, 2518, 'Wastafel', 1464.25, 1787.62, 9.943, 0, -2.399, 85.199, 110, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1022, 11707, 'Handuk', 1463.86, 1788.98, 10.906, 0, 0, 90.2, 120, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1023, 2066, 'Lemari Baju', 1471.12, 1793.54, 9.886, 0, 0, 0, 120, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1024, 2025, 'Lemari Kayu', 1474.65, 1794.75, 10.006, 0, 0, 0, 130, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1025, 2526, 'Bathub 2', 1465.49, 1790.11, 10.046, 0, 0, 178.8, 130, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1026, 2184, 'Meja Kerja', 1466.08, 1778.44, 9.886, 0, 0, 88.199, 120, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1027, 19999, 'Kursi Kerja', 1464.36, 1779.44, 9.916, 0, 0, 90.299, 110, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1028, 2190, 'Computer', 1466.17, 1779.27, 10.616, 0, 0, -95.199, 110, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1029, 2255, 'Picture 2', 1484.02, 1780.34, 12.016, 0, 0, -91.7, 120, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1030, 19174, 'Picture 3', 1484.51, 1778.46, 12.216, 0, 0, -90, 120, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1031, 19173, 'Picture 4', 1484.42, 1775.99, 12.106, 0, 0, -90.3, 120, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1032, 19786, 'TV 18\"Inch', 1463.82, 1779.37, 12.385, 0, 0, 91.999, 5000, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1033, 19787, 'TV 12\"Inch', 1463.81, 1775.65, 12.366, 0, 0, 88.299, 100, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1034, 2229, 'Speaker 1', 1463.77, 1777.78, 9.896, 0, 0, 93.399, 110, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1035, 2230, 'Speaker 2', 1463.77, 1776.56, 9.936, 0, 0, 90.099, 110, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1037, 1724, 'Small Sofa Modern', 1473.96, 1786.17, 9.836, 0, 0, 0.899, 120, 6, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1039, 1703, 'Sofa Modern', 1475.38, 1783.39, 9.866, 0, 0, -179.5, 130, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1040, 2311, 'Tabble Modern', 1473.66, 1784.94, 9.866, 0, 0, 0, 124, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1041, 1736, 'Moose Head', 1470.65, 1768.5, 11.316, -89.999, 0, 179.2, 100, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1056, 2819, 'Tumpukan Baju', 1473.49, 1775.66, 11.546, 0, 0, -0.799, 120, 3, 6, '4220|455|4220|4220|0|0|0|0|0|0|0'),
(1057, 11737, 'Keset', 1464.77, 1768.27, 9.906, 0, 0, -90.9, 120, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1059, 2818, 'Karpet Kotak\"', 1464.91, 1774.73, 9.926, 0, 0, 1.7, 120, 4, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1060, 2833, 'Sajadah', 1464.98, 1772.88, 9.926, 0, 0, 0, 120, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1063, 2819, 'Tumpukan celana', 1474.5, 1775.6, 11.536, 0, 0, 0, 120, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1064, 2357, 'Long Table', 1474.37, 1779.01, 10.326, 0, 0, 0, 130, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1065, 2120, 'Kursi makan', 1474.44, 1777.86, 10.446, 0, 0, -85.299, 110, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1066, 2028, 'PlayStation', 1465.77, 1778.56, 10.726, 0, 0, -98.4, 120, 3, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1071, 19174, 'papan', 1470.68, 1771.83, 10.906, 0, 0, 0, 5000, 0, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1072, 19174, 'Unnamed', 1470.68, 1771.83, 10.906, 0, 0, 0, 0, 0, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1073, 19174, 'Unnamed', 1472.19, 1771.65, 10.906, 0, 0, 0, 0, 0, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1074, 19174, 'Unnamed', 1481.01, 1767.97, 10.906, 0, 0, 0, 0, 0, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1075, 19174, 'Unnamed', 1481.21, 1768.03, 10.906, 0, 0, 0, 0, 0, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1076, 19174, 'papan', 1481.24, 1768.71, 10.906, 0, 0, 0, 0, 0, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1077, 19174, 'Unnamed', 1481.56, 1768.32, 10.906, 0, 0, 0, 0, 0, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1078, 19174, 'Unnamed', 1483.31, 1778.95, 10.906, 0, 0, 0, 0, 0, 6, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1082, 2103, 'RADIO', 1474.61, 1787.35, 11.546, 0, 0, 0, 1000, 10, 1, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1089, 2573, 'Gatau', 1468.69, 1772.04, 9.856, 0, 0, 0, 10000, 2, 7, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1090, 19787, 'Unnamed', 1463.78, 1781.76, 11.316, 0, 0, 89.886, 11100, 0, 7, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1091, 2116, 'Unnamed', 1464.38, 1781.28, 9.886, 0, 0, 90.791, 11100, 1, 7, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'),
(1093, 1768, 'Unnamed', 1465.59, 1783, 9.816, 0, 0, -89.597, 11100, 3, 7, '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0');

-- --------------------------------------------------------

--
-- Struktur dari tabel `furnstore`
--

CREATE TABLE `furnstore` (
  `id` int(10) UNSIGNED NOT NULL,
  `ownername` varchar(24) DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  `x` float DEFAULT NULL,
  `y` float DEFAULT NULL,
  `z` float DEFAULT NULL,
  `i_x` float DEFAULT NULL,
  `i_y` float DEFAULT NULL,
  `i_z` float DEFAULT NULL,
  `owner` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `price` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `vault` int(11) NOT NULL DEFAULT 0,
  `employe1` tinyint(4) DEFAULT NULL,
  `employe2` tinyint(4) DEFAULT NULL,
  `employe3` tinyint(4) DEFAULT NULL,
  `seal` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `furnstore`
--

INSERT INTO `furnstore` (`id`, `ownername`, `name`, `x`, `y`, `z`, `i_x`, `i_y`, `i_z`, `owner`, `price`, `vault`, `employe1`, `employe2`, `employe3`, `seal`) VALUES
(1, 'Rudi_Salam', '{8B4513}SYNTAGE Furniture', 1022.5, -1418, 13.5, 1464.3, 1768, 10.8, 3, 6500000, 2100, 0, 0, 0, 0),
(4, 'Octo_Bastiand', '[Royall King]World Of Furniture', 776.2, -1036.3, 24.2, 1464.3, 1768, 10.8, 4712, 250000, 6564, 127, 0, 0, 1),
(6, 'Dalbert_Jackson', 'Furniture store', 2351.3, -1412, 23.7, 1464.3, 1768, 10.8, 312, 500000, 5276, 0, 0, 0, 0),
(7, 'Kayvon Poole', '{424ef5}Hoxton Warehouse Furnis', 2049.6, -1802.5, 14.8, 1464.3, 1768, 10.8, 6, 6000000, 10000, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `gates`
--

CREATE TABLE `gates` (
  `ID` int(11) NOT NULL,
  `model` int(11) NOT NULL DEFAULT 0,
  `password` varchar(36) NOT NULL DEFAULT '',
  `admin` tinyint(4) NOT NULL DEFAULT 0,
  `vip` tinyint(4) NOT NULL DEFAULT 0,
  `faction` tinyint(4) NOT NULL DEFAULT 0,
  `family` int(11) NOT NULL DEFAULT -1,
  `speed` float NOT NULL DEFAULT 2,
  `cX` float NOT NULL DEFAULT 0,
  `cY` float NOT NULL DEFAULT 0,
  `cZ` float NOT NULL DEFAULT 0,
  `cRX` float NOT NULL DEFAULT 0,
  `cRY` float NOT NULL DEFAULT 0,
  `cRZ` float NOT NULL DEFAULT 0,
  `oX` float NOT NULL DEFAULT 0,
  `oY` float NOT NULL DEFAULT 0,
  `oZ` float NOT NULL DEFAULT 0,
  `oRX` float NOT NULL DEFAULT 0,
  `oRY` float NOT NULL DEFAULT 0,
  `oRZ` float NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `gates`
--

INSERT INTO `gates` (`ID`, `model`, `password`, `admin`, `vip`, `faction`, `family`, `speed`, `cX`, `cY`, `cZ`, `cRX`, `cRY`, `cRZ`, `oX`, `oY`, `oZ`, `oRX`, `oRY`, `oRZ`) VALUES
(1, 986, '', 0, 0, 4, -1, 2, 777.918, -1385.11, 13.6232, 0, 0, 0, 769.928, -1385.11, 13.6232, 0, 0, 0),
(2, 986, '', 0, 0, 3, -1, 2, 1147.43, -1290.87, 13.6388, 0, 0, 1.1, 1153.97, -1290.74, 13.6388, 0, 0, 1.1),
(4, 968, '', 0, 0, 0, -1, 2, -1701.43, 687.603, 24.7006, -2.4, -90.6, 90, -1701.43, 687.603, 24.7006, 0, 0, 91.6),
(7, 986, '', 0, 0, 1, -1, 2, 1588.66, -1637.79, 13.3828, 0, 0, 179.7, 1596.41, -1637.83, 13.3828, 0, 0, 179.7),
(8, 1498, '', 0, 0, 0, -1, 2, 1556.47, -1684.54, 6.21875, 0, 0, 0, 1556.47, -1684.54, 6.21875, 0, 0, 0),
(9, 19912, '', 0, 0, 0, -1, 2, 973.011, -1097.34, 21.7138, 0, 0, 89.5, 972.92, -1107.8, 21.7138, 0, 0, 89.5),
(10, 980, 'akukaya123', 0, 0, 0, -1, 2, 940.797, -1012.63, 34.4501, 0, 0, 0, 930.156, -1012.63, 34.3602, 0, 0, 0),
(11, 980, 'gabagtha', 0, 0, 0, -1, 2, 322.447, -1187.38, 78.0456, 0, -0.9, 38.6, 322.515, -1187.33, 72.4563, 0, -0.9, 38.6),
(12, 975, '', 0, 0, 0, -1, 2, 1071.66, -1885.54, 13.5469, 0, 0, 90.5, 1071.66, -1885.54, 10.9469, 0, 0, 90.5),
(16, 8313, 'barakazee', 0, 0, 0, -1, 2, -75.6251, -326.788, 5.42856, 0, 0, 16.6, -75.6251, -326.788, -0.75144, 0, 0, 16.6),
(17, 8313, 'barakazer', 0, 0, 0, -1, 2, -75.6087, -377.55, 7.43856, 0, 0, 16.7, -75.669, -377.349, -0.541438, 0, 0, 16.7),
(19, 2933, '', 0, 0, 0, -1, 2, 1761.57, -1692.73, 13.9448, 0, 0, -90, 1761.57, -1692.73, 10.6748, 0, 0, -90),
(20, 19913, '', 0, 0, 0, 0, 2, 1761.82, 2723.85, 10.8359, 0, 0, -0.000001, 1761.82, 2723.85, 4.40593, 0, 0, -0.000001),
(21, 19870, '', 0, 0, 0, 0, 2, 1786.19, 2723.37, 10.8359, 0, 0, 0, 1789.66, 2723.37, 10.8359, 0, 0, 0),
(22, 975, '', 0, 0, 0, 0, 2, 1811.83, 2723.11, 10.8359, 0, 0, 0, 1811.83, 2723.11, 8.27592, 0, 0, 0),
(23, 980, '', 0, 0, 0, 1, 2, -2126.42, -80.7974, 37.0403, 0, 0, 0, -2116.36, -80.7974, 37.0403, 0, 0, 0),
(5, 975, '', 0, 0, 0, -1, 2, 1246.95, -767.496, 92.5546, 0, 0, 0, 1254.84, -767.496, 92.5546, 0, 0, 0),
(26, 19870, '', 5, 0, 0, -1, 2, 1239.39, -767.317, 92.0556, 0, 0, 0, 1239.39, -767.317, 92.0556, 0, 0, 0),
(27, 976, '', 6, 0, 0, -1, 2, 245.502, 72.8962, 1002.27, 0, 0, 0, 245.502, 72.8962, 1002.27, 0, 0, 0),
(29, 975, '', 0, 0, 0, -1, 2, 2027.09, -1287.11, 21.3467, 0, 0, 0.1, 2027.09, -1287.13, 18.1167, 0, 0, -0.7),
(30, 975, '', 0, 0, 0, -1, 2, 2455.32, -1981.92, 13.204, 0, 0, 0, 2460.11, -1981.92, 13.204, 0, 0, 0),
(3, 1, 'gabagtha', 0, 0, 0, -1, 5, 265.796, -1228.98, 74.7816, 0, 0, 30, 265.796, -1227.88, 69.0817, 0, 0, 30);

-- --------------------------------------------------------

--
-- Struktur dari tabel `gstations`
--

CREATE TABLE `gstations` (
  `id` int(11) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 10000,
  `posx` float DEFAULT 0,
  `posy` float DEFAULT 0,
  `posz` float DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `gstations`
--

INSERT INTO `gstations` (`id`, `stock`, `posx`, `posy`, `posz`) VALUES
(1, 9950, 1003.61, -934.421, 42.1797),
(4, 2000, 654.217, -570.157, 16.3359),
(8, 3340, -93.2886, -1175.34, 1.95626),
(6, 2000, 1938.66, -1776.4, 13.3828),
(7, 100, 1944.68, -1776.04, 13.3828),
(2, 1100, -88.2651, -1163.8, 1.955),
(9, 500, 653.517, -559.83, 16.3359),
(3, 1500, 658.186, -559.809, 16.3359),
(5, 500, 658.022, -569.972, 16.3359);

-- --------------------------------------------------------

--
-- Struktur dari tabel `historycall`
--

CREATE TABLE `historycall` (
  `id` int(11) NOT NULL,
  `nomorhp` int(11) NOT NULL,
  `receiver` varchar(32) NOT NULL,
  `call_time` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `houses`
--

CREATE TABLE `houses` (
  `ID` int(11) NOT NULL,
  `owner` varchar(50) NOT NULL DEFAULT '-',
  `ownerid` int(11) NOT NULL DEFAULT 0,
  `address` varchar(50) DEFAULT 'None',
  `price` int(11) NOT NULL DEFAULT 500000,
  `type` int(11) NOT NULL DEFAULT 1,
  `locked` int(11) NOT NULL DEFAULT 1,
  `money` int(11) NOT NULL DEFAULT 0,
  `redmoney` int(11) NOT NULL DEFAULT 0,
  `houseint` int(11) NOT NULL DEFAULT 0,
  `extposx` float NOT NULL DEFAULT 0,
  `extposy` float NOT NULL DEFAULT 0,
  `extposz` float NOT NULL DEFAULT 0,
  `extposa` float NOT NULL DEFAULT 0,
  `intposx` float NOT NULL DEFAULT 0,
  `intposy` float NOT NULL DEFAULT 0,
  `intposz` float NOT NULL DEFAULT 0,
  `intposa` float NOT NULL DEFAULT 0,
  `visit` bigint(20) DEFAULT 0,
  `snack` int(11) NOT NULL DEFAULT 0,
  `sprunk` int(11) NOT NULL DEFAULT 0,
  `medicine` int(11) NOT NULL DEFAULT 0,
  `medkit` int(11) NOT NULL DEFAULT 0,
  `bandage` int(11) NOT NULL DEFAULT 0,
  `seed` int(11) NOT NULL DEFAULT 0,
  `material` int(11) NOT NULL DEFAULT 0,
  `marijuana` int(11) NOT NULL DEFAULT 0,
  `component` int(11) NOT NULL DEFAULT 0,
  `houseWeapon1` int(11) DEFAULT 0,
  `houseAmmo1` int(11) DEFAULT 0,
  `houseWeapon2` int(11) DEFAULT 0,
  `houseAmmo2` int(11) DEFAULT 0,
  `houseWeapon3` int(11) DEFAULT 0,
  `houseAmmo3` int(11) DEFAULT 0,
  `houseWeapon4` int(11) DEFAULT 0,
  `houseAmmo4` int(11) DEFAULT 0,
  `houseWeapon5` int(11) DEFAULT 0,
  `houseAmmo5` int(11) DEFAULT 0,
  `houseWeapon6` int(11) DEFAULT 0,
  `houseAmmo6` int(11) DEFAULT 0,
  `houseWeapon7` int(11) DEFAULT 0,
  `houseAmmo7` int(11) DEFAULT 0,
  `houseWeapon8` int(11) DEFAULT 0,
  `houseAmmo8` int(11) DEFAULT 0,
  `houseWeapon9` int(11) DEFAULT 0,
  `houseAmmo9` int(11) DEFAULT 0,
  `houseWeapon10` int(11) DEFAULT 0,
  `houseAmmo10` int(11) DEFAULT 0,
  `ownerid2` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `houses`
--

INSERT INTO `houses` (`ID`, `owner`, `ownerid`, `address`, `price`, `type`, `locked`, `money`, `redmoney`, `houseint`, `extposx`, `extposy`, `extposz`, `extposa`, `intposx`, `intposy`, `intposz`, `intposa`, `visit`, `snack`, `sprunk`, `medicine`, `medkit`, `bandage`, `seed`, `material`, `marijuana`, `component`, `houseWeapon1`, `houseAmmo1`, `houseWeapon2`, `houseAmmo2`, `houseWeapon3`, `houseAmmo3`, `houseWeapon4`, `houseAmmo4`, `houseWeapon5`, `houseAmmo5`, `houseWeapon6`, `houseAmmo6`, `houseWeapon7`, `houseAmmo7`, `houseWeapon8`, `houseAmmo8`, `houseWeapon9`, `houseAmmo9`, `houseWeapon10`, `houseAmmo10`, `ownerid2`) VALUES
(8, 'Shaquille_Howard', 102, 'Idlewood', 6500000, 3, 0, 0, 0, 90, 1971.7, -1708.38, 14.8969, 54.472, -840.114, 1482.46, 5001.08, 356.019, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(7, '-', 0, 'Idlewood', 6000000, 2, 1, 0, 0, 1, 1983.1, -1740.32, 14.8969, 91.5985, 2180.81, -567.402, 1502.01, 179.241, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6, '-', 0, 'Idlewood', 6000000, 2, 1, 0, 0, 1, 1960.4, -1739.94, 14.8969, 1.53033, -1412.72, -232.986, 1501.02, 4.4778, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(2, '-', 0, 'El Corona', 5500000, 2, 1, 0, 0, 1, 1761.18, -2125.43, 14.0566, 205.419, 2180.81, -567.402, 1502.01, 179.241, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, '-', 0, 'El Corona', 5000000, 2, 1, 0, 0, 1, 1872.27, -1911.83, 15.2568, 9.01548, -1412.72, -232.986, 1501.02, 4.4778, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, '-', 0, 'El Corona', 5000000, 2, 1, 0, 0, 1, 1891.87, -1914.4, 15.2568, 352.453, -675.012, -2166.27, 1501.1, 183.527, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, '-', 0, 'El Corona', 5500000, 2, 1, 0, 0, 1, 1734.73, -2130.36, 14.021, 184.256, -1498.78, -1824.89, 1501.1, 95.5258, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(1, '-', 0, 'El Corona', 5000000, 2, 1, 0, 0, 1, 1913.57, -1911.9, 15.2568, 355.605, 2180.81, -567.402, 1502.01, 179.241, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(0, '-', 0, 'El Corona', 5000000, 2, 1, 0, 0, 1, 1938.54, -1911.29, 15.2568, 267.945, 2195.61, -738.623, 1502, 90.5592, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(10, '-', 0, 'El Corona', 3000000, 1, 1, 0, 0, 1, 1873.48, -2070.75, 15.4971, 181.341, -1562.02, -253.188, 1501.02, 99.1287, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(9, 'RyanGanteng', 90, 'Idlewood', 2, 1, 0, 0, 0, 1, 2126.53, -1734.29, 13.5515, 112.035, -1562.02, -253.188, 1501.02, 99.1287, 1752337137, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(11, '-', 0, 'El Corona', 3000000, 1, 1, 0, 0, 1, 1913.58, -1992.73, 13.5469, 260.179, -1562.02, -253.188, 1501.02, 99.1287, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(12, '-', 0, 'El Corona', 3000000, 1, 1, 0, 0, 1, 1899.48, -1985.68, 13.5469, 63.4088, 2206.93, -402.681, 1502.01, 187.121, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(13, 'Jose_Houston', 154, 'El Corona', 0, 1, 1, 0, 0, 1, 1867.13, -1985.79, 13.5469, 7.89285, -1562.02, -253.188, 1501.02, 99.1287, 1752511651, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(14, 'Ahmed_Naheim', 153, 'El Corona', 0, 1, 1, 0, 0, 1, 1852.9, -1990.94, 13.5469, 86.1182, -2169.94, -2135.54, 1501.1, 355.066, 1752505989, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(15, '-', 0, 'El Corona', 3000000, 1, 1, 0, 0, 1, 1866.89, -2004.44, 13.5469, 319.306, 2206.93, -402.681, 1502.01, 187.121, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(16, 'Layyzee_Parker', 157, 'El Corona', 0, 1, 1, 0, 0, 1, 1852.56, -2020.4, 13.5469, 129.507, 2206.93, -402.681, 1502.01, 187.121, 1752512030, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(17, '-', 0, 'El Corona', 3000000, 1, 1, 0, 0, 1, 1857.9, -2034.8, 13.5469, 191.337, -1562.02, -253.188, 1501.02, 99.1287, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(18, '-', 0, 'El Corona', 3000000, 1, 1, 0, 0, 1, 1870.96, -2020.46, 13.5469, 108.427, 2206.93, -402.681, 1502.01, 187.121, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(19, 'Albern_Ace', 152, 'El Corona', 0, 1, 0, 0, 0, 1, 1895.37, -2020.51, 13.5469, 316.868, -2169.94, -2135.54, 1501.1, 355.066, 1752507653, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(20, '-', 0, 'El Corona', 3000000, 1, 1, 0, 0, 1, 1906.93, -2034.83, 13.5469, 247.216, -2169.94, -2135.54, 1501.1, 355.066, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(21, '-', 0, 'El Corona', 3000000, 1, 1, 0, 0, 1, 1913.55, -2020.64, 13.5469, 230.942, -2169.94, -2135.54, 1501.1, 355.066, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(22, '-', 0, 'El Corona', 3000000, 1, 1, 0, 0, 1, 1851.77, -2070.26, 15.4812, 130.959, 2206.93, -402.681, 1502.01, 187.121, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(23, '-', 0, 'El Corona', 3000000, 1, 1, 0, 0, 1, 1895.48, -2068.72, 15.6689, 298.708, -2169.94, -2135.54, 1501.1, 355.066, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(24, '-', 0, 'El Corona', 6000000, 2, 1, 0, 0, 1, 1894.18, -2133.2, 15.4663, 358.532, -1498.78, -1824.89, 1501.1, 95.5258, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(25, '-', 0, 'El Corona', 6000000, 2, 1, 0, 0, 1, 1872.53, -2132.9, 15.482, 297.353, -1412.72, -232.986, 1501.02, 4.4778, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(26, '-', 0, 'El Corona', 6000000, 2, 1, 0, 0, 1, 1851.84, -2134.83, 15.3882, 336.488, 2180.81, -567.402, 1502.01, 179.241, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(27, '-', 0, 'El Corona', 5500000, 2, 1, 0, 0, 1, 1715.16, -2125.45, 14.0566, 152.398, -675.012, -2166.27, 1501.1, 183.527, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(28, '-', 0, 'El Corona', 5500000, 2, 1, 0, 0, 1, 1695.61, -2125.84, 13.8101, 184.814, -1412.72, -232.986, 1501.02, 4.4778, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(29, '-', 0, 'Verdant Bluffs', 5500000, 2, 1, 0, 0, 1, 1684.73, -2098.35, 13.8343, 349.563, -1412.72, -232.986, 1501.02, 4.4778, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(30, '-', 0, 'El Corona', 5500000, 2, 1, 0, 0, 1, 1711.61, -2101.23, 14.021, 19.7999, 2195.61, -738.623, 1502, 90.5592, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(31, '-', 0, 'El Corona', 5500000, 2, 1, 0, 0, 1, 1734.15, -2097.98, 14.0366, 7.01196, -675.012, -2166.27, 1501.1, 183.527, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(32, 'Kirigaya_Mizuki', 100, 'Mulholland', 0, 3, 1, 0, 0, 90, 1410.95, -920.838, 38.4219, 335.542, -840.114, 1482.46, 5001.08, 356.019, 1752501903, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(33, 'Ahmed_Naheim', 153, 'Glen Park', 0, 1, 1, 0, 0, 1, 1906.12, -1112.94, 26.6641, 6.2547, -1562.02, -253.188, 1501.02, 99.1287, 1752590635, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(34, 'Shaquille_Howard', 102, 'Commerce', 1, 3, 0, 0, 0, 90, 1654, -1654.82, 22.5156, 323.941, -840.114, 1482.46, 5001.08, 356.019, 1752662884, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 102),
(35, 'Hytam', 98, 'Rodeo', 3, 1, 0, 0, 0, 1, 227.985, -1405.45, 51.6094, 149.205, 2206.93, -402.681, 1502.01, 187.121, 1752852621, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `lemari`
--

CREATE TABLE `lemari` (
  `id` int(11) NOT NULL,
  `posx` float NOT NULL,
  `posy` float NOT NULL,
  `posz` float NOT NULL,
  `interior` int(11) NOT NULL DEFAULT 0,
  `world` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `lockers`
--

CREATE TABLE `lockers` (
  `id` int(11) NOT NULL,
  `type` int(11) NOT NULL DEFAULT 0,
  `posx` float NOT NULL DEFAULT 0,
  `posy` float NOT NULL DEFAULT 0,
  `posz` float NOT NULL DEFAULT 0,
  `interior` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `lockers`
--

INSERT INTO `lockers` (`id`, `type`, `posx`, `posy`, `posz`, `interior`) VALUES
(1, 3, -1756.05, -2007.1, 1500.79, 5),
(2, 4, -209.451, 1297.06, 1507.67, 5),
(3, 2, -2068.61, 2701.89, 1500.98, 5),
(4, 2, 1544.16, -1792.59, 10156.8, 1),
(5, 3, 1832.69, -1078.01, 41.6537, 1),
(6, 1, 115.805, 1060.08, -48.9141, 5),
(7, 3, -328.577, 1031.82, 471.226, 1),
(8, 3, -322.548, 1027.3, 471.226, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `loglogin`
--

CREATE TABLE `loglogin` (
  `no` int(11) NOT NULL,
  `username` varchar(40) NOT NULL DEFAULT 'None',
  `reg_id` int(11) NOT NULL DEFAULT 0,
  `password` varchar(40) NOT NULL DEFAULT 'None',
  `time` varchar(40) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `logpay`
--

CREATE TABLE `logpay` (
  `player` varchar(40) NOT NULL DEFAULT 'None',
  `playerid` int(11) NOT NULL DEFAULT 0,
  `toplayer` varchar(40) NOT NULL DEFAULT 'None',
  `toplayerid` int(11) NOT NULL DEFAULT 0,
  `ammount` int(11) NOT NULL DEFAULT 0,
  `time` bigint(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `logstaff`
--

CREATE TABLE `logstaff` (
  `command` varchar(50) NOT NULL,
  `admin` varchar(50) NOT NULL,
  `adminid` int(11) NOT NULL,
  `player` varchar(50) NOT NULL DEFAULT '*',
  `playerid` int(11) NOT NULL DEFAULT -1,
  `str` varchar(50) NOT NULL DEFAULT '*',
  `time` bigint(20) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `maps`
--

CREATE TABLE `maps` (
  `ID` int(11) NOT NULL,
  `Name` varchar(128) DEFAULT NULL,
  `LoadBy` varchar(128) DEFAULT NULL,
  `Int` int(11) NOT NULL DEFAULT 0,
  `Vw` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `object`
--

CREATE TABLE `object` (
  `id` int(11) NOT NULL,
  `posx` float NOT NULL,
  `posy` float NOT NULL,
  `posz` float NOT NULL,
  `posrx` float NOT NULL,
  `posry` float NOT NULL,
  `posrz` float NOT NULL,
  `interior` int(11) NOT NULL DEFAULT 0,
  `world` int(11) NOT NULL DEFAULT 0,
  `object` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `ores`
--

CREATE TABLE `ores` (
  `id` int(11) NOT NULL,
  `type` int(11) NOT NULL DEFAULT 0,
  `posx` float DEFAULT 0,
  `posy` float DEFAULT 0,
  `posz` float DEFAULT 0,
  `posrx` float DEFAULT 0,
  `posry` float DEFAULT 0,
  `posrz` float DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `ores`
--

INSERT INTO `ores` (`id`, `type`, `posx`, `posy`, `posz`, `posrx`, `posry`, `posrz`) VALUES
(0, 0, 627.404, 849.996, -43.7709, 0, 0, 0),
(1, 1, 625.712, 847.11, -43.9609, 0, 0, 0),
(2, 0, 680.72, 834.586, -43.9609, 0, 0, 0),
(3, 0, 693.296, 858.435, -43.9609, 0, 0, 0),
(4, 1, 690.595, 875.834, -40.7665, 0, 0, 0),
(5, 0, 699.136, 896.839, -39.806, 0, 0, 0),
(6, 0, 673.151, 920.24, -41.697, 0, 0, 0),
(7, 1, 664.186, 935.343, -40.1194, 0, 0, 0),
(8, 1, 617.029, 938.066, -39.2508, 0, 0, 0),
(9, 0, 607.583, 941.976, -39.7659, 0, 0, 0),
(10, 0, 607.582, 928.395, -41.6979, 0, 0, 0),
(11, 1, 574.139, 926.136, -43.9609, 0, 0, 0),
(12, 1, 559.322, 926.553, -43.9609, 0, 0, 0),
(13, 0, 561.407, 906.756, -43.9609, 0, 0, 0),
(14, 0, 571.367, 885.51, -44.4135, 0, 0, 0),
(15, 1, 564.655, 870.953, -44.589, 0, 0, 0),
(16, 1, 572.259, 845.501, -43.2793, 0, 0, 0),
(17, 1, 561.958, 841.733, -42.9678, 0, 0, 0),
(18, 0, 544.948, 843.061, -42.4318, 0, 0, 0),
(19, 0, 541.481, 831.42, -41.4671, 0, 0, 0),
(20, 1, 524.69, 849.888, -43.9609, 0, 0, 0),
(21, 1, 531.856, 912.48, -43.9609, 0, 0, 0),
(22, 0, 581.604, 917.332, -44.0599, 0, 0, 0),
(23, 0, 611.738, 892.245, -44.7706, 0, 0, 0),
(24, 1, 600.935, 883.838, -44.4575, 0, 0, 0),
(25, 1, 611.677, 876.657, -43.8609, 0, 0, 0),
(26, 1, 630.559, 889.281, -43.8609, 0, 0, 0),
(27, 0, 643.812, 892.916, -43.7609, 0, 0, 0),
(28, 0, 655.632, 894.492, -42.1254, 0, 0, 0),
(29, 1, 667.547, 905.849, -41.3351, 0, 0, 0),
(30, 1, 662.739, 911.331, -41.6368, 0, 0, 0),
(31, 0, 667.982, 923.374, -41.8588, 0, 0, 0),
(32, 0, 662.097, 920.911, -41.84, 0, 0, 0),
(33, 1, 654.994, 932.91, -39.5399, 0, 0, 0),
(34, 0, 654.655, 939.118, -37.1073, 0, 0, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `parks`
--

CREATE TABLE `parks` (
  `id` int(11) NOT NULL,
  `posx` float NOT NULL,
  `posy` float NOT NULL,
  `posz` float NOT NULL,
  `interior` int(11) NOT NULL DEFAULT 0,
  `world` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `parks`
--

INSERT INTO `parks` (`id`, `posx`, `posy`, `posz`, `interior`, `world`) VALUES
(3, 1516.28, -1657.77, 13.5469, 0, 0),
(4, 1479.95, -1724.01, 13.5469, 0, 0),
(5, 1713.6, -1550.31, 13.5469, 0, 0),
(6, 1775.7, -2040.81, 13.5315, 0, 0),
(7, 611.091, -1348.37, 13.7324, 0, 0),
(8, 1278.1, -1834.19, 13.3863, 0, 0),
(9, 2768.67, -2399.97, 13.6328, 0, 0),
(10, 2055.33, -1240.46, 23.8708, 0, 0),
(11, 1184.31, -1338.59, 13.5741, 0, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `plants`
--

CREATE TABLE `plants` (
  `id` int(11) NOT NULL,
  `type` int(11) NOT NULL DEFAULT 0,
  `time` int(11) NOT NULL DEFAULT 0,
  `posx` float NOT NULL DEFAULT 0,
  `posy` float NOT NULL DEFAULT 0,
  `posz` float NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `players`
--

CREATE TABLE `players` (
  `reg_id` int(10) UNSIGNED NOT NULL,
  `username` varchar(24) NOT NULL DEFAULT '',
  `ucp` varchar(22) NOT NULL DEFAULT '',
  `adminname` varchar(24) NOT NULL DEFAULT '',
  `ip` varchar(24) NOT NULL DEFAULT 'None',
  `email` varchar(40) DEFAULT 'None',
  `admin` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `helper` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `servermod` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `eventmod` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `factionmod` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `familymod` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `level` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `levelup` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `cschar` int(11) NOT NULL DEFAULT 0,
  `fightstyle` int(11) NOT NULL DEFAULT 0,
  `vip` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `vip_time` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `gold` int(11) NOT NULL DEFAULT 0,
  `reg_date` varchar(30) NOT NULL DEFAULT '',
  `last_login` varchar(30) NOT NULL DEFAULT '',
  `money` int(11) NOT NULL DEFAULT 0,
  `redmoney` int(11) NOT NULL DEFAULT 0,
  `bmoney` int(11) NOT NULL DEFAULT 0,
  `brek` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `starterpack` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `ramadhan` int(10) NOT NULL DEFAULT 0,
  `boombox` mediumint(8) NOT NULL DEFAULT 0,
  `phone` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `phonestatus` int(11) NOT NULL DEFAULT 0,
  `phonecredit` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `phonebook` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `wt` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `hours` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `minutes` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `seconds` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `paycheck` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `skin` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `facskin` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `gender` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `age` varchar(30) NOT NULL DEFAULT 'None',
  `indoor` mediumint(9) NOT NULL DEFAULT -1,
  `inbiz` mediumint(9) NOT NULL DEFAULT -1,
  `inhouse` mediumint(9) NOT NULL DEFAULT -1,
  `infamily` mediumint(9) NOT NULL DEFAULT -1,
  `posx` float NOT NULL DEFAULT 0,
  `posy` float NOT NULL DEFAULT 0,
  `posz` float NOT NULL DEFAULT 0,
  `posa` float NOT NULL DEFAULT 0,
  `interior` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `world` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `health` float NOT NULL DEFAULT 100,
  `armour` float NOT NULL DEFAULT 0,
  `hunger` smallint(6) NOT NULL DEFAULT 100,
  `bladder` smallint(6) NOT NULL DEFAULT 100,
  `energy` smallint(6) NOT NULL DEFAULT 100,
  `sick` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `hospital` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `injured` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `duty` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `dutytime` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `faction` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `factionrank` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `factionlead` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `family` tinyint(4) NOT NULL DEFAULT -1,
  `familyrank` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `jail` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `jail_time` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `arrest` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `arrest_time` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `suspect` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `suspect_time` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `ask_time` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `warn` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `job` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `job2` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `jobtime` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `sidejobtime` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `sidejob_mowertime` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `sidejob_bustime` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `sidejob_forkliftertime` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `sidejob_sweepertime` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `sidejob_couriertime` int(10) NOT NULL DEFAULT 0,
  `exitjob` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `taxitime` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `myricous` mediumint(9) NOT NULL DEFAULT 0,
  `medicine` mediumint(9) NOT NULL DEFAULT 0,
  `medkit` mediumint(9) NOT NULL DEFAULT 0,
  `mask` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `helmet` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `snack` mediumint(9) NOT NULL DEFAULT 0,
  `sprunk` mediumint(9) NOT NULL DEFAULT 0,
  `gas` mediumint(9) NOT NULL DEFAULT 0,
  `bandage` mediumint(9) NOT NULL DEFAULT 0,
  `gps` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `material` mediumint(9) NOT NULL DEFAULT 0,
  `component` mediumint(9) NOT NULL DEFAULT 0,
  `food` mediumint(9) NOT NULL DEFAULT 0,
  `seed` mediumint(9) NOT NULL DEFAULT 0,
  `potato` mediumint(9) NOT NULL DEFAULT 0,
  `wheat` mediumint(9) NOT NULL DEFAULT 0,
  `orange` mediumint(9) NOT NULL DEFAULT 0,
  `borax` mediumint(9) NOT NULL DEFAULT 0,
  `price1` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `price2` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `price3` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `price4` mediumint(8) UNSIGNED NOT NULL DEFAULT 0,
  `marijuana` mediumint(9) NOT NULL DEFAULT 0,
  `plant` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `plant_time` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `fishtool` tinyint(4) NOT NULL DEFAULT 0,
  `fish` mediumint(9) NOT NULL DEFAULT 0,
  `worm` mediumint(9) NOT NULL DEFAULT 0,
  `idcard` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `idcard_time` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `drivelic` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `drivelic_time` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `weaponlic` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `weaponlic_time` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `BizLic` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `BizLic_time` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `hbemode` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `togpm` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `toglog` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `togads` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `togwt` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `Gun1` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Gun2` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Gun3` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Gun4` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Gun5` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Gun6` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Gun7` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Gun8` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Gun9` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Gun10` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Gun11` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Gun12` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Gun13` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Ammo1` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Ammo2` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Ammo3` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Ammo4` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Ammo5` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Ammo6` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Ammo7` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Ammo8` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Ammo9` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Ammo10` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Ammo11` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Ammo12` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `Ammo13` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `kepala` int(11) NOT NULL DEFAULT 0,
  `perut` int(11) NOT NULL DEFAULT 0,
  `lengankiri` int(11) NOT NULL DEFAULT 0,
  `lengankanan` int(11) NOT NULL DEFAULT 0,
  `kakikiri` int(11) NOT NULL DEFAULT 0,
  `kakikanan` int(11) NOT NULL DEFAULT 0,
  `kurir` int(11) NOT NULL DEFAULT 0,
  `sparepart` int(11) DEFAULT 0,
  `senter` int(11) NOT NULL DEFAULT 0,
  `paytoll` mediumint(9) NOT NULL DEFAULT 0,
  `Toggle` varchar(52) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '1|1',
  `streamer` int(11) NOT NULL DEFAULT 2,
  `repairkit` int(10) NOT NULL DEFAULT 0,
  `delaytruckdeli` int(11) NOT NULL DEFAULT 0,
  `rawmilk` int(11) NOT NULL DEFAULT 0,
  `milk` int(11) NOT NULL DEFAULT 0,
  `sidejobid` int(11) NOT NULL DEFAULT 0,
  `accent` int(11) NOT NULL DEFAULT 0,
  `delaytruck` int(11) NOT NULL DEFAULT 0,
  `delaybaggage` int(11) NOT NULL DEFAULT 0,
  `delaysapi` int(11) NOT NULL DEFAULT 0,
  `delaylumber` int(11) NOT NULL DEFAULT 0,
  `delayminer` int(11) NOT NULL DEFAULT 0,
  `delayproduct` int(11) NOT NULL DEFAULT 0,
  `delaystreak` int(11) NOT NULL DEFAULT 0,
  `weaponstatus21` int(11) NOT NULL DEFAULT 0,
  `weaponstatus22` int(11) NOT NULL DEFAULT 0,
  `weaponstatus23` int(11) NOT NULL DEFAULT 0,
  `weaponstatus24` int(11) NOT NULL DEFAULT 0,
  `weaponstatus25` int(11) NOT NULL DEFAULT 0,
  `weaponstatus26` int(11) NOT NULL DEFAULT 0,
  `weaponstatus27` int(11) NOT NULL DEFAULT 0,
  `weaponstatus28` int(11) NOT NULL DEFAULT 0,
  `weaponstatus29` int(11) NOT NULL DEFAULT 0,
  `weaponstatus30` int(11) NOT NULL DEFAULT 0,
  `weaponstatus31` int(11) NOT NULL DEFAULT 0,
  `weaponstatus32` int(11) NOT NULL DEFAULT 0,
  `weaponstatus33` int(11) NOT NULL DEFAULT 0,
  `weaponstatus34` int(11) NOT NULL DEFAULT 0,
  `weaponstatus35` int(11) NOT NULL DEFAULT 0,
  `weaponstatus36` int(11) NOT NULL DEFAULT 0,
  `weaponstatus37` int(11) NOT NULL DEFAULT 0,
  `weaponstatus38` int(11) NOT NULL DEFAULT 0,
  `weaponstatus39` int(11) NOT NULL DEFAULT 0,
  `weaponstatus40` int(11) NOT NULL DEFAULT 0,
  `weaponstatus41` int(11) NOT NULL DEFAULT 0,
  `weaponstatus42` int(11) NOT NULL DEFAULT 0,
  `weaponstatus43` int(11) NOT NULL DEFAULT 0,
  `weaponstatus44` int(11) NOT NULL DEFAULT 0,
  `weaponstatus45` int(11) NOT NULL DEFAULT 0,
  `weaponstatus46` int(11) NOT NULL DEFAULT 0,
  `gymvip` int(11) NOT NULL DEFAULT 0,
  `skillstruck` int(11) NOT NULL DEFAULT 0,
  `skillsfish` int(11) NOT NULL DEFAULT 0,
  `skillsmech` int(11) NOT NULL DEFAULT 0,
  `skillsfarmer` int(11) NOT NULL DEFAULT 0,
  `furnstore` int(11) NOT NULL DEFAULT 0,
  `inflat` int(11) NOT NULL DEFAULT 0,
  `kompensasi` int(11) NOT NULL DEFAULT 0,
  `phoneringtone` int(11) NOT NULL DEFAULT 0,
  `phonetextringtone` int(11) NOT NULL DEFAULT 0,
  `dagingrusa` int(11) NOT NULL DEFAULT 0,
  `delaydeer` int(11) NOT NULL DEFAULT 0,
  `driveliccar_time` bigint(20) NOT NULL DEFAULT 0,
  `drivelicmobil` int(11) NOT NULL DEFAULT 0,
  `huntlicense` int(11) NOT NULL DEFAULT 0,
  `huntlic_time` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `drivelictruck` int(11) NOT NULL DEFAULT 0,
  `drivelictruck_time` bigint(20) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `playerucp`
--

CREATE TABLE `playerucp` (
  `ID` int(11) NOT NULL,
  `ucp` varchar(22) NOT NULL DEFAULT '',
  `verifycode` int(11) NOT NULL DEFAULT 0,
  `DiscordID` bigint(20) NOT NULL DEFAULT 0,
  `password` varchar(64) NOT NULL DEFAULT '',
  `salt` varchar(50) NOT NULL DEFAULT '',
  `extrac` int(11) DEFAULT 0,
  `registered` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `reports`
--

CREATE TABLE `reports` (
  `ID` int(11) NOT NULL,
  `Reporter` varchar(24) NOT NULL,
  `Reason` varchar(200) NOT NULL,
  `Date` varchar(30) NOT NULL,
  `Accepted` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `salary`
--

CREATE TABLE `salary` (
  `id` bigint(20) DEFAULT NULL,
  `owner` int(11) DEFAULT 0,
  `info` varchar(46) DEFAULT '',
  `money` int(11) NOT NULL DEFAULT 0,
  `date` varchar(36) DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `server`
--

CREATE TABLE `server` (
  `id` int(11) NOT NULL,
  `servermoney` int(11) NOT NULL DEFAULT 0,
  `material` int(11) NOT NULL DEFAULT 500,
  `materialprice` int(11) NOT NULL DEFAULT 10,
  `lumberprice` int(11) NOT NULL DEFAULT 800,
  `component` int(11) NOT NULL DEFAULT 500,
  `componentprice` int(11) NOT NULL DEFAULT 10,
  `metalprice` int(11) NOT NULL DEFAULT 500,
  `gasoil` int(11) NOT NULL DEFAULT 20,
  `gasoilprice` int(11) NOT NULL DEFAULT 10,
  `coalprice` int(11) NOT NULL DEFAULT 500,
  `product` int(11) NOT NULL DEFAULT 500,
  `productprice` int(11) NOT NULL DEFAULT 20,
  `apotek` int(11) NOT NULL DEFAULT 500,
  `medicineprice` int(11) NOT NULL DEFAULT 300,
  `medkitprice` int(11) NOT NULL DEFAULT 500,
  `food` int(11) NOT NULL DEFAULT 500,
  `foodprice` int(11) NOT NULL DEFAULT 100,
  `seedprice` int(11) NOT NULL DEFAULT 10,
  `potatoprice` int(11) NOT NULL DEFAULT 10,
  `wheatprice` int(11) NOT NULL DEFAULT 10,
  `orangeprice` int(11) NOT NULL DEFAULT 10,
  `marijuana` int(11) NOT NULL DEFAULT 500,
  `marijuanaprice` int(11) NOT NULL DEFAULT 10,
  `fishprice` int(11) NOT NULL DEFAULT 100,
  `gstationprice` int(11) NOT NULL DEFAULT 100,
  `obatmyr` int(11) NOT NULL DEFAULT 0,
  `obatprice` int(11) NOT NULL DEFAULT 0,
  `crateforklift` int(11) NOT NULL DEFAULT 0,
  `cratekurir` int(11) NOT NULL DEFAULT 0,
  `paper` int(11) NOT NULL DEFAULT 0,
  `paperprice` int(11) NOT NULL DEFAULT 0,
  `hgschema` int(11) NOT NULL DEFAULT 0,
  `arschema` int(11) NOT NULL DEFAULT 0,
  `smgschema` int(11) NOT NULL DEFAULT 0,
  `hgprice` int(11) NOT NULL DEFAULT 70,
  `arprice` int(11) NOT NULL DEFAULT 220,
  `smgprice` int(11) NOT NULL DEFAULT 200
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `server`
--

INSERT INTO `server` (`id`, `servermoney`, `material`, `materialprice`, `lumberprice`, `component`, `componentprice`, `metalprice`, `gasoil`, `gasoilprice`, `coalprice`, `product`, `productprice`, `apotek`, `medicineprice`, `medkitprice`, `food`, `foodprice`, `seedprice`, `potatoprice`, `wheatprice`, `orangeprice`, `marijuana`, `marijuanaprice`, `fishprice`, `gstationprice`, `obatmyr`, `obatprice`, `crateforklift`, `cratekurir`, `paper`, `paperprice`, `hgschema`, `arschema`, `smgschema`, `hgprice`, `arprice`, `smgprice`) VALUES
(0, 23775, 4521, 500, 2500, 8199, 400, 5000, 53939, 200, 5000, 172678, 750, 100000, 200, 300, 423309, 20, 5, 10, 50, 30, 65494, 100, 300, 750, 180296, 10000, 99, 30, 200, 0, 0, 10, 5, 220, 70, 200);

-- --------------------------------------------------------

--
-- Struktur dari tabel `speedcameras`
--

CREATE TABLE `speedcameras` (
  `speedID` int(11) NOT NULL,
  `speedRange` float DEFAULT 0,
  `speedLimit` float DEFAULT 0,
  `speedX` float DEFAULT 0,
  `speedY` float DEFAULT 0,
  `speedZ` float DEFAULT 0,
  `speedAngle` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data untuk tabel `speedcameras`
--

INSERT INTO `speedcameras` (`speedID`, `speedRange`, `speedLimit`, `speedX`, `speedY`, `speedZ`, `speedAngle`) VALUES
(0, 30, 50, 1369.29, -961.918, 33.045, 164.615),
(1, 30, 50, 1212.91, -1400.44, 12.5273, 181.117),
(2, 30, 50, 1350.02, -1416.78, 12.3468, 191.345),
(3, 100, 40, 1521.31, -1600.06, 12.3468, 162.831),
(4, 30, 40, 1523, -1723.71, 12.3468, 188.511),
(5, 30, 60, 1053.72, -1844.61, 12.3703, 354.617),
(6, 100, 60, 628.185, -1736.84, 12.3577, 209.482);

-- --------------------------------------------------------

--
-- Struktur dari tabel `suiteroom`
--

CREATE TABLE `suiteroom` (
  `ID` int(11) NOT NULL,
  `owner` varchar(52) NOT NULL DEFAULT '-',
  `price` int(11) NOT NULL DEFAULT 9999999,
  `lock` int(11) NOT NULL DEFAULT 0,
  `doorpos` varchar(52) NOT NULL DEFAULT '0.00|0.00|0.00|0.00|0.00|0.00',
  `buttonpos` varchar(52) NOT NULL DEFAULT '0.00|0.00|0.00|0.00|0.00|0.00',
  `areapos` varchar(52) NOT NULL DEFAULT '0.00|0.00|0.00|0.00|0.00|0.00',
  `word` int(11) NOT NULL DEFAULT 0,
  `interior` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `suite_furniture`
--

CREATE TABLE `suite_furniture` (
  `ID` int(11) NOT NULL,
  `suiteid` int(11) NOT NULL DEFAULT 0,
  `Model` int(11) NOT NULL DEFAULT 0,
  `Name` varchar(128) NOT NULL DEFAULT '0',
  `Unused` int(11) NOT NULL DEFAULT 0,
  `Position` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00',
  `Rotation` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00',
  `Materials` varchar(128) NOT NULL DEFAULT '0|0|0|0|0|0|0|0|0|0|0|0|0|0|0|0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `suite_structure`
--

CREATE TABLE `suite_structure` (
  `ID` int(11) NOT NULL,
  `Static` int(11) NOT NULL DEFAULT 0,
  `suiteid` int(11) NOT NULL DEFAULT 0,
  `Model` int(11) NOT NULL DEFAULT 0,
  `Position` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00	',
  `Rotation` varchar(128) NOT NULL DEFAULT '0.00|0.00|0.00	',
  `Material` varchar(128) NOT NULL DEFAULT '0|0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tags`
--

CREATE TABLE `tags` (
  `tagId` int(11) NOT NULL,
  `tagText` varchar(65) NOT NULL,
  `tagFont` varchar(24) NOT NULL,
  `tagCreated` varchar(24) NOT NULL,
  `tagColor` int(10) UNSIGNED NOT NULL,
  `tagFontsize` int(10) UNSIGNED NOT NULL,
  `tagBold` int(10) UNSIGNED NOT NULL,
  `tagOwner` int(10) UNSIGNED NOT NULL,
  `tagPosx` float NOT NULL,
  `tagPosy` float NOT NULL,
  `tagPosz` float NOT NULL,
  `tagRotx` float NOT NULL,
  `tagRoty` float NOT NULL,
  `tagRotz` float NOT NULL,
  `tagExpired` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tollgate`
--

CREATE TABLE `tollgate` (
  `ID` int(11) NOT NULL,
  `Model` int(11) NOT NULL DEFAULT 0,
  `PosX` float NOT NULL DEFAULT 0,
  `PosY` float NOT NULL DEFAULT 0,
  `PosZ` float NOT NULL DEFAULT 0,
  `RotX` float NOT NULL DEFAULT 0,
  `RotY` float NOT NULL DEFAULT 0,
  `RotZ` float NOT NULL DEFAULT 0,
  `MoveX` float NOT NULL DEFAULT 0,
  `MoveY` float NOT NULL DEFAULT 0,
  `MoveZ` float NOT NULL DEFAULT 0,
  `MoveRotX` float NOT NULL DEFAULT 0,
  `MoveRotY` float NOT NULL DEFAULT 0,
  `MoveRotZ` float NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tollgate`
--

INSERT INTO `tollgate` (`ID`, `Model`, `PosX`, `PosY`, `PosZ`, `RotX`, `RotY`, `RotZ`, `MoveX`, `MoveY`, `MoveZ`, `MoveRotX`, `MoveRotY`, `MoveRotZ`) VALUES
(1, 968, 51.8031, -1527.38, 5.11097, -1.6, 89.4999, 80.6, 51.8031, -1527.38, 5.11097, -1.6, 6.19995, 80.6),
(2, 968, 48.7398, -1535.05, 5.05459, 0, -89.1, 82.2, 48.739, -1535.06, 4.87469, 0, -5.09998, 82.2),
(3, 968, 1703.87, 410.112, 30.4142, 0.2, 89.3, -19.5, 1703.87, 410.112, 30.4142, 0.2, 7.80006, -19.5),
(4, 968, 1696.2, 414.305, 30.4951, -0.299999, -90.2, -19.1, 1696.2, 414.305, 30.4951, -0.299999, -5.7, -19.1),
(5, 968, 519.422, 474.119, 18.7097, 0, -88.7, 33.9, 519.422, 474.119, 18.7197, 0, -5, 33.9),
(6, 968, 523.507, 468.322, 18.9197, 0, 91.1, 34.9, 523.507, 468.322, 18.9297, 0, 9.8, 34.9),
(7, 968, -193.274, 271.552, 12.0641, -2.49999, 90.5, -18.1, -191.673, 266.067, 12.0781, 0, 0, 0),
(8, 968, -191.645, 277.608, 11.9288, 0.699999, -91.5999, -16, -191.645, 277.608, 11.9288, 0.699999, -11.8999, -16),
(9, 968, 79.0106, -1266.82, 14.1651, 0, -90.9001, -56.1999, 79.0106, -1266.82, 14.1651, 0, -12.6, -56.1999),
(10, 968, -1704.74, -750.926, 38.3968, 0, 87.1, 60.7, -1698.33, -749.321, 38.9711, 0, 0, 0),
(11, 968, -1705.3, -750.217, 38.2943, 0, -89.5, 60.7, -1704.39, -754.421, 38.6323, 0, 0, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `toys`
--

CREATE TABLE `toys` (
  `Id` int(11) NOT NULL DEFAULT 0,
  `Owner` varchar(40) NOT NULL DEFAULT '0',
  `Slot0_Model` int(11) NOT NULL DEFAULT 0,
  `Slot0_Bone` int(11) NOT NULL DEFAULT 0,
  `Slot0_Status` int(11) NOT NULL DEFAULT 0,
  `Slot0_XPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot0_YPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot0_ZPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot0_XRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot0_YRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot0_ZRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot0_XScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot0_YScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot0_ZScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot1_Model` int(11) NOT NULL DEFAULT 0,
  `Slot1_Bone` int(11) NOT NULL DEFAULT 0,
  `Slot1_Status` int(11) NOT NULL DEFAULT 0,
  `Slot1_XPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot1_YPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot1_ZPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot1_XRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot1_YRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot1_ZRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot1_XScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot1_YScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot1_ZScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot2_Model` int(11) NOT NULL DEFAULT 0,
  `Slot2_Bone` int(11) NOT NULL DEFAULT 0,
  `Slot2_Status` int(11) NOT NULL DEFAULT 0,
  `Slot2_XPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot2_YPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot2_ZPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot2_XRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot2_YRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot2_ZRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot2_XScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot2_YScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot2_ZScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot3_Model` int(11) NOT NULL DEFAULT 0,
  `Slot3_Bone` int(11) NOT NULL DEFAULT 0,
  `Slot3_Status` int(11) NOT NULL DEFAULT 0,
  `Slot3_XPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot3_YPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot3_ZPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot3_XRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot3_YRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot3_ZRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot3_XScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot3_YScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot3_ZScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot4_Model` int(11) NOT NULL DEFAULT 0,
  `Slot4_Bone` int(11) NOT NULL DEFAULT 0,
  `Slot4_Status` int(11) NOT NULL DEFAULT 0,
  `Slot4_XPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot4_YPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot4_ZPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot4_XRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot4_YRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot4_ZRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot4_XScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot4_YScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot4_ZScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot5_Model` int(11) NOT NULL DEFAULT 0,
  `Slot5_Bone` int(11) NOT NULL DEFAULT 0,
  `Slot5_Status` int(11) NOT NULL DEFAULT 0,
  `Slot5_XPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot5_YPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot5_ZPos` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot5_XRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot5_YRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot5_ZRot` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot5_XScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot5_YScale` float(20,3) NOT NULL DEFAULT 0.000,
  `Slot5_ZScale` float(20,3) NOT NULL DEFAULT 0.000
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `trees`
--

CREATE TABLE `trees` (
  `id` int(11) NOT NULL,
  `posx` float DEFAULT NULL,
  `posy` float DEFAULT NULL,
  `posz` float DEFAULT NULL,
  `posrx` float DEFAULT NULL,
  `posry` float DEFAULT NULL,
  `posrz` float DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `trees`
--

INSERT INTO `trees` (`id`, `posx`, `posy`, `posz`, `posrx`, `posry`, `posrz`) VALUES
(0, -569.757, -2263.35, 25.9304, 0, 0, 0),
(1, -563.974, -2249.64, 26.1596, 0, 0, 0),
(2, -577.229, -2252.2, 25.6071, 0, 0, 0),
(3, -576.067, -2243.46, 25.5178, 0, 0, 0),
(4, -589.887, -2239.92, 24.5193, 0, 0, 0),
(5, -611.182, -2261.49, 23.8469, 0, 0, 0),
(6, -599.136, -2260.48, 24.0935, 0, 0, 0),
(7, -603.539, -2283.43, 25.5331, 0, 0, 0),
(8, -589.209, -2278.07, 25.3651, 0, 0, 0),
(9, -607.343, -2277.52, 25.327, 0, 0, 0),
(10, -590.614, -2266.57, 24.6083, 0, 0, 0),
(11, -573.122, -2281.12, 26.2633, 0, 0, 0),
(12, -558.958, -2277.64, 27.2388, 0, 0, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `vehicle`
--

CREATE TABLE `vehicle` (
  `id` int(10) UNSIGNED NOT NULL,
  `owner` int(11) NOT NULL DEFAULT 0,
  `model` int(11) NOT NULL DEFAULT 0,
  `color1` int(11) NOT NULL DEFAULT 0,
  `color2` int(11) NOT NULL DEFAULT 0,
  `paintjob` int(11) NOT NULL DEFAULT -1,
  `neon` int(11) NOT NULL DEFAULT 0,
  `locked` int(50) NOT NULL DEFAULT 1,
  `insu` int(11) NOT NULL DEFAULT 1,
  `impound` int(11) NOT NULL DEFAULT 0,
  `impoundprice` int(11) NOT NULL DEFAULT 0,
  `claim` int(11) NOT NULL DEFAULT 0,
  `claim_time` bigint(20) NOT NULL DEFAULT 0,
  `plate` varchar(50) NOT NULL DEFAULT '-',
  `plate_time` bigint(20) NOT NULL DEFAULT 0,
  `ticket` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `price` int(11) NOT NULL DEFAULT 200000,
  `health` float NOT NULL DEFAULT 1000,
  `fuel` int(11) NOT NULL DEFAULT 1000,
  `x` float NOT NULL DEFAULT 0,
  `y` float NOT NULL DEFAULT 0,
  `z` float NOT NULL DEFAULT 0,
  `a` float NOT NULL DEFAULT 0,
  `interior` int(11) NOT NULL DEFAULT 0,
  `vw` int(11) NOT NULL DEFAULT 0,
  `damage0` int(11) NOT NULL DEFAULT 0,
  `damage1` int(11) NOT NULL DEFAULT 0,
  `damage2` int(11) NOT NULL DEFAULT 0,
  `damage3` int(11) NOT NULL DEFAULT 0,
  `mod0` int(11) NOT NULL DEFAULT 0,
  `mod1` int(11) NOT NULL DEFAULT 0,
  `mod2` int(11) NOT NULL DEFAULT 0,
  `mod3` int(11) NOT NULL DEFAULT 0,
  `mod4` int(11) NOT NULL DEFAULT 0,
  `mod5` int(11) NOT NULL DEFAULT 0,
  `mod6` int(11) NOT NULL DEFAULT 0,
  `mod7` int(11) NOT NULL DEFAULT 0,
  `mod8` int(11) NOT NULL DEFAULT 0,
  `mod9` int(11) NOT NULL DEFAULT 0,
  `mod10` int(11) NOT NULL DEFAULT 0,
  `mod11` int(11) NOT NULL DEFAULT 0,
  `mod12` int(11) NOT NULL DEFAULT 0,
  `mod13` int(11) NOT NULL DEFAULT 0,
  `mod14` int(11) NOT NULL DEFAULT 0,
  `mod15` int(11) NOT NULL DEFAULT 0,
  `mod16` int(11) NOT NULL DEFAULT 0,
  `lumber` int(11) NOT NULL DEFAULT -1,
  `metal` int(11) NOT NULL DEFAULT 0,
  `coal` int(11) NOT NULL DEFAULT 0,
  `product` int(11) NOT NULL DEFAULT 0,
  `gasoil` int(11) NOT NULL DEFAULT 0,
  `box` int(11) NOT NULL DEFAULT 0,
  `rental` bigint(20) NOT NULL DEFAULT 0,
  `broken` tinyint(1) NOT NULL DEFAULT 0,
  `trunk` int(11) NOT NULL DEFAULT 1,
  `cratecomponent` int(11) NOT NULL DEFAULT 0,
  `money` int(11) NOT NULL DEFAULT 0,
  `redmoney` int(11) NOT NULL DEFAULT 0,
  `snack` int(11) NOT NULL DEFAULT 0,
  `sprunk` int(11) NOT NULL DEFAULT 0,
  `medicine` int(11) NOT NULL DEFAULT 0,
  `medkit` int(11) NOT NULL DEFAULT 0,
  `bandage` int(11) NOT NULL DEFAULT 0,
  `seed` int(11) NOT NULL DEFAULT 0,
  `material` int(11) NOT NULL DEFAULT 0,
  `component` int(11) NOT NULL DEFAULT 0,
  `marijuana` int(11) NOT NULL DEFAULT 0,
  `weapon1` int(11) DEFAULT 0,
  `ammo1` int(11) DEFAULT 0,
  `weapon2` int(11) DEFAULT 0,
  `ammo2` int(11) DEFAULT 0,
  `weapon3` int(11) DEFAULT 0,
  `ammo3` int(11) DEFAULT 0,
  `despawn` int(11) NOT NULL DEFAULT 0,
  `park` int(11) NOT NULL DEFAULT -1
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `vehicle_object`
--

CREATE TABLE `vehicle_object` (
  `id` int(11) NOT NULL,
  `text` varchar(65) NOT NULL DEFAULT '',
  `font` varchar(24) NOT NULL DEFAULT '',
  `vehicle` int(11) NOT NULL DEFAULT 0,
  `type` int(11) NOT NULL DEFAULT 0,
  `model` int(8) NOT NULL DEFAULT 0,
  `color` int(11) DEFAULT 0,
  `fontcolor` int(11) DEFAULT 0,
  `fontsize` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `x` float(20,3) NOT NULL DEFAULT 0.000,
  `y` float(20,3) NOT NULL DEFAULT 0.000,
  `z` float(20,3) NOT NULL DEFAULT 0.000,
  `rx` float(20,3) NOT NULL DEFAULT 0.000,
  `ry` float(20,3) NOT NULL DEFAULT 0.000,
  `rz` float(20,3) NOT NULL DEFAULT 0.000
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `vending`
--

CREATE TABLE `vending` (
  `ID` int(11) NOT NULL,
  `owner` varchar(40) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '-',
  `ownerid` int(11) NOT NULL,
  `name` varchar(60) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT 'Vending Machine',
  `price` int(11) NOT NULL DEFAULT 1,
  `locked` int(11) NOT NULL DEFAULT 0,
  `money` int(11) NOT NULL DEFAULT 0,
  `stock` int(11) NOT NULL DEFAULT 50,
  `posx` float NOT NULL,
  `posy` float NOT NULL DEFAULT 0,
  `posz` float NOT NULL DEFAULT 0,
  `posa` float NOT NULL DEFAULT 0,
  `posrx` float NOT NULL DEFAULT 0,
  `posry` float NOT NULL DEFAULT 0,
  `posrz` float NOT NULL DEFAULT 0,
  `restock` tinyint(4) NOT NULL DEFAULT 0,
  `vprice0` int(11) NOT NULL DEFAULT 0,
  `vprice1` int(11) NOT NULL DEFAULT 0,
  `vprice2` int(11) NOT NULL DEFAULT 0,
  `vprice3` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `vouchers`
--

CREATE TABLE `vouchers` (
  `id` int(11) NOT NULL,
  `code` int(11) NOT NULL DEFAULT 0,
  `vip` int(11) NOT NULL DEFAULT 0,
  `vip_time` int(11) NOT NULL DEFAULT 0,
  `money` int(11) NOT NULL DEFAULT 0,
  `gold` int(11) NOT NULL DEFAULT 0,
  `admin` varchar(16) NOT NULL DEFAULT 'None',
  `donature` varchar(16) NOT NULL DEFAULT 'None',
  `claim` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `vstorage`
--

CREATE TABLE `vstorage` (
  `ID` int(11) NOT NULL,
  `owner` int(11) NOT NULL DEFAULT 0,
  `money` int(11) NOT NULL DEFAULT 0,
  `redmoney` int(11) NOT NULL DEFAULT 0,
  `snack` int(11) NOT NULL DEFAULT 0,
  `sprunk` int(11) NOT NULL DEFAULT 0,
  `medicine` int(11) NOT NULL DEFAULT 0,
  `medkit` int(11) NOT NULL DEFAULT 0,
  `bandage` int(11) NOT NULL DEFAULT 0,
  `seed` int(11) NOT NULL DEFAULT 0,
  `material` int(11) NOT NULL DEFAULT 0,
  `marijuana` int(11) NOT NULL DEFAULT 0,
  `component` int(11) NOT NULL DEFAULT 0,
  `weapon1` int(11) DEFAULT 0,
  `ammo1` int(11) DEFAULT 0,
  `weapon2` int(11) DEFAULT 0,
  `ammo2` int(11) DEFAULT 0,
  `weapon3` int(11) DEFAULT 0,
  `ammo3` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `weaponsettings`
--

CREATE TABLE `weaponsettings` (
  `Owner` int(11) NOT NULL DEFAULT 0,
  `WeaponID` tinyint(4) NOT NULL DEFAULT 0,
  `PosX` float DEFAULT -0.116,
  `PosY` float DEFAULT 0.189,
  `PosZ` float DEFAULT 0.088,
  `RotX` float DEFAULT 0,
  `RotY` float DEFAULT 44.5,
  `RotZ` float DEFAULT 0,
  `Bone` tinyint(4) NOT NULL DEFAULT 1,
  `Hidden` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `workshop`
--

CREATE TABLE `workshop` (
  `id` int(11) NOT NULL,
  `owner` varchar(25) NOT NULL DEFAULT '-',
  `ownerid` int(11) NOT NULL,
  `posx` float NOT NULL DEFAULT 0,
  `posy` float NOT NULL DEFAULT 0,
  `posz` float NOT NULL DEFAULT 0,
  `component` int(11) NOT NULL DEFAULT 0,
  `material` int(11) NOT NULL DEFAULT 0,
  `money` int(11) NOT NULL DEFAULT 0,
  `name` varchar(26) NOT NULL DEFAULT '-',
  `status` int(11) NOT NULL DEFAULT 0,
  `price` int(11) NOT NULL DEFAULT 0,
  `employe0` varchar(25) NOT NULL DEFAULT '-',
  `employe1` varchar(25) NOT NULL DEFAULT '-',
  `employe2` varchar(25) NOT NULL DEFAULT '-'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `actors`
--
ALTER TABLE `actors`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `atms`
--
ALTER TABLE `atms`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `baju`
--
ALTER TABLE `baju`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `banneds`
--
ALTER TABLE `banneds`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `bisnis`
--
ALTER TABLE `bisnis`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`contactID`);

--
-- Indeks untuk tabel `crimerecord`
--
ALTER TABLE `crimerecord`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `deer_data`
--
ALTER TABLE `deer_data`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `dynamic_rusun`
--
ALTER TABLE `dynamic_rusun`
  ADD PRIMARY KEY (`rID`);

--
-- Indeks untuk tabel `flat`
--
ALTER TABLE `flat`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `flatroom`
--
ALTER TABLE `flatroom`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `flat_furniture`
--
ALTER TABLE `flat_furniture`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `flat_storage`
--
ALTER TABLE `flat_storage`
  ADD PRIMARY KEY (`itemID`);

--
-- Indeks untuk tabel `flat_structure`
--
ALTER TABLE `flat_structure`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `flat_weapon`
--
ALTER TABLE `flat_weapon`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `furnobject`
--
ALTER TABLE `furnobject`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `furnstore`
--
ALTER TABLE `furnstore`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `gates`
--
ALTER TABLE `gates`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `gstations`
--
ALTER TABLE `gstations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `historycall`
--
ALTER TABLE `historycall`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `houses`
--
ALTER TABLE `houses`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `lemari`
--
ALTER TABLE `lemari`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `lockers`
--
ALTER TABLE `lockers`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `loglogin`
--
ALTER TABLE `loglogin`
  ADD PRIMARY KEY (`no`);

--
-- Indeks untuk tabel `ores`
--
ALTER TABLE `ores`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `parks`
--
ALTER TABLE `parks`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `plants`
--
ALTER TABLE `plants`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `players`
--
ALTER TABLE `players`
  ADD PRIMARY KEY (`reg_id`);

--
-- Indeks untuk tabel `playerucp`
--
ALTER TABLE `playerucp`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `server`
--
ALTER TABLE `server`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `speedcameras`
--
ALTER TABLE `speedcameras`
  ADD PRIMARY KEY (`speedID`);

--
-- Indeks untuk tabel `suiteroom`
--
ALTER TABLE `suiteroom`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `suite_furniture`
--
ALTER TABLE `suite_furniture`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `suite_structure`
--
ALTER TABLE `suite_structure`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`tagId`);

--
-- Indeks untuk tabel `tollgate`
--
ALTER TABLE `tollgate`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `trees`
--
ALTER TABLE `trees`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `vehicle`
--
ALTER TABLE `vehicle`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `vehicle_object`
--
ALTER TABLE `vehicle_object`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `vstorage`
--
ALTER TABLE `vstorage`
  ADD PRIMARY KEY (`ID`);

--
-- Indeks untuk tabel `weaponsettings`
--
ALTER TABLE `weaponsettings`
  ADD PRIMARY KEY (`Owner`,`WeaponID`),
  ADD UNIQUE KEY `Owner` (`Owner`,`WeaponID`);

--
-- Indeks untuk tabel `workshop`
--
ALTER TABLE `workshop`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `baju`
--
ALTER TABLE `baju`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `banneds`
--
ALTER TABLE `banneds`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `contacts`
--
ALTER TABLE `contacts`
  MODIFY `contactID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `crimerecord`
--
ALTER TABLE `crimerecord`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `deer_data`
--
ALTER TABLE `deer_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `flat`
--
ALTER TABLE `flat`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `flatroom`
--
ALTER TABLE `flatroom`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `flat_furniture`
--
ALTER TABLE `flat_furniture`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `flat_storage`
--
ALTER TABLE `flat_storage`
  MODIFY `itemID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `flat_structure`
--
ALTER TABLE `flat_structure`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2236;

--
-- AUTO_INCREMENT untuk tabel `flat_weapon`
--
ALTER TABLE `flat_weapon`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `furnobject`
--
ALTER TABLE `furnobject`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1094;

--
-- AUTO_INCREMENT untuk tabel `furnstore`
--
ALTER TABLE `furnstore`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `gstations`
--
ALTER TABLE `gstations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `historycall`
--
ALTER TABLE `historycall`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `loglogin`
--
ALTER TABLE `loglogin`
  MODIFY `no` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `parks`
--
ALTER TABLE `parks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `players`
--
ALTER TABLE `players`
  MODIFY `reg_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `playerucp`
--
ALTER TABLE `playerucp`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `reports`
--
ALTER TABLE `reports`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `server`
--
ALTER TABLE `server`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=758460977;

--
-- AUTO_INCREMENT untuk tabel `suite_furniture`
--
ALTER TABLE `suite_furniture`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT untuk tabel `suite_structure`
--
ALTER TABLE `suite_structure`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `tags`
--
ALTER TABLE `tags`
  MODIFY `tagId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tollgate`
--
ALTER TABLE `tollgate`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `vehicle`
--
ALTER TABLE `vehicle`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `vehicle_object`
--
ALTER TABLE `vehicle_object`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `vstorage`
--
ALTER TABLE `vstorage`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
