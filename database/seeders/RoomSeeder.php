<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Room;

class RoomSeeder extends Seeder
{
    public function run(): void
    {
        Room::create(['name' => 'Room A', 'total_seats' => 30, 'rows' => 5, 'cols' => 6]);
        Room::create(['name' => 'Room B', 'total_seats' => 25, 'rows' => 5, 'cols' => 5]);
        Room::create(['name' => 'Room C', 'total_seats' => 20, 'rows' => 4, 'cols' => 5]);
        Room::create(['name' => 'Room D', 'total_seats' => 25, 'rows' => 5, 'cols' => 5]);
    }
}
