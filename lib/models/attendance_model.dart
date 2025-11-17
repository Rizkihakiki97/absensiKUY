class Attendance {
  final DateTime date;
  final DateTime? checkIn;
  final DateTime? checkOut;
  final double distance; // mocked distance
  final String locationName;

  Attendance({
    required this.date,
    this.checkIn,
    this.checkOut,
    this.distance = 0.0,
    this.locationName = '',
  });
}
