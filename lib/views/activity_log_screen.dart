import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/activity_controller.dart';
import 'package:intl/intl.dart';

class ActivityLogScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<ActivityController>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Activity Log'),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blueAccent, Colors.purpleAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: ctrl.activities.isEmpty
          ? Center(
              child: Text(
                "No activities yet. Add one!",
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.all(12),
              itemCount: ctrl.activities.length,
              itemBuilder: (context, i) {
                final a = ctrl.activities[i];
                final dateStr = DateFormat.yMMMd().add_jm().format(a.date);

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  margin: EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blueAccent.withOpacity(0.2),
                      child: Icon(Icons.fitness_center, color: Colors.blueAccent),
                    ),
                    title: Text(
                      '${a.type} • ${a.durationMinutes} min',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('$dateStr • ${a.calories} kcal'),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () => ctrl.deleteActivity(a.id!),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
