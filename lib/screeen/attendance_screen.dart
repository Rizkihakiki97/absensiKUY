// lib/screeen/attendance_screen.dart
import 'dart:math';

import 'package:absenkuy/models/attendance_manager.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/attendance_model.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  List<Attendance> history = [];

  @override
  void initState() {
    super.initState();
    // pastikan sudah ada seeded data di HomeScreen initState atau panggil seed di sini saja
    AttendanceManager.instance.seedDemo();
    history = AttendanceManager.instance.history;
  }

  void _doCheckIn() {
    // Buat check in baru (mock timestamp & distance)
    final now = DateTime.now();
    final distance = Random().nextDouble() * 500.0;

    // tambahkan secara langsung ke AttendanceManager
    AttendanceManager.instance.checkIn(
      time: now,
      distance: distance,
      location: 'Lokasi Mock',
    );

    // refresh local list dan UI
    setState(() {
      history = AttendanceManager.instance.history;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Check In berhasil (mock)')));
  }

  void _doCheckOut() {
    final now = DateTime.now();

    AttendanceManager.instance.checkOut(time: now);

    setState(() {
      history = AttendanceManager.instance.history;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Check Out berhasil (mock)')));
  }

  void _takePhotoMock() {
    // mock foto — hanya tampilkan snackbar
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Ambil foto (mock)')));
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final todayStr = DateFormat('EEEE\ndd-MMM-yyyy').format(today);

    // ambil jarak dari latest history jika ada
    final latestDistance = history.isNotEmpty ? history.first.distance : 0.0;
    final latestDistanceText = history.isNotEmpty
        ? '${latestDistance.toStringAsFixed(2)} m'
        : '—';

    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 12),

          // tanggal
          Text(
            todayStr,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          // MAP MOCK
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade900.withOpacity(0.6),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.map, size: 64),
                    const SizedBox(height: 8),
                    const Text('Google Maps Mock'),
                    const SizedBox(height: 8),
                    Text('Distance (latest): $latestDistanceText'),
                  ],
                ),
              ),
            ),
          ),

          // action area
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(children: const [Expanded(child: Text('Waktu Kehadiran'))]),
                const SizedBox(height: 8),

                // Info Check In (mock)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Check in'),
                    Text(
                      history.isNotEmpty
                          ? DateFormat('HH:mm:ss').format(history.first.checkIn)
                          : '—',
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Ambil foto (mock)
                ElevatedButton(
                  onPressed: _takePhotoMock,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4D8C57),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: const Text('Ambil Foto'),
                ),

                const SizedBox(height: 8),

                // Check In / Check Out buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _doCheckIn,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade600,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          minimumSize: const Size.fromHeight(48),
                        ),
                        child: const Text('Check In'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _doCheckOut,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange.shade700,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          minimumSize: const Size.fromHeight(48),
                        ),
                        child: const Text('Check Out'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
