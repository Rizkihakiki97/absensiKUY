import 'package:flutter/material.dart';
import '../models/attendance_model.dart';

class AttendanceProvider extends ChangeNotifier {
  final List<Attendance> _history = [];

  List<Attendance> get history => List.unmodifiable(_history);

  // mock check in
  void checkIn({
    required DateTime time,
    double distance = 0.0,
    String location = 'Office',
  }) {
    final entry = Attendance(
      date: DateTime(time.year, time.month, time.day),
      checkIn: time,
      distance: distance,
      locationName: location,
    );
    _history.insert(0, entry);
    notifyListeners();
  }

  // mock check out for latest
  void checkOut({required DateTime time}) {
    if (_history.isEmpty) return;
    final today = DateTime(time.year, time.month, time.day);
    final idx = _history.indexWhere((a) => a.date == today);
    if (idx != -1) {
      final old = _history[idx];
      final updated = Attendance(
        date: old.date,
        checkIn: old.checkIn,
        checkOut: time,
        distance: old.distance,
        locationName: old.locationName,
      );
      _history[idx] = updated;
      notifyListeners();
    }
  }

  void seedDemoData() {
    final now = DateTime.now();
    for (int i = 0; i < 6; i++) {
      final day = now.subtract(Duration(days: i));
      _history.add(
        Attendance(
          date: DateTime(day.year, day.month, day.day),
          checkIn: DateTime(day.year, day.month, day.day, 7, 50),
          checkOut: DateTime(day.year, day.month, day.day, 17, 0),
          distance: 250.43,
          locationName: 'Kantor Pusat',
        ),
      );
    }
    notifyListeners();
  }
}
