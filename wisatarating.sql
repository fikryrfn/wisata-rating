-- =============================================
-- DATABASE: wisatarating
-- Jalankan file ini di phpMyAdmin XAMPP
-- =============================================

CREATE DATABASE IF NOT EXISTS wisatarating CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE wisatarating;

-- Tabel users (untuk login & register)
CREATE TABLE IF NOT EXISTS users (
  id       INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50)  NOT NULL UNIQUE,
  email    VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabel ulasan (untuk menyimpan ulasan wisatawan)
CREATE TABLE IF NOT EXISTS ulasan (
  id      INT AUTO_INCREMENT PRIMARY KEY,
  dest_id INT          NOT NULL,
  nama    VARCHAR(100) NOT NULL,
  rating  TINYINT      NOT NULL CHECK (rating BETWEEN 1 AND 5),
  isi     TEXT         NOT NULL,
  tanggal DATETIME     DEFAULT CURRENT_TIMESTAMP
);
