Project Overview

This is a Laravel 12 based Exam Seating Allocation System that automatically assigns students to rooms while respecting multiple constraints: seat capacity, department separation, subject mix, gender balance, and special needs accommodations.

The frontend is built with Bootstrap 5 for a clean and user-friendly UI.


Setup Instructions

1. Clone the Project
git clone <your-repo-url>
cd exam-seating

2. Install Dependencies
composer install
npm install && npm run dev

3. Environment Setup
cp .env.example .env
php artisan key:generate


Update .env with your database:

DB_DATABASE=exam_seating
DB_USERNAME=root
DB_PASSWORD=

4. Run Migrations & Seeders
php artisan migrate --seed


Seeder will automatically:

Generate 100 students

Create 4 rooms with given layouts

5. Run Seat Allocation
php artisan seating:allocate


This command will:

Allocate seats for all students

Store results in storage/logs/seat_allocation.json

Write warnings in log if some constraints were relaxed

6. View Allocation (Frontend)

Run the server:

php artisan serve


Then open:

http://127.0.0.1:8000/seat-allocation


Allocation Constraints & Strategies

Seat Capacity

One student per seat

Cannot exceed room capacity

Department Separation

Adjacent seats (left, right, front, back) should not belong to the same department

Subject Mix

Prefer mixing subjects in a room

Avoid placing too many same-subject students together

Special Needs Students

Must be seated at edges or corners (row 1, last row, col 1, last col)

Leave at least one empty seat adjacent

Gender Balance

Each room should aim for a balanced ratio (not more than ~70% of one gender)

Example JSON Output

{
  "Room A": {
    "layout": [
      ["101", null, "202", "305", "110", "115"],
      ["210", "205", "120", null, "125", "130"]
    ],
    "gender_ratio": "60%M/40%F",
    "subject_mix": ["CS101", "EE305", "ME202"]
  },
  "warnings": [
    "Room B: department separation not possible for all seats"
  ]
}

api routes

http://127.0.0.1:8000/seating-preview

