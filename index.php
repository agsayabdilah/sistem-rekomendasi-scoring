<?php
include 'config/database.php';
$query_kategori = "SELECT * FROM kategori";
$result_kategori = mysqli_query($conn, $query_kategori);
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart Product Recommendation</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
            min-height: 100vh;
        }
        .hero-section {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            color: white;
            padding: 60px 0 120px 0;
            border-bottom-left-radius: 50px;
            border-bottom-right-radius: 50px;
        }
        .main-card {
            border: none;
            border-radius: 24px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.07);
            margin-top: -80px;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
        }
        .form-label {
            font-weight: 500;
            color: #4a5568;
        }
        .input-group-text {
            background-color: #f8fafc;
            border-right: none;
            color: #4f46e5;
        }
        .form-control, .form-select {
            border-left: none;
            background-color: #f8fafc;
            padding: 12px;
        }
        .form-control:focus, .form-select:focus {
            box-shadow: none;
            border-color: #dee2e6;
            background-color: #fff;
        }
        .btn-search {
            background: linear-gradient(135deg, #4f46e5 0%, #3b82f6 100%);
            border: none;
            padding: 14px;
            border-radius: 12px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-search:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(79, 70, 229, 0.3);
        }
    </style>
</head>
<body>

<div class="hero-section text-center">
    <div class="container">
        <span class="badge bg-white text-primary px-3 py-2 rounded-pill fw-semibold mb-3 shadow-sm">Rule-Based Scoring System</span>
        <h1 class="fw-bold display-5 mb-2">Temukan Gadget Impian Anda</h1>
        <p class="opacity-75 fs-5">Sistem cerdas yang menghitung skor kecocokan produk berdasarkan kebutuhan riil Anda</p>
    </div>
</div>

<div class="container mb-5">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card main-card p-4 p-md-5">
                <h3 class="fw-bold text-dark mb-4 text-center"><i class="bi bi-sliders me-2 text-primary"></i> Atur Preferensi Pencarian</h3>
                
                <form action="hasil.php" method="GET">
                    <div class="row g-4">
                        <div class="col-md-6">
                            <label class="form-label">Kategori Produk</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-laptop"></i></span>
                                <select name="kategori" class="form-select" required>
                                    <option value="" disabled selected>Pilih Kategori...</option>
                                    <?php while ($row = mysqli_fetch_assoc($result_kategori)) : ?>
                                        <option value="<?= $row['id_kategori']; ?>"><?= $row['nama_kategori']; ?></option>
                                    <?php endwhile; ?>
                                </select>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Maksimal Budget Anda</label>
                            <div class="input-group">
                                <span class="input-group-text fw-bold text-primary">Rp</span>
                                <input type="number" name="budget" class="form-control" placeholder="Contoh: 12000000" required>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Kebutuhan Utama</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-cpu"></i></span>
                                <select name="kebutuhan" class="form-select" required>
                                    <option value="" disabled selected>Digunakan untuk apa?</option>
                                    <option value="gaming">Gaming & Performa Berat</option>
                                    <option value="editing">Editing Video & Desain Grafis</option>
                                    <option value="kuliah">Kuliah & Tugas Standar</option>
                                    <option value="kerja">Kerja Kantoran / Bisnis</option>
                                </select>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Preferensi Merek (Opsional)</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-tags"></i></span>
                                <input type="text" name="brand" class="form-control" placeholder="Contoh: ASUS, Apple, Samsung">
                            </div>
                        </div>

                        <div class="col-12 mt-5">
                            <button type="submit" class="btn btn-primary btn-search w-100 text-white shadow">
                                <i class="bi bi-lightning-charge-fill me-2"></i> Mulai Hitung Rekomendasi Terbaik
                            </button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>