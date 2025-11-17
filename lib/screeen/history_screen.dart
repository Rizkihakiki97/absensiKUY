import 'package:flutter/material.dart';
import '../providers/attendance_provider.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final attend = context.watch<AttendanceProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Kehadiran'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: attend.history.length,
        itemBuilder: (c, i) {
          final a = attend.history[i];
          final d = DateFormat('EEEE, dd MMM').format(a.date);
          final inTime = a.checkIn != null
              ? DateFormat('HH:mm').format(a.checkIn!)
              : '-';
          final outTime = a.checkOut != null
              ? DateFormat('HH:mm').format(a.checkOut!)
              : '-';
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade900.withOpacity(0.6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(d),
                    const SizedBox(height: 6),
                    Text('Check In: $inTime  •  Check Out: $outTime'),
                  ],
                ),
                Column(
                  children: [
                    Text('${a.distance.toStringAsFixed(0)} m'),
                    const SizedBox(height: 8),
                    const Icon(Icons.more_horiz),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
