<!doctype html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Seat Allocation</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    .seat {
      width: 60px; height: 60px;
      border: 1px solid #ccc;
      display: flex; justify-content: center; align-items: center;
      margin: 2px; border-radius: 6px;
      background-color: #f8f9fa;
    }
    .empty-seat { background-color: #e9ecef; }
  </style>
</head>
<body class="bg-light">

<div class="container py-4">
  <h1 class="mb-4">📌 Exam Seat Allocation</h1>

  @foreach($data['allocations'] as $roomName => $roomData)
    <div class="card mb-4 shadow-sm">
      <div class="card-header bg-primary text-white">
        {{ $roomName }}
      </div>
      <div class="card-body">
        <p><strong>Gender Ratio:</strong> {{ $roomData['gender_ratio'] }}</p>
        <p><strong>Subject Mix:</strong> {{ implode(', ', $roomData['subject_mix']) }}</p>

        <div class="d-flex flex-column">
          @foreach($roomData['layout'] as $row)
            <div class="d-flex">
              @foreach($row as $seat)
                <div class="seat {{ $seat ? '' : 'empty-seat' }}">
                  {{ $seat ?? '—' }}
                </div>
              @endforeach
            </div>
          @endforeach
        </div>
      </div>
    </div>
  @endforeach

  @if(!empty($data['warnings']))
    <div class="alert alert-warning">
      <h5>⚠️ Warnings:</h5>
      <ul>
        @foreach($data['warnings'] as $warn)
          <li>{{ $warn }}</li>
        @endforeach
      </ul>
    </div>
  @endif
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
