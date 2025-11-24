import 'package:absenkuy/models/attendance_manager.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    AttendanceManager.instance.seedDemo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: BottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}

class HomePageContent extends StatefulWidget {
  const HomePageContent({super.key});

  @override
  State<HomePageContent> createState() => _HomePageContentState();
}

class _HomePageContentState extends State<HomePageContent> {
  String userName = "";
  List history = [];

  @override
  void initState() {
    super.initState();
    loadUser();
    history = AttendanceManager.instance.history;
  }

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString("name") ?? "Guest";
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Good Morning!', style: TextStyle(fontSize: 18)),
                    Text(
                      userName,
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

            // CHECK IN / CHECK OUT
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color(0xff0046FF).withOpacity(0.6),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Column(
                    children: [
                      Text('Check In'),
                      SizedBox(height: 4),
                      Text('07:50:00'),
                    ],
                  ),
                  Column(
                    children: [
                      Text('Check Out'),
                      SizedBox(height: 4),
                      Text('17:50:00'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // MAP MOCK
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 110,
                    decoration: BoxDecoration(
                      color: Color(0xff73C8D2).withOpacity(0.6),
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
                    color: Color(0xffDD7BDF).withOpacity(0.6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.more_horiz),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // HISTORY HEADER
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
                  child: const Text(
                    'Lihat Semua',
                    style: TextStyle(
                      color: Colors.black, // ← warna tulisan hitam
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // LIST HISTORY
            Column(
              children: history.take(3).map((a) {
                final d = DateFormat('EEEE, dd MMM').format(a.date);
                final inTime = DateFormat('HH:mm').format(a.checkIn);
                final outTime = a.checkOut != null
                    ? DateFormat('HH:mm').format(a.checkOut!)
                    : '-';

                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Color(0xff56DFCF).withOpacity(0.6),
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
