import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../controllers/activity_controller.dart';
import 'package:intl/intl.dart';

class ProgressScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<ActivityController>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Progress (Last 7 days)'),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: ctrl.weeklySummary(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

          final data = snapshot.data!;
          final bars = <BarChartGroupData>[];
          final labels = <String>[];

          for (int i = 0; i < data.length; i++) {
            final day = DateTime.fromMillisecondsSinceEpoch(data[i]['date'] as int);
            labels.add(DateFormat.E().format(day)); 
            final steps = data[i]['steps'] as int;
            bars.add(BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: steps.toDouble(),
                  width: 18,
                  borderRadius: BorderRadius.circular(6),
                  color: Colors.blueAccent,
                )
              ],
            ));
          }

          return Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Steps (last 7 days)',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                Expanded(
                  child: BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.spaceAround,
                      maxY: (bars.map((b) => b.barRods[0].toY).reduce((a, b) => a > b ? a : b)) + 1000,
                      barGroups: bars,
                      gridData: FlGridData(show: true, drawVerticalLine: false),
                      borderData: FlBorderData(show: false),
                      titlesData: FlTitlesData(
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              final idx = value.toInt();
                              if (idx < 0 || idx >= labels.length) return SizedBox.shrink();
                              return Text(labels[idx], style: TextStyle(fontWeight: FontWeight.w600));
                            },
                            reservedSize: 32,
                          ),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: true, reservedSize: 42),
                        ),
                        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
