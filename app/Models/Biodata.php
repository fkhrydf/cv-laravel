<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Biodata extends Model
{
    use HasFactory;
    protected $table = 'biodata';
    protected $guarded = ['id'];
    public $timestamps = false;
    
    // Opsional: Definisikan relasi one-to-many
    public function pendidikan()
    {
        return $this->hasMany(Pendidikan::class, 'biodata_id');
    }
}