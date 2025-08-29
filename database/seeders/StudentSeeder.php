<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Student;
use Faker\Factory as Faker;

class StudentSeeder extends Seeder
{
    public function run(): void
    {
        $faker = Faker::create();

        $departments = ['CS', 'ME', 'EE'];
        $subjects = ['CS101', 'ME202', 'EE305'];

        $totalStudents = 100;
        $specialNeedsCount = 5;

        for ($i = 1; $i <= $totalStudents; $i++) {
            Student::create([
                'name' => $faker->name,
                'roll_number' => 'R' . str_pad($i, 4, '0', STR_PAD_LEFT),
                'gender' => $i <= 60 ? 'M' : 'F', // ~60M / 40F
                'department' => $faker->randomElement($departments),
                'subject_code' => $faker->randomElement($subjects),
                'special_needs' => $i <= $specialNeedsCount, // First 5 students
            ]);
        }
    }
}
