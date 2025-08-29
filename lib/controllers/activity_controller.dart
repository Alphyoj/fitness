import 'package:flutter/material.dart';
import '../models/activity.dart';
import '../services/db_helper.dart';

class ActivityController extends ChangeNotifier {
  final DBHelper db;
  List<Activity> activities = [];
  int dailySteps = 0;
  int dailyCalories = 0;
  double dailySleep = 0.0;

  ActivityController(this.db) {
    loadAll();
  }

  Future<void> loadAll() async {
    await db.init();
    activities = await db.getAllActivities();
    final summary = await db.getDailySummary(DateTime.now());
    if (summary != null) {
      dailySteps = summary['steps'] as int;
      dailyCalories = summary['calories'] as int;
      dailySleep = (summary['sleep'] as num).toDouble();
    }
    notifyListeners();
  }

  Future<void> addActivity(Activity a) async {
    await db.insertActivity(a);
  
    final today = DateTime(a.date.year, a.date.month, a.date.day);
    final prev = await db.getDailySummary(today);
    final prevCalories = prev?['calories'] as int? ?? 0;
    await db.upsertDailySummary(today, calories: prevCalories + a.calories);
    await loadAll();
  }

  Future<void> deleteActivity(int id) async {
    await db.deleteActivity(id);
    await loadAll();
  }

  Future<void> setDailySteps(int steps) async {
    final today = DateTime.now();
    await db.upsertDailySummary(today, steps: steps);
    await loadAll();
  }

  Future<void> setDailySleep(double hours) async {
    final today = DateTime.now();
    await db.upsertDailySummary(today, sleep: hours);
    await loadAll();
  }

  Future<List<Map<String, dynamic>>> weeklySummary() async {
    return await db.getLast7DaysSummary();
  }
}
