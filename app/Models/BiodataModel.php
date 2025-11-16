<?php

namespace App\Models;

use CodeIgniter\Model;

class BiodataModel extends Model
{
    protected $table            = 'biodata';
    protected $primaryKey       = 'id';
    protected $allowedFields    = [
        'nama_lengkap', 'foto_profil', 'tagline', 'tentang_saya', 'telepon', 
        'email', 'alamat', 'tgl_lahir', 'link_linkedin', 'link_github', 
        'link_instagram', 'link_facebook'
    ];
}