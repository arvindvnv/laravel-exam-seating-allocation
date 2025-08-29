<?php

namespace App\Http\Controllers;

use App\Models\Room;
use Illuminate\Http\Request;

class SeatingController extends Controller
{
    public function preview()
    {
        $rooms = Room::with(['seatAllocations.student'])->get();

        $data = [];

        foreach ($rooms as $room) {
            $layout = [];

            for ($i = 1; $i <= $room->rows; $i++) {
                for ($j = 1; $j <= $room->columns; $j++) {
                    $layout[$i][$j] = null;
                }
            }

            foreach ($room->seatAllocations as $allocation) {
                $layout[$allocation->row_number][$allocation->column_number] = [
                    'roll_number'  => $allocation->student->roll_number,
                    'name'         => $allocation->student->name,
                    'department'   => $allocation->student->department,
                    'subject_code' => $allocation->student->subject_code,
                    'gender'       => $allocation->student->gender,
                    'special_needs'=> $allocation->student->special_needs,
                ];
            }

            $data[$room->name] = [
                'rows'   => $room->rows,
                'cols'   => $room->columns,
                'layout' => $layout
            ];
        }

        return response()->json($data);
    }
}
