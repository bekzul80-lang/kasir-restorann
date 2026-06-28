-- ============================================
-- DATABASE: kasir_restoran
-- Jalankan script ini di phpMyAdmin / MySQL
-- ============================================

CREATE DATABASE IF NOT EXISTS kasir_restoran
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE kasir_restoran;

-- ==================== USERS ====================
CREATE TABLE IF NOT EXISTS users (
    id_user   INT(11) AUTO_INCREMENT PRIMARY KEY,
    username  VARCHAR(50) NOT NULL UNIQUE,
    password  VARCHAR(255) NOT NULL,
    role      ENUM('ADMIN','KASIR') NOT NULL DEFAULT 'KASIR'
);

-- ==================== KATEGORI ====================
CREATE TABLE IF NOT EXISTS kategori (
    id_kategori   INT(11) AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(50) NOT NULL
);

-- ==================== MENU ====================
CREATE TABLE IF NOT EXISTS menu (
    id_menu    INT(11) AUTO_INCREMENT PRIMARY KEY,
    nama_menu  VARCHAR(100) NOT NULL,
    harga      DECIMAL(10,0) NOT NULL,
    id_kategori INT(11) NOT NULL,
    FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori) ON DELETE CASCADE
);

-- ==================== PELANGGAN ====================
CREATE TABLE IF NOT EXISTS pelanggan (
    id_pelanggan   INT(11) AUTO_INCREMENT PRIMARY KEY,
    nama_pelanggan VARCHAR(100) NOT NULL,
    no_telepon     VARCHAR(15)
);

-- ==================== PESANAN ====================
CREATE TABLE IF NOT EXISTS pesanan (
    id_pesanan  INT(11) AUTO_INCREMENT PRIMARY KEY,
    tanggal     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_user     INT(11) NOT NULL,
    id_pelanggan INT(11) NOT NULL,
    total_harga DECIMAL(10,0) NOT NULL DEFAULT 0,
    FOREIGN KEY (id_user) REFERENCES users(id_user),
    FOREIGN KEY (id_pelanggan) REFERENCES pelanggan(id_pelanggan)
);

-- ==================== DETAIL PESANAN ====================
CREATE TABLE IF NOT EXISTS detail_pesanan (
    id_detail  INT(11) AUTO_INCREMENT PRIMARY KEY,
    id_pesanan INT(11) NOT NULL,
    id_menu    INT(11) NOT NULL,
    jumlah     INT(11) NOT NULL,
    subtotal   DECIMAL(10,0) NOT NULL,
    FOREIGN KEY (id_pesanan) REFERENCES pesanan(id_pesanan) ON DELETE CASCADE,
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
);

-- ==================== DATA AWAL ====================

-- User default: admin / admin123 & kasir / kasir123
INSERT INTO users (username, password, role) VALUES
    ('admin', 'admin123', 'ADMIN'),
    ('kasir1', 'kasir123', 'KASIR');

-- Kategori
INSERT INTO kategori (nama_kategori) VALUES
    ('Makanan Utama'),
    ('Minuman'),
    ('Dessert'),
    ('Snack');

-- Menu
INSERT INTO menu (nama_menu, harga, id_kategori) VALUES
    ('Nasi Goreng Spesial', 25000, 1),
    ('Mie Goreng', 20000, 1),
    ('Ayam Bakar', 35000, 1),
    ('Soto Ayam', 22000, 1),
    ('Rendang', 40000, 1),
    ('Es Teh Manis', 5000, 2),
    ('Es Jeruk', 8000, 2),
    ('Jus Alpukat', 15000, 2),
    ('Kopi Hitam', 7000, 2),
    ('Es Krim', 12000, 3),
    ('Pudding Coklat', 10000, 3),
    ('Pisang Goreng', 8000, 4),
    ('Kentang Goreng', 12000, 4);

-- Pelanggan
INSERT INTO pelanggan (nama_pelanggan, no_telepon) VALUES
    ('Umum / Walk-in', '-'),
    ('Budi Santoso', '08123456789'),
    ('Siti Rahayu', '08234567890'),
    ('Ahmad Fauzi', '08345678901');

-- ==================== SELESAI ====================
-- Akun login:
--   Admin   : username=admin,  password=admin123
--   Kasir   : username=kasir1, password=kasir123
