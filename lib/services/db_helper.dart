import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/activity.dart';
import '../models/user_profile.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  Database? _db;

  Future<void> init() async {
    if (_db != null) return;

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'fitness.db');

    _db = await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE activities(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        type TEXT,
        date INTEGER,
        duration INTEGER,
        calories INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE profile(
        id INTEGER PRIMARY KEY,
        name TEXT,
        age INTEGER,
        weight REAL,
        height REAL
      )
    ''');

    await db.execute('''
      CREATE TABLE daily_summary(
        date INTEGER PRIMARY KEY,
        steps INTEGER,
        calories INTEGER,
        sleep REAL
      )
    ''');
  }

 
  Future<int> insertActivity(Activity a) async {
    final db = _db!;
    return await db.insert('activities', a.toMap());
  }

  Future<List<Activity>> getAllActivities() async {
    final db = _db!;
    final res = await db.query('activities', orderBy: 'date DESC');
    return res.map((e) => Activity.fromMap(e)).toList();
  }

  Future<int> deleteActivity(int id) async {
    final db = _db!;
    return await db.delete('activities', where: 'id = ?', whereArgs: [id]);
  }


  Future<void> upsertDailySummary(DateTime date,
      {int? steps, int? calories, double? sleep}) async {
    final db = _db!;
    final key = DateTime(date.year, date.month, date.day)
        .millisecondsSinceEpoch;
    final existing =
        await db.query('daily_summary', where: 'date = ?', whereArgs: [key]);
    if (existing.isEmpty) {
      await db.insert('daily_summary', {
        'date': key,
        'steps': steps ?? 0,
        'calories': calories ?? 0,
        'sleep': sleep ?? 0.0,
      });
    } else {
      final row = existing.first;
      final newSteps = (steps ?? row['steps'] as int);
      final newCalories = (calories ?? row['calories'] as int);
      final newSleep = (sleep ?? (row['sleep'] as num).toDouble());
      await db.update(
        'daily_summary',
        {'steps': newSteps, 'calories': newCalories, 'sleep': newSleep},
        where: 'date = ?',
        whereArgs: [key],
      );
    }
  }

  Future<Map<String, dynamic>?> getDailySummary(DateTime date) async {
    final db = _db!;
    final key = DateTime(date.year, date.month, date.day)
        .millisecondsSinceEpoch;
    final res =
        await db.query('daily_summary', where: 'date = ?', whereArgs: [key]);
    if (res.isEmpty) return null;
    return res.first;
  }

  Future<List<Map<String, dynamic>>> getLast7DaysSummary() async {
    final db = _db!;
    final now = DateTime.now();
    final List<Map<String, dynamic>> out = [];
    for (int i = 6; i >= 0; i--) {
      final d = DateTime(now.year, now.month, now.day)
          .subtract(Duration(days: i));
      final key = d.millisecondsSinceEpoch;
      final res =
          await db.query('daily_summary', where: 'date = ?', whereArgs: [key]);
      if (res.isEmpty) {
        out.add({'date': key, 'steps': 0, 'calories': 0, 'sleep': 0.0});
      } else {
        out.add(res.first);
      }
    }
    return out;
  }

 
  Future<void> saveProfile(UserProfile p) async {
    final db = _db!;
    await db.insert('profile', p.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<UserProfile?> getProfile() async {
    final db = _db!;
    final res = await db.query('profile', limit: 1);
    if (res.isEmpty) return null;
    return UserProfile.fromMap(res.first);
  }
}
