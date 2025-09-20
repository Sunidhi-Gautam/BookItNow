import 'package:bookitnow/model/entity/cine.dart';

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

  factory TimeSlot.fromJson(Map<String, dynamic> json) {
    return TimeSlot(
      id: json['id'] as String,
      time: json['time'] as String,
      hour: json['hour'] as int,
      active: json['active'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'time': time,
      'hour': hour,
      'active': active,
    };
  }
}

class BookTimeSlot {
  final String id;
  final Cine cine;
  final List<TimeSlot> timeSlots;

  BookTimeSlot({
    required this.id,
    required this.cine,
    required this.timeSlots,
  });

  factory BookTimeSlot.fromJson(Map<String, dynamic> json) {
    return BookTimeSlot(
      id: json['id'] as String,
      cine: Cine.fromJson(json['cine']),
      timeSlots: (json['timeSlots'] as List)
          .map((e) => TimeSlot.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cine': cine.toJson(),
      'timeSlots': timeSlots.map((e) => e.toJson()).toList(),
    };
  }
}

class Show {
  final String id;
  final String name;

  Show({
    required this.id,
    required this.name,
  });

  factory Show.fromJson(Map<String, dynamic> json) {
    return Show(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}