<?php
/*
|--------------------------------------------------------------------------
| Database Configuration
|--------------------------------------------------------------------------
| Smart Product Recommendation
|--------------------------------------------------------------------------
*/

$host     = "localhost";
$username = "root";
$password = "";
$database = "db_scoring";

// Membuat koneksi
$conn = mysqli_connect($host, $username, $password, $database);

// Cek koneksi
if (!$conn) {
    die("Koneksi database gagal : " . mysqli_connect_error());
}

// Mengatur charset agar mendukung karakter UTF-8
mysqli_set_charset($conn, "utf8mb4");

// Mengatur timezone Indonesia
date_default_timezone_set("Asia/Jakarta");