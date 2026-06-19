<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
include 'config/database.php';

$id_produk = isset($_GET['id']) ? intval($_GET['id']) : 0;

$query = "SELECT produk.*, kategori.nama_kategori 
          FROM produk 
          INNER JOIN kategori ON produk.id_kategori = kategori.id_kategori 
          WHERE produk.id_produk = $id_produk";

$result = mysqli_query($conn, $query);
$produk = mysqli_fetch_assoc($result);

if (!$produk) {
    echo "<div class='container mt-5'><div class='alert alert-danger text-center'>Produk tidak ditemukan!</div></div>";
    exit;
}

$gambar_produk = "https://images.unsplash.com/photo-1531297484001-80022131f5a1?w=800"; // Default Laptop
if (strpos(strtolower($produk['nama_kategori']), 'smartphone') !== false || strpos(strtolower($produk['nama_kategori']), 'hp') !== false) {
    $gambar_produk = "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=800"; // Default HP
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= $produk['nama_produk']; ?> - Detail Spesifikasi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f8fafc; }
        .card-detail { 
            border: none; 
            border-radius: 28px; 
            box-shadow: 0 20px 40px rgba(0,0,0,0.06); 
            overflow: hidden; 
        }
        .img-panel {
            background: linear-gradient(135deg, #e2e8f0 0%, #cbd5e1 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px;
        }
        .img-panel img {
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
            transition: transform 0.5s ease;
        }
        .img-panel img:hover {
            transform: scale(1.03);
        }
        .spec-box {
            background-color: #f8fafc;
            border-left: 5px solid #4f46e5;
            padding: 20px;
            border-radius: 0 12px 12px 0;
            line-height: 1.8;
        }
    </style>
</head>
<body>

<div class="container py-5">
    <div class="mb-4">
        <button onclick="history.back()" class="btn btn-light fw-semibold text-secondary shadow-sm px-4">
            <i class="bi bi-arrow-left me-2"></i> Kembali ke Hasil Peringkat
        </button>
    </div>

    <div class="card card-detail bg-white">
        <div class="row g-0">
            <div class="col-lg-5 img-panel">
                <img src="<?= $gambar_produk; ?>" alt="<?= $produk['nama_produk']; ?>" class="img-fluid">
            </div>

            <div class="col-lg-7 p-4 p-md-5 d-flex flex-column justify-content-between">
                <div>
                    <span class="badge bg-primary-subtle text-primary text-uppercase px-3 py-2 rounded-pill fw-semibold mb-3">
                        <i class="bi bi-tag-fill me-1"></i> <?= $produk['nama_kategori']; ?>
                    </span>
                    <h1 class="fw-bold text-dark mb-1"><?= $produk['nama_produk']; ?></h1>
                    <h2 class="text-danger fw-bold display-6 mb-4">Rp <?= number_format($produk['harga'], 0, ',', '.'); ?></h2>
                    
                    <hr class="my-4 opacity-50">
                    
                    <h5 class="fw-bold text-dark mb-3"><i class="bi bi-cpu me-2 text-primary"></i>Spesifikasi Perangkat :</h5>
                    <div class="spec-box text-secondary shadow-sm">
                        <p class="mb-0" style="white-space: pre-line;">
                            <?= $produk['spesifikasi']; ?>
                        </p>
                    </div>
                </div>

                <div class="mt-5">
                    <div class="p-3 bg-light rounded-4 d-flex align-items-center justify-content-between flex-wrap gap-3">
                        <div class="d-flex align-items-center gap-2">
                            <i class="bi bi-check-circle-fill text-success fs-4"></i>
                            <span class="small text-muted">Lulus validasi kalkulasi kecocokan kriteria skoring.</span>
                        </div>
                        <a href="index.php" class="btn btn-primary fw-semibold px-4 rounded-3"><i class="bi bi-arrow-repeat me-1"></i> Tes Produk Lain</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>