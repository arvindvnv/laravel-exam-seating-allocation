<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Student extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'roll_number',
        'gender',
        'department',
        'subject_code',
        'special_needs',
    ];

    public function seatAllocation()
    {
        return $this->hasOne(SeatAllocation::class);
    }
}
