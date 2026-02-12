import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:live_coding_interview/src/modules/session_pulse/domain/model/trigger_report.dart';

class LoggerFormController extends ChangeNotifier {
  final List<TriggerReport> _reports = [];

  ///getter to access the reports list
  List<TriggerReport> get reports => _reports;

  /// Method to add reports to the list and notify the ui
  void addReport(TriggerReport report) {
    _reports.add(report);
    notifyListeners();
  }
}

final loggerFormProvider = ChangeNotifierProvider(
  (ref) => LoggerFormController(),
);
