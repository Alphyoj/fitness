import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/profile_controller.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<ProfileController>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.purpleAccent, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () async {
              final updated = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      EditProfileScreen(profile: controller.profile),
                ),
              );

              if (updated != null) {
                controller.save(updated);
              }
            },
          ),
        ],
      ),
      body: controller.profile == null
          ? Center(child: Text("No profile found. Click edit to add one."))
          : Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage('assets/profile.png'),
                  ),
                  SizedBox(height: 12),
                  Text(
                    controller.profile!.name,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Text("Age: ${controller.profile!.age}",
                      style: TextStyle(color: Colors.grey[600])),
                  SizedBox(height: 20),
                  Card(
                    child: ListTile(
                      leading:
                          Icon(Icons.monitor_weight, color: Colors.blueAccent),
                      title: Text("Weight: ${controller.profile!.weight} kg"),
                    ),
                  ),
                  Card(
                    child: ListTile(
                      leading: Icon(Icons.height, color: Colors.green),
                      title: Text("Height: ${controller.profile!.height} cm"),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
