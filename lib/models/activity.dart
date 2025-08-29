import 'package:flutter/foundation.dart';

class Activity {
  int? id;
  String type; 
  DateTime date;
  int durationMinutes;
  int calories;
  Activity({
    this.id,
    required this.type,
    required this.date,
    required this.durationMinutes,
    required this.calories,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'date': date.millisecondsSinceEpoch,
      'duration': durationMinutes,
      'calories': calories,
    };
  }

  factory Activity.fromMap(Map<String, dynamic> m) {
    return Activity(
      id: m['id'] as int?,
      type: m['type'] as String,
      date: DateTime.fromMillisecondsSinceEpoch(m['date'] as int),
      durationMinutes: m['duration'] as int,
      calories: m['calories'] as int,
    );
  }
}
