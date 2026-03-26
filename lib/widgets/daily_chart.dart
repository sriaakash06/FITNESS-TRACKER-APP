import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class DailyChart extends StatelessWidget {
  final int currentSteps;

  const DailyChart({super.key, required this.currentSteps});

  @override
  Widget build(BuildContext context) {
    // A mock chart simulating data relative to current steps for demonstration
    // Since there is no localized DB to store all historical hourly values yet, 
    // this visualizes past activity leading up to the current steps dynamically.
    final List<FlSpot> spots = [];
    int baseSteps = 0;
    for (int i = 0; i < 7; i++) {
        // mock a gradual increase up to the currentSteps
        double fraction = (i / 6.0);
        baseSteps = (currentSteps * fraction).round();
        spots.add(FlSpot(i.toDouble(), baseSteps.toDouble()));
    }

    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: FlTitlesData(
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Today'];
                if (value.toInt() < days.length && value.toInt() >= 0) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(days[value.toInt()], style: const TextStyle(color: Colors.white54, fontSize: 10)),
                  );
                }
                return const Text('');
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots.isEmpty ? const [FlSpot(0, 0)] : spots,
            isCurved: true,
            color: Colors.tealAccent,
            barWidth: 4,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              color: Colors.tealAccent.withOpacity(0.2),
            ),
          ),
        ],
      ),
    );
  }
}
