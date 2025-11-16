<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CV - <?= esc($biodata['nama_lengkap']); ?></title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <link rel="stylesheet" href="<?= base_url('assets/css/style.css'); ?>">
</head>

<body data-bs-spy="scroll" data-bs-target="#navbar-main" data-bs-offset="80">

    <nav id="navbar-main" class="navbar navbar-expand-lg navbar-light bg-light fixed-top shadow-sm">
        <div class="container">
            <a class="navbar-brand" href="#home"><?= esc($biodata['nama_lengkap']); ?></a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="#home">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#experience">Experience</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#education">Education</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#skills">Skills</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#expertise">Expertise</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#contact">Contact</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    <main>

        <section id="home" class="section">
            <div class="container">
                <div class="row align-items-center gy-4">
                    <div class="col-lg-4 text-center">
                        <img src="<?= base_url('assets/img/' . $biodata['foto_profil']); ?>" class="hero-img" alt="Foto Profil Alvey Reza Pahlevi">
                    </div>
                    <div class="col-lg-8 hero-info">
                        <h1><?= esc($biodata['nama_lengkap']); ?></h1>
                        <h3><?= esc($biodata['tagline']); ?></h3>
                        <p><?= esc($biodata['tentang_saya']); ?></p>
                        
                        <ul class="list-group list-group-flush mt-4">
                            <li class="list-group-item"><strong>Email:</strong> <?= esc($biodata['email']); ?></li>
                            <li class="list-group-item"><strong>Phone:</strong> <?= esc($biodata['telepon']); ?></li>
                            <li class="list-group-item"><strong>Address:</strong> <?= esc($biodata['alamat']); ?></li>
                            <li class="list-group-item"><strong>Date of Birth:</strong> <?= date('F jS, Y', strtotime($biodata['tgl_lahir'])); ?></li>
                        </ul>
                    </div>
                </div>
            </div>
        </section>
        <section id="experience" class="section bg-light-gray">
            <div class="container">
                <h2 class="section-title">EXPERIENCE</h2>
                <div class="row">
                    <div class="col-lg-10 mx-auto">
                        <?php foreach ($pengalaman as $exp) : ?>
                        <div class="timeline-item">
                            <h5 class="year"><?= esc($exp['tahun']); ?></h5>
                            <h4 class="title"><?= esc($exp['posisi']); ?></h4>
                            <h5 class="subtitle"><?= esc($exp['perusahaan']); ?></h5>
                            <p><?= esc($exp['deskripsi']); ?></p>
                        </div>
                        <?php endforeach; ?>
                        </div>
                </div>
            </div>
        </section>
        <section id="education" class="section">
            <div class="container">
                <h2 class="section-title">EDUCATION</h2>
                <div class="row">
                    <div class="col-lg-10 mx-auto">
                        <?php foreach ($pendidikan as $edu) : ?>
                        <div class="timeline-item">
                            <h5 class="year"><?= esc($edu['tahun']); ?></h5>
                            <h4 class="title"><?= esc($edu['jenjang']); ?></h4>
                            <h5 class="subtitle"><?= esc($edu['nama_institusi']); ?></h5>
                            <p><?= esc($edu['deskripsi']); ?></p>
                        </div>
                        <?php endforeach; ?>
                        </div>
                </div>
            </div>
        </section>
        <section id="skills" class="section bg-primary-dark">
            <div class="container">
                <h2 class="section-title text-white">SKILLS</h2>
                <div class="row gy-4">
                    <?php foreach ($keahlian as $skill) : ?>
                    <div class="col-lg-4 col-md-6">
                        <div class="skill-item">
                            <h5><?= esc($skill['nama_keahlian']); ?></h5>
                            <p><?= esc($skill['tingkat']); ?></p>
                        </div>
                    </div>
                    <?php endforeach; ?>
                    </div>
            </div>
        </section>
        <section id="expertise" class="section">
            <div class="container">
                <h2 class="section-title">EXPERTISE</h2>
                <div class="row gy-4 text-center">
                    <?php foreach ($portofolio as $port) : ?>
                    <div class="col-lg-4">
                        <div class="expertise-item">
                            <h4><?= esc($port['judul']); ?></h4>
                            <p><?= esc($port['deskripsi']); ?></p>
                        </div>
                    </div>
                    <?php endforeach; ?>
                    </div>
            </div>
        </section>
        <section id="contact" class="section bg-light-gray">
            <div class="container">
                <h2 class="section-title">CONTACT ME</h2>
                <div class="row gy-4">
                    
                    <div class="col-lg-5 contact-info mx-auto">
                        <h3><?= esc($biodata['nama_lengkap']); ?></h3>
                        <p class="mb-4"><?= esc($biodata['tagline']); ?></p>
                        <div class="info-item d-flex align-items-center">
                            <i class="bi bi-telephone-fill"></i>
                            <strong><?= esc($biodata['telepon']); ?></strong>
                        </div>
                        <div class="info-item d-flex align-items-center">
                            <i class="bi bi-envelope-fill"></i>
                            <strong><?= esc($biodata['email']); ?></strong>
                        </div>
                        <div class="info-item d-flex align-items-center">
                            <i class="bi bi-geo-alt-fill"></i>
                            <strong><?= esc($biodata['alamat']); ?></strong>
                        </div>
                    </div>
                    
                </div>
            </div>
        </section>
        </main>
    <footer class="bg-primary-dark text-center text-white">
        <div class="container">
            <div class="social-links">
                <a href="<?= esc($biodata['link_linkedin']); ?>" target="_blank"><i class="bi bi-linkedin"></i></a>
                <a href="<?= esc($biodata['link_github']); ?>" target="_blank"><i class="bi bi-github"></i></a>
                <a href="<?= esc($biodata['link_instagram']); ?>" target="_blank"><i class="bi bi-instagram"></i></a>
                <a href="<?= esc($biodata['link_facebook']); ?>" target="_blank"><i class="bi bi-facebook"></i></a>
            </div>
            <p class="mt-3 mb-0">&copy; Copyright <?= date('Y'); ?>. All Rights Reserved</p>
            <p>Made by <?= esc($biodata['nama_lengkap']); ?></p>
        </div>
    </footer>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>