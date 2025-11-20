<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\CvController;

// Route Utama menuju CV
Route::get('/', [CvController::class, 'index'])->name('cv.home');