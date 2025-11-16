<?php

namespace App\Controllers;

// Panggil semua model yang kita butuhkan
use App\Models\BiodataModel;
use App\Models\PendidikanModel;
use App\Models\PengalamanModel;
use App\Models\KeahlianModel;
use App\Models\PortofolioModel;

class Home extends BaseController
{
    // Buat variabel untuk menampung model
    protected $biodataModel;
    protected $pendidikanModel;
    protected $pengalamanModel;
    protected $keahlianModel;
    protected $portofolioModel;

    // __construct() adalah method yang pertama kali dijalankan
    public function __construct()
    {
        // Inisialisasi semua model
        $this->biodataModel = new BiodataModel();
        $this->pendidikanModel = new PendidikanModel();
        $this->pengalamanModel = new PengalamanModel();
        $this->keahlianModel = new KeahlianModel();
        $this->portofolioModel = new PortofolioModel();
    }

    // method index() adalah yang dijalankan saat kamu buka http://cv-alvey.test
    public function index()
    {
        // Siapkan data untuk dikirim ke View
        $data = [
            'biodata'    => $this->biodataModel->find(1), // Ambil biodata ID 1
            'pendidikan' => $this->pendidikanModel->findAll(), // Ambil semua data pendidikan
            'pengalaman' => $this->pengalamanModel->findAll(), // Ambil semua data pengalaman
            'keahlian'   => $this->keahlianModel->findAll(), // Ambil semua data keahlian
            'portofolio' => $this->portofolioModel->findAll(), // Ambil semua data portofolio
        ];

        // Tampilkan halaman view 'cv_view.php' dan kirimkan $data ke dalamnya
        return view('cv_view', $data);
    }
}