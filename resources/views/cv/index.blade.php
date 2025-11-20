<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CV - {{ $biodata->nama_lengkap ?? 'Curriculum Vitae' }}</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        body { background-color: #f8f9fa; }
        .cv-card { border-left: 5px solid #0d6efd; } 
    </style>
</head>
<body>
    
    <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
        <div class="container-fluid container">
            <a class="navbar-brand text-primary fw-bold" href="#">Curriculum Vitae</a>
            <div class="collapse navbar-collapse justify-content-center" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item"><a class="nav-link" href="#home">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="#pendidikan">Pendidikan</a></li>
                    <li class="nav-item"><a class="nav-link" href="#pengalaman">Pengalaman</a></li>
                    <li class="nav-item"><a class="nav-link" href="#keahlian">Keahlian</a></li>
                    </ul>
            </div>
        </div>
    </nav>
    
    <div class="container my-5">
        <main class="bg-white p-4 p-md-5 shadow-lg rounded-3">

            <section id="home" class="mb-5 pb-4 border-bottom">
        
        {{-- Container Flexbox untuk Foto dan Teks Sejajar --}}
        <div class="d-flex align-items-center mb-4">
            
            {{-- FOTO PROFIL --}}
            @if ($biodata->foto_url)
            <div class="flex-shrink-0 me-4">
                {{-- Menggunakan asset() untuk mendapatkan URL publik --}}
                <img src="{{ asset($biodata->foto_url) }}" 
                    alt="Foto Profil" 
                    class="img-fluid rounded-circle shadow" 
                    style="width: 150px; height: 150px; object-fit: cover;">
            </div>
            @endif
            
            {{-- Teks/Informasi Utama --}}
            <div>
                <h1 class="display-4 fw-bold text-primary">{{ $biodata->nama_lengkap ?? 'Nama Lengkap' }}</h1>
                <p class="lead text-secondary mb-3">{{ $biodata->judul_cv ?? 'Judul CV' }}</p>
            </div>
        </div>

        {{-- Ringkasan dan Kontak --}}
        <p class="text-dark">{{ $biodata->ringkasan ?? 'Ringkasan diri tidak tersedia.' }}</p>
        
        <div class="row mt-4">
            <div class="col-md-6"><span class="text-muted"><i class="bi bi-geo-alt-fill me-2"></i> {{ $biodata->alamat }}</span></div>
            <div class="col-md-6"><span class="text-muted"><i class="bi bi-envelope-fill me-2"></i> {{ $biodata->email }}</span></div>
            <div class="col-md-6"><span class="text-muted"><i class="bi bi-telephone-fill me-2"></i> {{ $biodata->telepon }}</span></div>
        </div>
    </section>


            <section id="pendidikan" class="mb-5 pb-4 border-bottom">
                <h2 class="h3 mb-4 text-dark cv-card ps-3 pt-1 pb-1">🎓 Riwayat Pendidikan</h2>
                <div class="list-group">
                    @foreach ($pendidikan as $item)
                    <div class="list-group-item list-group-item-light mb-3 rounded-3 shadow-sm border-0">
                        <div class="d-flex w-100 justify-content-between">
                            <h5 class="mb-1 fw-bold text-dark">{{ $item->nama_institusi }}</h5>
                            <small class="text-primary">{{ $item->tahun_masuk }} - {{ $item->tahun_lulus }}</small>
                        </div>
                        <p class="mb-1 text-secondary">{{ $item->jenjang }} - {{ $item->jurusan }}</p>
                        @if ($item->deskripsi)
                            <small class="text-muted">{{ $item->deskripsi }}</small>
                        @endif
                    </div>
                    @endforeach
                </div>
            </section>

            <section id="pengalaman" class="mb-5 pb-4 border-bottom">
                <h2 class="h3 mb-4 text-dark cv-card ps-3 pt-1 pb-1">💼 Riwayat Pengalaman</h2>
                <div class="list-group">
                    @foreach ($pengalaman as $item)
                    <div class="list-group-item list-group-item-light mb-3 rounded-3 shadow-sm border-0">
                        <div class="d-flex w-100 justify-content-between">
                            <h5 class="mb-1 fw-bold text-dark">{{ $item->judul }} <span class="badge bg-secondary">{{ $item->jenis }}</span></h5>
                            <small class="text-primary">
                                {{ \Carbon\Carbon::parse($item->tanggal_mulai)->format('M Y') }} - 
                                {{ $item->tanggal_selesai ? \Carbon\Carbon::parse($item->tanggal_selesai)->format('M Y') : 'Saat Ini' }}
                            </small>
                        </div>
                        <p class="mb-2 text-secondary">{{ $item->nama_tempat }}</p>
                        <p class="text-muted small">
                            {!! nl2br(e($item->deskripsi)) !!} 
                            {{-- Menggunakan nl2br untuk menampilkan deskripsi dalam format baris baru --}}
                        </p>
                    </div>
                    @endforeach
                </div>
            </section>

            <section id="keahlian" class="mb-5">
                <h2 class="h3 mb-4 text-dark cv-card ps-3 pt-1 pb-1">🛠️ Keahlian (Skills)</h2>
                <div class="d-flex flex-wrap gap-2">
                    @foreach ($keahlian as $item)
                        <span class="badge bg-primary text-light p-2 fs-6">
                            {{ $item->nama_keahlian }} 
                            @if ($item->tingkat)
                                <small class="opacity-75">({{ $item->tingkat }})</small>
                            @endif
                        </span>
                    @endforeach
                </div>
            </section>
            
            </main>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>