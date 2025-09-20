class TimeSlot {
  final String id;
  final String time;
  final int hour;
  final bool active;

  TimeSlot({
    required this.id,
    required this.time,
    required this.hour,
    required this.active,
  });

  /// Creates a TimeSlot object from a JSON map
  factory TimeSlot.fromJson(Map<String, dynamic> json) {
    return TimeSlot(
      id: json['id'] as String,
      time: json['time'] as String,
      hour: json['hour'] as int,
      active: json['active'] as bool,
    );
  }

  /// Converts the TimeSlot object into a JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'time': time,
      'hour': hour,
      'active': active,
    };
  }
}
