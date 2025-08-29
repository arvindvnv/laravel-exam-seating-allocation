<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\SeatAllocationController;
use App\Http\Controllers\SeatingController;

Route::get('/', function () {
    return view('welcome');
});


Route::get('/seat-allocation', [SeatAllocationController::class, 'index']);

Route::get('/seating-preview', [SeatingController::class, 'preview']);



