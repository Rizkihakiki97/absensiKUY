import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../providers/attendance_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/bottom_nav.dart';
import 'attendance_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  final List<Widget> _pages = const [
    HomePageContent(),
    ProfileScreen(),
    AttendanceScreen(),
  ];

  @override
  void initState() {
    super.initState();

    /// ✔ Perbaikan: gunakan addPostFrameCallback
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AttendanceProvider>();
      // context.watch<AttendanceProvider>();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}

class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final attend = context.watch<AttendanceProvider>();
    final user = auth.user;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Good Morning!', style: TextStyle(fontSize: 18)),
                    Text(
                      user?.name ?? 'Guest',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.grey,
                  child: const Icon(Icons.person, color: Colors.white),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Check In / Check Out Card
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade900.withOpacity(0.6),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: const [
                      Text('Check In'),
                      SizedBox(height: 4),
                      Text('07:50:00'),
                    ],
                  ),
                  Column(
                    children: const [
                      Text('Check Out'),
                      SizedBox(height: 4),
                      Text('17:50:00'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Map + distance mock
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 110,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade900.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.map, size: 36),
                        SizedBox(height: 6),
                        Text('Distance: 250.43m'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 80,
                  height: 110,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade900.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.more_horiz),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Riwayat Kehadiran',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const HistoryScreen()),
                  ),
                  child: const Text('Lihat Semua'),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Column(
              children: attend.history.take(3).map((a) {
                final d = DateFormat('EEEE, dd MMM').format(a.date);
                final inTime = a.checkIn != null
                    ? DateFormat('HH:mm').format(a.checkIn!)
                    : '-';
                final outTime = a.checkOut != null
                    ? DateFormat('HH:mm').format(a.checkOut!)
                    : '-';

                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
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
                      const Icon(Icons.chevron_right),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
