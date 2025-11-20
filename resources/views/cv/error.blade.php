<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error Data</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
</head>
<body>
    <div class="container my-5">
        <div class="alert alert-danger shadow" role="alert">
            <h4 class="alert-heading">Data Tidak Ditemukan!</h4>
            <p>{{ $message ?? 'Terjadi kesalahan tidak terduga.' }}</p>
            <hr>
            <p class="mb-0">Mohon periksa basis data Anda dan pastikan tabel 'biodata' telah terisi dengan data utama (ID = 1).</p>
        </div>
    </div>
</body>
</html>