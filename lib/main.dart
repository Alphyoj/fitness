import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/activity_controller.dart';
import 'controllers/profile_controller.dart';
import 'services/db_helper.dart';
import 'views/home_screen.dart';
import 'views/activity_log_screen.dart';
import 'views/progress_screen.dart';
import 'views/profile_screen.dart';
import 'views/add_activity_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = DBHelper();
  await db.init();
  runApp(MyApp(db));
}

class MyApp extends StatelessWidget {
  final DBHelper db;
  MyApp(this.db);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ActivityController(db)),
        ChangeNotifierProvider(create: (_) => ProfileController(db)),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Fitness Tracker',
        theme: ThemeData(primarySwatch: Colors.blue),
        initialRoute: '/',
        routes: {
          '/': (_) => HomeScreen(),
          '/activities': (_) => ActivityLogScreen(),
          '/progress': (_) => ProgressScreen(),
          '/profile': (_) => ProfileScreen(),
          '/add': (_) => AddActivityScreen(),
        },
      ),
    );
  }
}
