import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/activity_controller.dart';
import '../models/activity.dart';

class AddActivityScreen extends StatefulWidget {
  @override
  _AddActivityScreenState createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final _formKey = GlobalKey<FormState>();
  String _type = 'Running';
  final _durationCtl = TextEditingController();
  final _caloriesCtl = TextEditingController();

  @override
  void dispose() {
    _durationCtl.dispose();
    _caloriesCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<ActivityController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text('Add Activity'),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                value: _type,
                items: ['Running', 'Walking', 'Yoga', 'Gym']
                    .map((t) => DropdownMenuItem(child: Text(t), value: t))
                    .toList(),
                onChanged: (v) => setState(() => _type = v!),
                decoration: InputDecoration(
                  labelText: 'Activity Type',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _durationCtl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Duration (minutes)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (v) => v == null || v.isEmpty ? 'Enter duration' : null,
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _caloriesCtl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Calories burned',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (v) => v == null || v.isEmpty ? 'Enter calories' : null,
              ),
              SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final a = Activity(
                      type: _type,
                      date: DateTime.now(),
                      durationMinutes: int.parse(_durationCtl.text),
                      calories: int.parse(_caloriesCtl.text),
                    );
                    await ctrl.addActivity(a);
                    Navigator.pop(context);
                  }
                },
                icon: Icon(Icons.save),
                label: Text('Save Activity'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: Colors.blueAccent,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
