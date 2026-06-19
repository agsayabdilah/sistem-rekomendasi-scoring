<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
include 'config/database.php';

// Mengambil data dan membersihkan spasi tak sengaja dengan trim()
$kategori   = isset($_GET['kategori']) ? trim($_GET['kategori']) : '';
$budget     = isset($_GET['budget']) ? intval($_GET['budget']) : 0;
$kebutuhan  = isset($_GET['kebutuhan']) ? trim($_GET['kebutuhan']) : '';
$brand      = isset($_GET['brand']) ? mysqli_real_escape_string($conn, trim($_GET['brand'])) : '';

// Mengambil produk berdasarkan kategori yang dipilih
$query = "SELECT * FROM produk WHERE id_kategori = '$kategori'";
$result = mysqli_query($conn, $query);

$list_rekomendasi = [];

while ($row = mysqli_fetch_assoc($result)) {
    $score = 0;
    $analisis_skor = [];

    // 1. SKOR KATEGORI (Bobot: 40)
    $score += 40;
    $analisis_skor[] = "Kategori Sesuai (+40)";

    // 2. SKOR BUDGET (Bobot: 30)
    if ($row['harga'] <= $budget) {
        $score += 30;
        $analisis_skor[] = "Budget Masuk (+30)";
    } else {
        $analisis_skor[] = "Over Budget (+0)";
    }

    // 3. SKOR SPESIFIKASI KEBUTUHAN (Bobot: 30)
    $spek = strtolower($row['spesifikasi']);
    $cocok_kebutuhan = false;

    // Kata kunci yang sudah disaring ketat (menghindari kata umum 'ram' / 'gb')
    if ($kebutuhan == 'gaming') {
        if (strpos($spek, 'rtx') !== false || strpos($spek, 'gtx') !== false || strpos($spek, 'ryzen 7') !== false || strpos($spek, 'core i7') !== false || strpos($spek, 'snapdragon 8') !== false || strpos($spek, 'dimensity 9') !== false) {
            $cocok_kebutuhan = true;
        }
    } elseif ($kebutuhan == 'editing') {
        if (strpos($spek, 'oled') !== false || strpos($spek, '16gb ram') !== false || strpos($spek, 'prores') !== false || strpos($spek, 'retina') !== false || strpos($spek, 'vga') !== false) {
            $cocok_kebutuhan = true;
        }
    } elseif ($kebutuhan == 'kuliah') {
        if (strpos($spek, 'core i3') !== false || strpos($spek, 'ryzen 3') !== false || strpos($spek, 'slim') !== false || strpos($spek, 'ringan') !== false || strpos($spek, 'baterai awet') !== false) {
            $cocok_kebutuhan = true;
        }
    } elseif ($kebutuhan == 'kerja') {
        // Ditambahkan kata kunci khas iPhone/Apple (ios, bionic) agar smartphone kerja juga terdeteksi optimal
        if (strpos($spek, 'core i5') !== false || strpos($spek, 'ryzen 5') !== false || strpos($spek, 'ssd') !== false || strpos($spek, 'ios') !== false || strpos($spek, 'bionic') !== false || strpos($spek, 'office') !== false) {
            $cocok_kebutuhan = true;
        }
    }

    if ($cocok_kebutuhan) {
        $score += 30;
        $analisis_skor[] = "Spek Cocok (+30)";
    } else {
        $analisis_skor[] = "Spek Kurang Pas (+0)";
    }

    // 4. BONUS MUTLAK BRAND/MEREK (Bobot: 100)
    // Mengecek ke kolom 'nama_produk' atau kolom 'merek' jika ada di database Anda
    $nama_produk_lower = strtolower($row['nama_produk']);
    $brand_lower = strtolower($brand);
    $merek_db_lower = isset($row['merek']) ? strtolower($row['merek']) : '';

    if (!empty($brand) && (strpos($nama_produk_lower, $brand_lower) !== false || strpos($merek_db_lower, $brand_lower) !== false)) {
        $score += 100; // Boost masif agar brand pilihan user mutlak menang dan naik ke atas
        $analisis_skor[] = "Merek Pilihan (+100)";
    }

    $row['total_skor'] = $score;
    $row['detail_skor'] = implode(" | ", $analisis_skor);
    $list_rekomendasi[] = $row;
}

// Mengurutkan produk berdasarkan total skor terbesar
usort($list_rekomendasi, function($a, $b) {
    return $b['total_skor'] <=> $a['total_skor'];
});
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hasil Analisis Rekomendasi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f4f6f9; }
        .card-produk { 
            border: none; 
            border-radius: 20px; 
            box-shadow: 0 4px 18px rgba(0,0,0,0.04); 
            transition: all 0.3s ease;
        }
        .card-produk:hover { 
            transform: translateY(-5px); 
            box-shadow: 0 12px 25px rgba(0,0,0,0.09); 
        }
        .badge-rank {
            width: 45px;
            height: 45px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            font-weight: 700;
            font-size: 1.2rem;
        }
        .rank-1 { background: linear-gradient(135deg, #ffd700, #ffa500); color: white; text-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        .rank-2 { background: linear-gradient(135deg, #c0c0c0, #a9a9a9); color: white; }
        .rank-rest { background-color: #f1f5f9; color: #64748b; }
        .badge-skor {
            font-size: 1.1rem;
            font-weight: 600;
            padding: 10px 20px;
            border-radius: 14px;
        }
    </style>
</head>
<body>

<div class="container py-5">
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-5 gap-3">
        <div>
            <h2 class="fw-bold text-dark mb-1"><i class="bi bi-trophy text-warning me-2"></i> Hasil Rekomendasi Terhitung</h2>
            <p class="text-muted mb-0">Sistem berhasil mengurutkan produk ideal berdasarkan prioritas kriteria Anda</p>
        </div>
        <a href="index.php" class="btn btn-outline-dark fw-semibold px-4 py-2 rounded-3">
            <i class="bi bi-arrow-left me-1"></i> Ubah Pencarian
        </a>
    </div>

    <?php if (empty($list_rekomendasi)) : ?>
        <div class="card text-center p-5 border-0 rounded-4">
            <i class="bi bi-exclamation-circle text-warning display-1 mb-3"></i>
            <h4 class="fw-bold">Produk Tidak Ditemukan</h4>
            <p class="text-muted">Kategori yang Anda pilih saat ini belum memiliki data produk di database.</p>
        </div>
    <?php else : ?>
        <div class="row">
            <?php 
            $no = 1;
            foreach ($list_rekomendasi as $produk) : 
                // Pewarnaan dinamis untuk badge poin
                if ($produk['total_skor'] >= 140) $skor_warna = 'bg-success text-white';
                elseif ($produk['total_skor'] >= 100) $skor_warna = 'bg-primary text-white';
                elseif ($produk['total_skor'] >= 70) $skor_warna = 'bg-warning text-dark';
                else $skor_warna = 'bg-danger text-white';

                $rank_class = 'rank-rest';
                if ($no == 1) $rank_class = 'rank-1';
                elseif ($no == 2) $rank_class = 'rank-2';
            ?>
                <div class="col-12 mb-4">
                    <div class="card card-produk p-4 bg-white">
                        <div class="row align-items-center g-3">
                            <div class="col-md-1 d-flex justify-content-center justify-content-md-start">
                                <div class="badge-rank <?= $rank_class; ?>">
                                    <?= $no; ?>
                                </div>
                            </div>
                            
                            <div class="col-md-5">
                                <span class="text-muted small text-uppercase tracking-wider fw-semibold">Peringkat Kecocokan #<?= $no; ?></span>
                                <h4 class="fw-bold text-dark mt-1 mb-1"><?= $produk['nama_produk']; ?></h4>
                                <h5 class="text-danger fw-bold mb-0">Rp <?= number_format($produk['harga'], 0, ',', '.'); ?></h5>
                            </div>

                            <div class="col-md-4">
                                <div class="bg-light p-3 rounded-3">
                                    <small class="text-muted d-block mb-1 fw-medium"><i class="bi bi-cpu-fill me-1"></i> Logika Aturan Bobot:</small>
                                    <span class="small fw-semibold text-dark"><?= $produk['detail_skor']; ?></span>
                                </div>
                            </div>

                            <div class="col-md-2 text-md-end text-center">
                                <span class="badge <?= $skor_warna; ?> badge-skor d-block mb-2 w-100">
                                    <?= $produk['total_skor']; ?> Poin
                                </span>
                                <a href="detail.php?id=<?= $produk['id_produk']; ?>" class="btn btn-sm btn-dark w-100 py-2 rounded-3 fw-medium">
                                    Lihat Spek <i class="bi bi-chevron-right small ms-1"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            <?php 
                $no++;
                endforeach; 
            ?>
        </div>
    <?php endif; ?>
</div>

</body>
</html>