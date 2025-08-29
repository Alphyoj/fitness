import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/activity_controller.dart';
import '../widgets/summary_card.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<ActivityController>(context);
    final quote = "Small steps every day — progress is progress.";

    return Scaffold(
      appBar: AppBar(
        title: Text('Fitness Tracker'),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blueAccent, Colors.purpleAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.person_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ProfileScreen()),
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ctrl.loadAll(),
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              
              Row(
                children: [
                  Expanded(
                    child: SummaryCard(
                      title: 'Steps',
                      value: ctrl.dailySteps.toString(),
                      icon: Icons.directions_walk,
                      color: Colors.orange,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: SummaryCard(
                      title: 'Calories',
                      value: ctrl.dailyCalories.toString(),
                      icon: Icons.local_fire_department,
                      color: Colors.redAccent,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
             
              SummaryCard(
                title: 'Sleep (hrs)',
                value: ctrl.dailySleep.toStringAsFixed(1),
                icon: Icons.bedtime,
                color: Colors.indigo,
              ),
              SizedBox(height: 20),
             
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 3,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    quote,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      fontSize: 16,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24),
            
              ElevatedButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/add'),
                icon: Icon(Icons.add, size: 20),
                label: Text('Add Activity'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: Colors.blueAccent,
                ),
              ),
              SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/activities'),
                icon: Icon(Icons.history),
                label: Text('View Activity Log'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: Colors.deepPurpleAccent,
                ),
              ),
              SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/progress'),
                icon: Icon(Icons.show_chart),
                label: Text('View Progress'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: Colors.teal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
