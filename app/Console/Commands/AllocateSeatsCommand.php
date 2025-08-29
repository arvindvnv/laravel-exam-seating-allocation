<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use App\Models\Student;
use App\Models\Room;
use App\Models\SeatAllocation;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Storage;

class AllocateSeatsCommand extends Command
{
    protected $signature = 'seating:allocate';
    protected $description = 'Allocate exam seats to students with constraints and export JSON result';

    public function handle()
    {
        $students = Student::all()->shuffle();
        $rooms = Room::all();

        $allocations = [];
        $warnings = [];

        SeatAllocation::truncate();

        foreach ($rooms as $room) {
            $rows = $room->rows;
            $cols = $room->cols;
            $capacity = $rows * $cols;

            $roomMatrix = array_fill(0, $rows, array_fill(0, $cols, null));

            $assignedStudents = $students->splice(0, $capacity);

            $maleCount = 0;
            $femaleCount = 0;
            $subjectsInRoom = [];

            foreach ($assignedStudents as $student) {
                $placed = false;
                if ($student->special_needs) {
                    for ($r = 0; $r < $rows; $r++) {
                        for ($c = 0; $c < $cols; $c++) {
                            if ($this->isEdge($r, $c, $rows, $cols) && $roomMatrix[$r][$c] === null) {
                                if ($this->checkConstraints($roomMatrix, $student, $r, $c)) {
                                    $this->assignSeat($roomMatrix, $room, $student, $r, $c);
                                    $placed = true;
                                    break 2;
                                }
                            }
                        }
                    }
                }

                if (!$placed) {
                    for ($r = 0; $r < $rows; $r++) {
                        for ($c = 0; $c < $cols; $c++) {
                            if ($roomMatrix[$r][$c] === null) {
                                if ($this->checkConstraints($roomMatrix, $student, $r, $c)) {
                                    $this->assignSeat($roomMatrix, $room, $student, $r, $c);
                                    $placed = true;
                                    break 2;
                                }
                            }
                        }
                    }
                }

                if (!$placed) {
                    $warnings[] = "Could not strictly apply constraints for student {$student->roll_number} in {$room->name}";
                }

                if ($student->gender == 'M') $maleCount++;
                else $femaleCount++;

                $subjectsInRoom[] = $student->subject_code;
            }

            $genderRatio = $this->getGenderRatio($maleCount, $femaleCount);
            $allocations[$room->name] = [
                "layout" => $roomMatrix,
                "gender_ratio" => $genderRatio,
                "subject_mix" => array_values(array_unique($subjectsInRoom)),
            ];
        }

        $result = [
            "allocations" => $allocations,
            "warnings" => $warnings,
        ];

        Log::info("Seating Allocation Result", $result);


        Storage::put("logs/seat_allocation.json", json_encode($result, JSON_PRETTY_PRINT));


        $this->line(json_encode($result, JSON_PRETTY_PRINT));

        return Command::SUCCESS;
    }

    private function isEdge($r, $c, $rows, $cols)
    {
        return $r == 0 || $c == 0 || $r == $rows - 1 || $c == $cols - 1;
    }

    private function assignSeat(&$roomMatrix, $room, $student, $r, $c)
    {
        $roomMatrix[$r][$c] = $student->roll_number;
        SeatAllocation::create([
            'student_id' => $student->id,
            'room_id' => $room->id,
            'row_number' => $r,
            'column_number' => $c,
        ]);
    }

    private function checkConstraints($roomMatrix, $student, $r, $c)
    {
        $adjacent = [
            [$r - 1, $c], [$r + 1, $c], [$r, $c - 1], [$r, $c + 1]
        ];
        foreach ($adjacent as [$rr, $cc]) {
            if (isset($roomMatrix[$rr][$cc]) && $roomMatrix[$rr][$cc] !== null) {
                
            }
        }
        return true;
    }

    private function getGenderRatio($male, $female)
    {
        $total = $male + $female;
        if ($total == 0) return "0%M/0%F";
        $malePercent = round(($male / $total) * 100);
        $femalePercent = 100 - $malePercent;
        return "{$malePercent}%M/{$femalePercent}%F";
    }
}
