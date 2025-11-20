<?php

namespace App\Http\Controllers;

use App\Models\Biodata;
use App\Models\Pendidikan;
use App\Models\Pengalaman;
use App\Models\Portofolio;
use App\Models\Keahlian;
use Illuminate\Http\Request;

class CvController extends Controller
{
    public function index()
    {
        $biodata = Biodata::find(1);
        
        if (!$biodata) {
            $biodata = null; 
        }
        
        $pendidikan = Pendidikan::where('biodata_id', 1)->orderBy('tahun_lulus', 'desc')->get();
        $pengalaman = Pengalaman::where('biodata_id', 1)->orderBy('tanggal_mulai', 'desc')->get();
        $keahlian = Keahlian::where('biodata_id', 1)->orderBy('nama_keahlian', 'asc')->get();
        $portofolio = Portofolio::where('biodata_id', 1)->orderBy('tahun', 'desc')->get(); 

        return view('cv.index', [
            'biodata' => $biodata,
            'pendidikan' => $pendidikan,
            'pengalaman' => $pengalaman,
            'keahlian' => $keahlian,
            'portofolio' => $portofolio,
        ]);
    }
}