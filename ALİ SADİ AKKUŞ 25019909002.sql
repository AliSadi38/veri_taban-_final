-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 13 Haz 2026, 13:49:58
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `kutuphane`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kategoriler`
--

CREATE TABLE `kategoriler` (
  `KategoriID` int(11) NOT NULL,
  `KategoriAdi` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `kategoriler`
--

INSERT INTO `kategoriler` (`KategoriID`, `KategoriAdi`) VALUES
(1, 'Roman'),
(2, 'Bilim Kurgu'),
(3, 'Tarih'),
(4, 'Felsefe'),
(5, 'Psikoloji'),
(6, 'Biyografi'),
(7, 'Polisiye'),
(8, 'Fantastik'),
(9, 'Ekonomi'),
(10, 'Klasikler');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kitaplar`
--

CREATE TABLE `kitaplar` (
  `KitapID` int(11) NOT NULL,
  `KitapAdi` varchar(200) DEFAULT NULL,
  `SayfaSayisi` int(11) DEFAULT NULL,
  `YazarID` int(11) DEFAULT NULL,
  `KategoriID` int(11) DEFAULT NULL,
  `YayineviID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `kitaplar`
--

INSERT INTO `kitaplar` (`KitapID`, `KitapAdi`, `SayfaSayisi`, `YazarID`, `KategoriID`, `YayineviID`) VALUES
(1, 'İnce Memed', 352, 1, 2, 1),
(2, 'Tutunamayanlar', 152, 1, 1, 1),
(3, 'Kürk Mantolu Madonna', 687, 2, 10, 2),
(4, 'Saatleri Ayarlama Enstitüsü', 840, 2, 10, 2),
(5, 'Masumiyet Müzesi', 1026, 3, 8, 3),
(6, 'Mai Ve Siyah', 412, 5, 3, 6),
(7, 'Çalıkuşu', 160, 6, 1, 4),
(8, 'Dokuzuncu Hariciye Koğuşu', 268, 6, 1, 4),
(9, '72. Koğuş', 104, 8, 1, 1),
(10, 'Puslu Kıtalar Atlası', 380, 9, 2, 3);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `oduncalanlar`
--

CREATE TABLE `oduncalanlar` (
  `OduncID` int(11) NOT NULL,
  `KisiAdSoyad` varchar(100) DEFAULT NULL,
  `KitapID` int(11) DEFAULT NULL,
  `OduncTarihi` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `oduncalanlar`
--

INSERT INTO `oduncalanlar` (`OduncID`, `KisiAdSoyad`, `KitapID`, `OduncTarihi`) VALUES
(1, 'Ali Sadi', 1, '2026-05-01'),
(2, 'Safe İçbudak ', 3, '2026-05-05'),
(3, 'Furkan Genç', 5, '2026-05-12'),
(4, 'Furkan Dayan', 2, '2026-05-15'),
(5, 'Berk Bilgin', 7, '2026-05-20'),
(6, 'Berat Özdemir', 10, '2026-06-02'),
(7, 'Lionel Messi', 4, '2026-06-05'),
(8, 'Elif Ozturk', 6, '2026-06-10'),
(9, 'Burak Aydin', 8, '2026-06-15'),
(10, 'Cemre Arslan', 9, '2026-06-20');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `yayinevleri`
--

CREATE TABLE `yayinevleri` (
  `YayineviID` int(11) NOT NULL,
  `YayineviAdi` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `yayinevleri`
--

INSERT INTO `yayinevleri` (`YayineviID`, `YayineviAdi`) VALUES
(1, 'Can Yayinlari'),
(2, 'Is Bankasi Kultur Yayinlari'),
(3, 'Ithaki Yayinlari'),
(4, 'Yapi Kredi Yayinlari'),
(5, 'Pegasus Yayinlari'),
(6, 'Alfa Yayinlari'),
(7, 'Iletisim Yayinlari'),
(8, 'Destek Yayinlari'),
(9, 'Kirmizi Kedi Yayinlari'),
(10, 'Dogan Kitap');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `yazarlar`
--

CREATE TABLE `yazarlar` (
  `YazarID` int(11) NOT NULL,
  `YazarAdSoyad` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `yazarlar`
--

INSERT INTO `yazarlar` (`YazarID`, `YazarAdSoyad`) VALUES
(1, 'Yaşar Kemal'),
(2, 'Oğuz Atay'),
(3, 'Sabahattin Ali'),
(4, 'Ahmet Hamdi Tanpınar'),
(5, 'Orhan Pamuk'),
(6, 'Halit Ziya Uşaklıgil'),
(7, 'Reşat Nuri Güntekin'),
(8, 'Peyami Safa'),
(9, 'Orhan Kemal'),
(10, 'İhsan Oktay Anar');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `kategoriler`
--
ALTER TABLE `kategoriler`
  ADD PRIMARY KEY (`KategoriID`);

--
-- Tablo için indeksler `kitaplar`
--
ALTER TABLE `kitaplar`
  ADD PRIMARY KEY (`KitapID`),
  ADD KEY `YazarID` (`YazarID`),
  ADD KEY `KategoriID` (`KategoriID`),
  ADD KEY `YayineviID` (`YayineviID`);

--
-- Tablo için indeksler `oduncalanlar`
--
ALTER TABLE `oduncalanlar`
  ADD PRIMARY KEY (`OduncID`),
  ADD KEY `KitapID` (`KitapID`);

--
-- Tablo için indeksler `yayinevleri`
--
ALTER TABLE `yayinevleri`
  ADD PRIMARY KEY (`YayineviID`);

--
-- Tablo için indeksler `yazarlar`
--
ALTER TABLE `yazarlar`
  ADD PRIMARY KEY (`YazarID`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `kategoriler`
--
ALTER TABLE `kategoriler`
  MODIFY `KategoriID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Tablo için AUTO_INCREMENT değeri `kitaplar`
--
ALTER TABLE `kitaplar`
  MODIFY `KitapID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Tablo için AUTO_INCREMENT değeri `oduncalanlar`
--
ALTER TABLE `oduncalanlar`
  MODIFY `OduncID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Tablo için AUTO_INCREMENT değeri `yayinevleri`
--
ALTER TABLE `yayinevleri`
  MODIFY `YayineviID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Tablo için AUTO_INCREMENT değeri `yazarlar`
--
ALTER TABLE `yazarlar`
  MODIFY `YazarID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `kitaplar`
--
ALTER TABLE `kitaplar`
  ADD CONSTRAINT `kitaplar_ibfk_1` FOREIGN KEY (`YazarID`) REFERENCES `yazarlar` (`YazarID`),
  ADD CONSTRAINT `kitaplar_ibfk_2` FOREIGN KEY (`KategoriID`) REFERENCES `kategoriler` (`KategoriID`),
  ADD CONSTRAINT `kitaplar_ibfk_3` FOREIGN KEY (`YayineviID`) REFERENCES `yayinevleri` (`YayineviID`);

--
-- Tablo kısıtlamaları `oduncalanlar`
--
ALTER TABLE `oduncalanlar`
  ADD CONSTRAINT `oduncalanlar_ibfk_1` FOREIGN KEY (`KitapID`) REFERENCES `kitaplar` (`KitapID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
