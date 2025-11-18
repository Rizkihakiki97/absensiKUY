class Attendance {
  final DateTime date;
  final DateTime checkIn;
  final DateTime? checkOut;
  final double distance;
  final String locationName;

  Attendance({
    required this.date,
    required this.checkIn,
    this.checkOut,
    required this.distance,
    required this.locationName,
  });

  factory Attendance.fromJson(Map<String, dynamic> json) {
    return Attendance(
      date: DateTime.parse(json["date"]),
      checkIn: DateTime.parse(json["check_in"]),
      checkOut: json["check_out"] != null
          ? DateTime.parse(json["check_out"])
          : null,
      distance: (json["distance"] ?? 0).toDouble(),
      locationName: json["location_name"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "date": date.toIso8601String(),
      "check_in": checkIn.toIso8601String(),
      "check_out": checkOut?.toIso8601String(),
      "distance": distance,
      "location_name": locationName,
    };
  }
}
