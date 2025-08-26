-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 18, 2024 at 07:54 PM
-- Server version: 10.4.11-MariaDB
-- PHP Version: 7.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `motorrent`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `UserName` varchar(100) NOT NULL,
  `Password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `UserName`, `Password`) VALUES
(1, 'admin', 'e10adc3949ba59abbe56e057f20f883e'),
(2, 'fajar', '*6BB4837EB74329105EE4568DDA7DC67ED2CA2AD9');

-- --------------------------------------------------------

--
-- Table structure for table `tblbooking`
--

CREATE TABLE `tblbooking` (
  `id` int(11) NOT NULL,
  `userEmail` varchar(100) DEFAULT NULL,
  `VehicleId` int(11) DEFAULT NULL,
  `FromDate` varchar(20) DEFAULT NULL,
  `ToDate` varchar(20) DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblbooking`
--

INSERT INTO `tblbooking` (`id`, `userEmail`, `VehicleId`, `FromDate`, `ToDate`, `message`, `Status`, `PostingDate`) VALUES
(1, 'Hariyantofajar30@yahoo.co.id', 4, '15022020', '17022020', '2 Hari', 1, '2020-02-24 15:49:51'),
(2, 'fajar.fadloli@yahoo.co.id', 3, '02022020', '03022020', '1 Hari', 1, '2020-02-25 13:56:23'),
(3, 'fajar.fadloli@yahoo.co.id', 5, '30/05/2024', '03/06/2024', '1 bang', 0, '2024-07-18 17:33:31');

-- --------------------------------------------------------

--
-- Table structure for table `tblbrands`
--

CREATE TABLE `tblbrands` (
  `id` int(11) NOT NULL,
  `BrandName` varchar(120) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblbrands`
--

INSERT INTO `tblbrands` (`id`, `BrandName`) VALUES
(1, 'Yamaha'),
(2, 'Honda');

-- --------------------------------------------------------

--
-- Table structure for table `tblcontactusquery`
--

CREATE TABLE `tblcontactusquery` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `EmailId` varchar(120) DEFAULT NULL,
  `ContactNumber` char(15) DEFAULT NULL,
  `Message` longtext DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblcontactusquery`
--

INSERT INTO `tblcontactusquery` (`id`, `name`, `EmailId`, `ContactNumber`, `Message`, `PostingDate`, `status`) VALUES
(1, 'hariyanto', 'Hariyantofajar30@yahoo.co.id', '081293671093', 'Hello ', '2020-02-25 15:01:04', NULL),
(3, 'fajar', 'fajar.fadloli@yahoo.co.id', '081293671094', 'Haii', '2020-02-25 15:08:12', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblpages`
--

CREATE TABLE `tblpages` (
  `id` int(11) NOT NULL,
  `PageName` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL,
  `detail` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblpages`
--

INSERT INTO `tblpages` (`id`, `PageName`, `type`, `detail`) VALUES
(1, 'About Us', 'aboutus', '<section class=\"about\" id=\"about\">\r\n	      <div class=\"container\">\r\n	        <div class=\"row\">\r\n	          <div class=\"col-md-12\">\r\n	            \r\n	            <hr>\r\n	          </div>\r\n	        </div>\r\n	        <div class=\"row\">\r\n	          <div class=\"col-xs-6\">\r\n	            <p>Motorent adalah sebuah website yang dikhususkan untuk orang-orang yang baru mendatangi mendatangi sebuah daerah dan memerlukan sarana transportasi yang murah dan safety\r\n	                </p>\r\n	          </div>\r\n	          <div class=\"col-xs-6\">\r\n	            <p>Website ini diharapkan dapat memberikan kemudahan kepada penyewa motor dan yang mensewakan motor untuk bertemu dan memudahkan untuk proses sewa menyewa</p>\r\n	          </div>\r\n	        </div>\r\n	      </div>\r\n	    </section>');

-- --------------------------------------------------------

--
-- Table structure for table `tblsubscribers`
--

CREATE TABLE `tblsubscribers` (
  `id` int(11) NOT NULL,
  `SubscriberEmail` varchar(120) DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblsubscribers`
--

INSERT INTO `tblsubscribers` (`id`, `SubscriberEmail`, `PostingDate`) VALUES
(1, 'fajar.fadloli@yahoo.co.id', '2020-02-19 05:38:42');

-- --------------------------------------------------------

--
-- Table structure for table `tbltestimonial`
--

CREATE TABLE `tbltestimonial` (
  `id` int(11) NOT NULL,
  `UserEmail` varchar(100) NOT NULL,
  `Testimonial` mediumtext NOT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbltestimonial`
--

INSERT INTO `tbltestimonial` (`id`, `UserEmail`, `Testimonial`, `PostingDate`, `status`) VALUES
(1, 'fajar.fadloli@yahoo.co.id', 'What a nice Motor', '2020-02-18 13:10:13', 1),
(2, 'fajar.fadloli@yahoo.co.id', 'ganteng', '2021-03-15 17:42:24', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tblusers`
--

CREATE TABLE `tblusers` (
  `id` int(11) NOT NULL,
  `FullName` varchar(120) DEFAULT NULL,
  `EmailId` varchar(100) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL,
  `ContactNo` char(15) DEFAULT NULL,
  `dob` varchar(100) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `City` varchar(100) DEFAULT NULL,
  `Country` varchar(100) DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblusers`
--

INSERT INTO `tblusers` (`id`, `FullName`, `EmailId`, `Password`, `ContactNo`, `dob`, `Address`, `City`, `Country`, `RegDate`, `UpdationDate`) VALUES
(1, 'fajar', 'fajar.fadloli@yahoo.co.id', 'e10adc3949ba59abbe56e057f20f883e', '081293671094', NULL, NULL, NULL, NULL, '2020-02-18 13:08:48', NULL),
(2, 'admin', 'admin@test.com', 'e10adc3949ba59abbe56e057f20f883e', '081293671094', NULL, NULL, NULL, NULL, '2020-02-18 15:42:17', NULL),
(3, 'hariyanto', 'Hariyantofajar30@yahoo.co.id', 'c33367701511b4f6020ec61ded352059', '081293671093', NULL, NULL, NULL, NULL, '2020-02-24 06:43:50', '2020-02-24 06:45:46');

-- --------------------------------------------------------

--
-- Table structure for table `tblvehicles`
--

CREATE TABLE `tblvehicles` (
  `id` int(11) NOT NULL,
  `VehiclesTitle` varchar(150) DEFAULT NULL,
  `VehiclesBrand` int(11) DEFAULT NULL,
  `VehiclesOverview` longtext DEFAULT NULL,
  `PricePerDay` int(11) DEFAULT NULL,
  `FuelType` varchar(100) DEFAULT NULL,
  `ModelYear` int(6) DEFAULT NULL,
  `SeatingCapacity` int(11) DEFAULT NULL,
  `Vimage1` varchar(120) DEFAULT NULL,
  `Vimage2` varchar(120) DEFAULT NULL,
  `Vimage3` varchar(120) DEFAULT NULL,
  `Vimage4` varchar(120) DEFAULT NULL,
  `Vimage5` varchar(120) DEFAULT NULL,
  `Manual` int(11) DEFAULT NULL,
  `Otomatis` int(11) DEFAULT NULL,
  `RemDepanCakram` int(11) DEFAULT NULL,
  `RemDepanTromol` int(11) DEFAULT NULL,
  `RemBelakangCakram` int(11) DEFAULT NULL,
  `RemBelakangTromol` int(11) DEFAULT NULL,
  `SOHC` int(11) DEFAULT NULL,
  `Injection` int(11) DEFAULT NULL,
  `ElektrikStarter` int(11) DEFAULT NULL,
  `Tubeless` int(11) DEFAULT NULL,
  `RegDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblvehicles`
--

INSERT INTO `tblvehicles` (`id`, `VehiclesTitle`, `VehiclesBrand`, `VehiclesOverview`, `PricePerDay`, `FuelType`, `ModelYear`, `SeatingCapacity`, `Vimage1`, `Vimage2`, `Vimage3`, `Vimage4`, `Vimage5`, `Manual`, `Otomatis`, `RemDepanCakram`, `RemDepanTromol`, `RemBelakangCakram`, `RemBelakangTromol`, `SOHC`, `Injection`, `ElektrikStarter`, `Tubeless`, `RegDate`, `UpdationDate`) VALUES
(3, 'Jupiter MX', 1, 'Mesin : Tipe Mesin    :    4 Langkah, 4 Valve SOHC, Berpendingin Cairan \r\nJumlah / Posisi Silinder    :    Cylinder Tunggal / Tegak \r\nVolume Silinder    :    134,4 cc \r\nDiameter x Langkah    :    54,0 x 58,7 mm \r\nPerbandingan Kompresi    :    10,9 : 1 \r\nDaya Maksimum    :    9.21 kW / 8500 rpm \r\nTorsi Maksimum    :    12.14 Nm / 6000 rpm \r\nSistem Starter    :    Electric Starter dan Kick Starter \r\nSistem Pelumasan    :    Basah \r\nKapasitas Oli Mesin    :    Total : 1,15 Liter / Penggantian Berkala : 0,94 Liter \r\nSistim Bahan Bakar    :    Karburator BS25-58 x 1 \r\nTipe Kopling    :    Basah, Kopling manual, Multiplat \r\nTipe Transmisi    :    (Spoke : Rotary, CW : Seesaw), 4 Kecepatan \r\nPola Pengoperasian Transmisi    :    1-N-2-3-4-5 \r\n\r\nDimensi : \r\nP x L x T    :    1.960 mm x 695 mm x 1.080 mm \r\nJarak Sumbu Roda    :    1.245 mm \r\nJarak Terendah Ke Tanah    :    140 mm \r\nTinggi Tempat Duduk    :    770 mm \r\nBerat Isi    :    109 Kg \r\nKapasitas Tangki Bensin    :    4 Liter \r\n\r\nChasis : \r\nTipe Rangka    :    Diamond \r\nSuspensi Depan    :    Teleskopik \r\nSuspensi Belakang    :    Lengan Ayun, Suspensi Monocross \r\nBan Depan    :    70/90-17M/C 33P \r\nBan Belakang    :    100/70-17M/C 49P\r\n', 70000, 'Premium', 2013, 2, 'mx.jpg', 'mx.jpg', 'mx.jpg', 'mx.jpg', 'mx.jpg', 1, NULL, 1, NULL, 1, NULL, 1, NULL, 1, 1, '2020-02-18 17:26:11', NULL),
(4, 'Beat FI', 2, 'Tipe Mesin	4 langkah SOHC pendingin kipas\r\nDiameter x Langkah	50 mm x 55 mm\r\nKapasitas Mesin	108 cc\r\nPerbandingan Kompresi	9,2:1\r\nTenaga Maksimum	8,4 dk / 8.000 rpm\r\nTorsi Puncak	8,68 Nm / 6.500 rpm\r\nSistem Bahan Bakar	Injeksi (PGM-FI)\r\nKapasitas tangki bensin	3,7 liter\r\nKapasitas peluma mesin	0,8 liter pada penggantian periodik\r\nTransmisi	Otomatis, V Matic\r\nSistem pengapian	Full Transisterized, Baterai\r\nKelistrikan	Baterai 12 V-3Ah (tipe MF)\r\nSasis\r\nPanjang x Lebar x Tinggi	1.863 x 675 x 1.072 mm\r\nJarak sumbu roda	1.255 mm\r\nJarak terendah ke tanah	140 mm\r\nBerat kosong	93 kg\r\nSuspensi depan	Teleskopik\r\nSuspensi belakang	Lengan ayun dengan shock breaker tunggal\r\nUkuran ban depan	80/90-14 M/C 40 P\r\nUkuran ban belakang	90/90-14 M/C 46 P\r\nRem depan	Cakram hidrolik dengan piston tunggal\r\nRem belakang	Tromol', 75000, 'Premium', 2013, 2, 'beat.jpg', 'beat.jpg', 'beat.jpg', 'beat.jpg', 'beat.jpg', NULL, 1, 1, NULL, NULL, NULL, 1, 1, 1, 1, '2020-02-18 17:35:27', NULL),
(5, 'Vario Techno 125', 2, 'Panjang X lebar X tinggi : 1.918 x 689 x 1.103 mm\r\n    Jarak Sumbu Roda : 1.281 mm\r\n    Jarak terendah ke tanah : 128 mm\r\n    Berat kosong : 112 kg\r\n    Tipe rangka : Tulang punggung\r\n    Tipe suspensi depan : Teleskopik\r\n    Tipe suspensi belakang : Lengan ayun dengan shockbreaker tunggal\r\n    Ukuran ban depan : 80/90 - 14 M/C 40P\r\n    Ukuran ban belakang : 90/90 - 14 M/C 46P\r\n    Kapasitas tangki bahan bakar : 5,5 liter\r\n    Tipe mesin : 4 langkah, SOHC\r\n    Diameter x langkah : 52,4 x 57,9 mm\r\n    Volume langkah : 124,8 cc\r\n    Perbandingan Kompresi : 11,0 : 1\r\n    Daya Maksimum : 11.3 PS / 8.500 rpm\r\n    Torsi Maksimum : 1.1 kgf.m / 5.000 rpm\r\n    Kapasitas Minyak Pelumas Mesin : 0,8 liter pada penggantian periodik\r\n    Kopling Otomatis : Otomatis, sentrifugal, tipe kering\r\n    Gigi Transmsi : Otomatis, V-Matic\r\n    Pola Pengoperan Gigi : -\r\n    Starter : Pedal & elektrik\r\n    Aki : 12 V - 5 A.h (tipe MF)\r\n    Busi : ND U22EPR-9, NGK CPR7EA-9\r\n    Sistem Pengapian : Full Transisterize, Baterai', 80000, 'Premium', 2013, 2, 'vario.jpg', 'vario.jpg', 'vario.jpg', 'vario.jpg', 'vario.jpg', NULL, 1, 1, NULL, NULL, NULL, 1, 1, 1, 1, '2020-02-25 19:12:38', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblbooking`
--
ALTER TABLE `tblbooking`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblbrands`
--
ALTER TABLE `tblbrands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblcontactusquery`
--
ALTER TABLE `tblcontactusquery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblpages`
--
ALTER TABLE `tblpages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblsubscribers`
--
ALTER TABLE `tblsubscribers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbltestimonial`
--
ALTER TABLE `tbltestimonial`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblusers`
--
ALTER TABLE `tblusers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblvehicles`
--
ALTER TABLE `tblvehicles`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblbooking`
--
ALTER TABLE `tblbooking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblbrands`
--
ALTER TABLE `tblbrands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblcontactusquery`
--
ALTER TABLE `tblcontactusquery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblpages`
--
ALTER TABLE `tblpages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblsubscribers`
--
ALTER TABLE `tblsubscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbltestimonial`
--
ALTER TABLE `tbltestimonial`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblusers`
--
ALTER TABLE `tblusers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblvehicles`
--
ALTER TABLE `tblvehicles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
