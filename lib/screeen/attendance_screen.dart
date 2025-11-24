// lib/screeen/attendance_screen.dart
import 'dart:math';

import 'package:absenkuy/models/attendance_manager.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';

import '../models/attendance_model.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  GoogleMapController? _googleMapController;
  LatLng _currentPosition = LatLng(-6.2000, 108.816666);
  String _currentAddress = "Alamat tidak ditemukan";
  List<Attendance> history = [];
  Marker? _marker;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
    // pastikan sudah ada seeded data di HomeScreen initState atau panggil seed di sini saja
    AttendanceManager.instance.seedDemo();
    history = AttendanceManager.instance.history;
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        return;
      }
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    _currentPosition = LatLng(position.latitude, position.longitude);

    List<Placemark> placemarks = await placemarkFromCoordinates(
      _currentPosition.latitude,
      _currentPosition.longitude,
    );
    Placemark place = placemarks[0];

    setState(() {
      _marker = Marker(
        markerId: const MarkerId("lokasi_saya"),
        position: _currentPosition,
        infoWindow: InfoWindow(
          title: "Lokasi Anda",
          snippet: "${place.street}, ${place.locality}",
        ),
      );

      _currentAddress =
          "${place.name}, ${place.street}, ${place.locality}, ${place.country}, ${place.postalCode}";

      _googleMapController?.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: _currentPosition, zoom: 16),
        ),
      );
    });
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
      child: SingleChildScrollView(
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
            SizedBox(
              height: 400,
              child: GoogleMap(
                myLocationEnabled: true,
                initialCameraPosition: CameraPosition(
                  target: _currentPosition,
                  zoom: 14,
                ),
              ),
            ),
            Text(_currentAddress),
            ElevatedButton(
              onPressed: () {
                _getCurrentLocation();
              },
              child: Text("Refresh Location"),
            ),

            // action area
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: const [Expanded(child: Text('Waktu Kehadiran'))],
                  ),
                  const SizedBox(height: 8),

                  // Info Check In (mock)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Check in'),
                      Text(
                        history.isNotEmpty
                            ? DateFormat(
                                'HH:mm:ss',
                              ).format(history.first.checkIn)
                            : '—',
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Ambil foto (mock)
                  ElevatedButton(
                    onPressed: _takePhotoMock,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00CAFF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: const Text(
                      'Ambil Foto',
                      style: TextStyle(
                        color: Colors.white, // ← warna tulisan jadi putih
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Check In / Check Out buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _doCheckIn,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xffD7C3F1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            minimumSize: const Size.fromHeight(48),
                          ),
                          child: const Text(
                            'Check In',
                            style: TextStyle(
                              color: Colors.white, // ← warna putih
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _doCheckOut,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xffE69DB8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            minimumSize: const Size.fromHeight(48),
                          ),
                          child: const Text(
                            'Check Out',
                            style: TextStyle(
                              color: Colors.white, // ← warna putih
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
