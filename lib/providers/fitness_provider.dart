import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:pedometer/pedometer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:permission_handler/permission_handler.dart';

class FitnessProvider with ChangeNotifier {
  late Stream<StepCount> _stepCountStream;
  late Stream<PedestrianStatus> _pedestrianStatusStream;

  String _status = 'stopped';
  int _steps = 0;
  int _initialSteps = -1; 
  
  String get status => _status;
  int get steps => _steps;

  double get distanceKm => _steps * 0.000762; 
  double get caloriesBurned => _steps * 0.04; 

  FitnessProvider() {
    _initPlatformState();
  }

  void _onStepCount(StepCount event) async {
    if (_initialSteps == -1) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String today = DateTime.now().toIso8601String().split('T')[0];
      int savedInitialSteps = prefs.getInt('initialSteps_$today') ?? -1;

      if (savedInitialSteps == -1) {
        _initialSteps = event.steps;
        prefs.setInt('initialSteps_$today', _initialSteps);
      } else {
        _initialSteps = savedInitialSteps;
      }
    }

    _steps = event.steps - _initialSteps;
    if (_steps < 0) {
      _steps = 0; 
      _initialSteps = event.steps;
    }

    notifyListeners();
  }

  void _onPedestrianStatusChanged(PedestrianStatus event) {
    _status = event.status;
    notifyListeners();
  }

  void _onPedestrianStatusError(error) {
    _status = 'Error';
    notifyListeners();
  }

  void _onStepCountError(error) {
    _steps = 0;
    notifyListeners();
  }

  Future<void> _initPlatformState() async {
    if (await Permission.activityRecognition.request().isGranted) {
      try {
        _pedestrianStatusStream = Pedometer.pedestrianStatusStream;
        _pedestrianStatusStream
            .listen(_onPedestrianStatusChanged)
            .onError(_onPedestrianStatusError);

        _stepCountStream = Pedometer.stepCountStream;
        _stepCountStream.listen(_onStepCount).onError(_onStepCountError);
      } catch (e) {
        _status = 'Sensor error';
        notifyListeners();
      }
    } else {
      _status = 'Permission denied';
      notifyListeners();
    }
  }
}
