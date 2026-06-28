# Kasir Restoran - Aplikasi Java Swing

Aplikasi kasir restoran berbasis Java Swing dengan koneksi MySQL.

---

## Fitur Utama

| Modul | Fitur |
|---|---|
| Login | Auth user dengan role ADMIN / KASIR |
| Transaksi | Pilih menu, tambah ke keranjang, proses bayar, cetak struk |
| Pesanan | Lihat riwayat semua pesanan + detail item |
| Menu | CRUD data menu makanan & minuman |
| Kategori | CRUD kategori menu |
| Pelanggan | CRUD data pelanggan |
| Users | CRUD user (hanya ADMIN) |

---

## Persyaratan

- Java JDK 11 atau lebih baru
- IntelliJ IDEA (Community / Ultimate)
- MySQL Server 5.7+ / MariaDB
- MySQL Connector/J (JDBC Driver)

---

## Cara Setup

### 1. Buat Database
Buka phpMyAdmin atau MySQL Workbench, lalu jalankan file:
```
database.sql
```
Ini akan membuat database `kasir_restoran` beserta tabel dan data awal.

### 2. Import Proyek ke IntelliJ IDEA
1. Buka IntelliJ IDEA
2. **File → Open** → pilih folder `KasirRestoran`
3. Klik **OK**

### 3. Tambahkan MySQL Connector (JDBC Driver)
1. Download **MySQL Connector/J** dari: https://dev.mysql.com/downloads/connector/j/
2. Di IntelliJ: **File → Project Structure → Libraries**
3. Klik **+** → **Java** → pilih file `.jar` MySQL Connector
4. Klik **OK → Apply**

Atau dengan Maven, tambahkan di `pom.xml`:
```xml
<dependency>
    <groupId>mysql</groupId>
    <artifactId>mysql-connector-java</artifactId>
    <version>8.0.33</version>
</dependency>
```

### 4. Konfigurasi Koneksi Database
Edit file: `src/kasirrestoran/util/DatabaseConnection.java`
```java
private static final String HOST = "localhost";     // host MySQL kamu
private static final String PORT = "3306";           // port MySQL
private static final String DATABASE = "kasir_restoran";
private static final String USERNAME = "root";       // username MySQL
private static final String PASSWORD = "";           // password MySQL
```

### 5. Set Main Class
1. **Run → Edit Configurations**
2. Klik **+** → **Application**
3. Main class: `kasirrestoran.Main`
4. Klik **OK**

### 6. Jalankan Aplikasi
Tekan **Shift + F10** atau klik tombol ▶ Run

---

## Akun Login Default

| Role | Username | Password |
|---|---|---|
| Admin | admin | admin123 |
| Kasir | kasir1 | kasir123 |

---

## Struktur Proyek

```
KasirRestoran/
├── src/
│   └── kasirrestoran/
│       ├── Main.java              ← Entry point
│       ├── model/
│       │   ├── Users.java
│       │   ├── Pelanggan.java
│       │   ├── Kategori.java
│       │   ├── Menu.java
│       │   ├── Pesanan.java
│       │   └── DetailPesanan.java
│       ├── dao/
│       │   ├── UsersDAO.java
│       │   ├── PelangganDAO.java
│       │   ├── KategoriDAO.java
│       │   ├── MenuDAO.java
│       │   ├── PesananDAO.java
│       │   └── DetailPesananDAO.java
│       ├── ui/
│       │   ├── LoginFrame.java
│       │   ├── MainFrame.java
│       │   ├── TransaksiPanel.java
│       │   ├── PesananPanel.java
│       │   ├── MenuPanel.java
│       │   ├── KategoriPanel.java
│       │   ├── PelangganPanel.java
│       │   └── UsersPanel.java
│       └── util/
│           ├── DatabaseConnection.java
│           └── Session.java
└── database.sql
```

---

## Arsitektur

Aplikasi menggunakan pola **DAO (Data Access Object)**:
- **Model** → representasi data / tabel database
- **DAO** → operasi CRUD ke database
- **UI** → tampilan Swing
- **Util** → helper (koneksi DB, session login)
