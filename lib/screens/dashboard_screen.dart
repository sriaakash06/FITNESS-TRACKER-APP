import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/fitness_provider.dart';
import '../widgets/stat_card.dart';
import '../widgets/daily_chart.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fitness Tracker', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Consumer<FitnessProvider>(
        builder: (context, provider, child) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Today\'s Activity',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  // Main Step Circle
                  Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 250,
                          height: 250,
                          child: CircularProgressIndicator(
                            value: (provider.steps / 10000).clamp(0.0, 1.0),
                            strokeWidth: 15,
                            backgroundColor: Colors.white12,
                            color: Colors.tealAccent,
                            strokeCap: StrokeCap.round,
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${provider.steps}',
                              style: const TextStyle(fontSize: 56, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                            const Text(
                              'Steps',
                              style: TextStyle(fontSize: 20, color: Colors.white70),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Status: ${provider.status}',
                              style: const TextStyle(fontSize: 14, color: Colors.tealAccent),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Dist and Cal stats
                  Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          title: 'Distance',
                          value: '${provider.distanceKm.toStringAsFixed(2)} km',
                          icon: Icons.directions_run,
                          color: Colors.blueAccent,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: StatCard(
                          title: 'Calories',
                          value: '${provider.caloriesBurned.toStringAsFixed(0)} kcal',
                          icon: Icons.local_fire_department,
                          color: Colors.orangeAccent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  // Chart for visual updates
                  const Text(
                    'Activity Trends',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 250,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: DailyChart(
                      currentSteps: provider.steps,
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
