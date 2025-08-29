<?php
namespace App\Http\Controllers;

use Illuminate\Support\Facades\Storage;

class SeatAllocationController extends Controller
{
    public function index()
    {
        // storage/logs/seat_allocation.json से data पढ़ेंगे
        $json = Storage::get("logs/seat_allocation.json");
        $data = json_decode($json, true);

        return view('seat_allocation.index', compact('data'));
    }
}
