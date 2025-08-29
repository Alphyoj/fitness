import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../services/db_helper.dart';

class ProfileController extends ChangeNotifier {
  final DBHelper db;
  UserProfile? profile;

  ProfileController(this.db) {
    load();
  }

  Future<void> load() async {
    await db.init();
    profile = await db.getProfile();
    notifyListeners();
  }

  Future<void> save(UserProfile p) async {
    await db.saveProfile(p);
    profile = p;
    notifyListeners();
  }
}
