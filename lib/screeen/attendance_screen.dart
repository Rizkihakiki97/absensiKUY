import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/attendance_provider.dart';
import '../widgets/custom_button.dart';
import 'package:intl/intl.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final attendance = context.read<AttendanceProvider>();
    final today = DateTime.now();

    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 12),

          Text(
            DateFormat('EEEE\ndd-MMM-yyyy').format(today),
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),
          const Expanded(child: _MapMock()),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(children: const [Expanded(child: Text('Waktu Kehadiran'))]),
                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [Text('Check in'), Text('07:50:00')],
                ),

                const SizedBox(height: 8),
                CustomButton(
                  label: 'Ambil Foto',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Ambil foto (mock)')),
                    );
                  },
                ),

                const SizedBox(height: 8),
                CustomButton(
                  label: 'Check In',
                  onTap: () {
                    final now = DateTime.now();
                    final distance = Random().nextDouble() * 500;

                    context.read<AttendanceProvider>().checkIn(
                      time: now,
                      distance: distance,
                      location: 'Lokasi Mock',
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Check In berhasil (mock)')),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MapMock extends StatelessWidget {
  const _MapMock();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900.withOpacity(0.6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.map, size: 64),
            SizedBox(height: 8),
            Text('Google Maps Mock'),
          ],
        ),
      ),
    );
  }
}
