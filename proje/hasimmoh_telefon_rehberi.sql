-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: localhost:3306
-- Üretim Zamanı: 02 Oca 2026, 10:49:25
-- Sunucu sürümü: 10.6.23-MariaDB-cll-lve-log
-- PHP Sürümü: 8.3.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `hasimmoh_telefon_rehberi`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `detay`
--

CREATE TABLE `detay` (
  `id` int(11) NOT NULL,
  `kisi_id` int(11) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `konum` varchar(100) DEFAULT NULL,
  `detay_bilgiler` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `detay`
--

INSERT INTO `detay` (`id`, `kisi_id`, `email`, `konum`, `detay_bilgiler`) VALUES
(1, 8, 'hasimmohebidden@gmail.coom', 'ElazÄ±ÄŸ', 'Admin'),
(8, 9, 'ahmet@gmail.com', 'Hatay', 'Tamirci'),
(9, 10, 'fatma@gmail.com', 'istanbul', 'Matematik Hocam'),
(14, 13, 'yok', 'Hatay', 'KÃ¼Ã§Ã¼k KardeÅŸim'),
(16, 16, 'irem@gmail.com', 'Erzurum', 'Yazilim muh'),
(17, 17, 'aylin@gmail.com', 'Istanbul', 'ArkadaÅŸÄ±m'),
(18, 18, 'efeeee@gmail.com', 'Gaziantep', 'Yurt '),
(19, 19, 'ali.bilal.mutlu@gmail.com', 'Erzincen', 'Yurt'),
(20, 20, 'yunus9817@gmail.coom', 'Malatya', 'Oda ArkadaÅŸÄ±m'),
(21, 21, 'modarxray@gmail,com', 'Hatay', 'Babam'),
(22, 22, 'zeynep@gmail.com', 'Hatay', 'Annem'),
(23, 23, 'altayebhashem@gmail.com', 'istanbul', 'Abim'),
(24, 24, 'yok', 'Hatay', 'KardeÅŸim'),
(25, 25, 'fatmasanverdi@gmail.com', 'Hatay', 'Aile'),
(26, 26, 'beyhannn@gmail.coom', 'Hatay', 'FizikHocam'),
(30, 32, 'fatmaa21@gmail.com', 'istanbul', 'Doktor'),
(36, 39, 'ahmet.yilmaz@gmail.com', 'Ä°stanbul', 'Ãœniversite arkadaÅŸÄ±'),
(37, 40, 'ayse.demir@gmail.com', 'Ankara', 'Ä°ÅŸ arkadaÅŸÄ±'),
(38, 41, 'mehmet.kaya@gmail.com', 'Ä°zmir', 'Kuzen'),
(39, 42, 'elif.celik@gmail.com', 'Bursa', 'KomÅŸu'),
(40, 43, 'can.aydin@gmail.com', 'Antalya', 'Spor salonundan'),
(41, 44, 'zeynep.koc@gmail.com', 'Konya', 'Lise arkadaÅŸÄ±'),
(42, 47, 'test@gmail.comm', 'test', 'test'),
(43, 49, 'berekeet@gmail.com', 'ElazÄ±ÄŸ', 'ArkadaÅŸÄ±m');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kisiler`
--

CREATE TABLE `kisiler` (
  `id` int(11) NOT NULL,
  `ad` varchar(50) NOT NULL,
  `soyad` varchar(50) NOT NULL,
  `telefon` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `kisiler`
--

INSERT INTO `kisiler` (`id`, `ad`, `soyad`, `telefon`) VALUES
(8, 'HaÅŸim', 'MohebÄ±dden', '05355168300'),
(9, 'Ahmet', 'YÄ±lmaz', '05246438755'),
(10, 'Fatma', 'Sulu', '05155356522'),
(13, 'Osman', 'Moheb?dden', 'yok'),
(16, 'Ä°rem', 'Ä°pek', '05789878422'),
(17, 'Aylin', 'Kaya', '05545155655'),
(18, 'Efe ', '(Bilmiyorum)', '0 545 214 79 27'),
(19, 'Ali Bilal', 'Mutlu', '0 534 525 01 07'),
(20, 'Yunus', '(Bilmiyorum)', '0 533 081 03 44'),
(21, 'Modar', 'MohebÄ±dden', '0 505 153 35 53'),
(22, 'Zeynep', 'MohebÄ±dden', '0 530 928 26 82'),
(23, 'Tayyip', 'MohebÄ±dden', '0 551 023 43 54'),
(24, 'Muammer', 'MohebÄ±dden', '0 326 503 51 31'),
(25, 'Fatma', 'Åžanverdi', '05155356521'),
(26, 'Beyhan', 'Åžanverdi', '05464677822'),
(32, 'fatma', 'girik', '05655451232'),
(39, 'Ahmet', 'YÄ±lmaz', '05321234567'),
(40, 'AyÅŸe', 'Demir', '05439876543'),
(41, 'Mehmet', 'Kaya', '05551239876'),
(42, 'Elif', 'Ã‡elik', '05071234598'),
(43, 'Can', 'AydÄ±n', '05619874563'),
(44, 'Zeynep', 'KoÃ§', '05349871234'),
(45, 'Mert', 'Åžahin', '05567891234'),
(46, 'Fatma', 'Ã–ztÃ¼rk', '05069874521'),
(47, 'Fatma', 'test', '00000000000'),
(49, 'Bereket', 'Isa', '05655451231');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `detay`
--
ALTER TABLE `detay`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kisi_id` (`kisi_id`);

--
-- Tablo için indeksler `kisiler`
--
ALTER TABLE `kisiler`
  ADD PRIMARY KEY (`id`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `detay`
--
ALTER TABLE `detay`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- Tablo için AUTO_INCREMENT değeri `kisiler`
--
ALTER TABLE `kisiler`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `detay`
--
ALTER TABLE `detay`
  ADD CONSTRAINT `detay_ibfk_1` FOREIGN KEY (`kisi_id`) REFERENCES `kisiler` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
