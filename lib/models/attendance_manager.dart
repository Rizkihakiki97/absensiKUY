// lib/attendance_manager.dart
import 'dart:math';
import 'package:absenkuy/models/attendance_model.dart';



class AttendanceManager {
  static final AttendanceManager instance = AttendanceManager._internal();
  AttendanceManager._internal();

  final List<Attendance> _history = [];

  List<Attendance> get history => List.unmodifiable(_history);

  void seedDemo() {
    /* ... */
  }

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
  }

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
    }
  }
}
