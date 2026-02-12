import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:live_coding_interview/src/modules/session_pulse/domain/model/trigger_report.dart';
import 'package:live_coding_interview/src/modules/session_pulse/presentation/controller/logger_form_controller.dart';

class LogTriggerFormView extends ConsumerStatefulWidget {
  const LogTriggerFormView({super.key});

  @override
  ConsumerState<LogTriggerFormView> createState() => _LogTriggerFormViewState();
}

class _LogTriggerFormViewState extends ConsumerState<LogTriggerFormView> {
  final TextEditingController _descriptionController = TextEditingController();
  int _selectedSeverity = 1;
  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(loggerFormProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Log Trigger Form")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return Material(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _descriptionController,
                        decoration: InputDecoration(
                          labelText: "Trigger Description",
                        ),
                      ),
                      SizedBox(height: 16),
                      DropdownButtonFormField<int>(
                        decoration: InputDecoration(labelText: "Severity"),
                        items: List.generate(
                          10,
                          (index) => DropdownMenuItem(
                            value: index + 1,
                            child: Text("Level ${index + 1}"),
                          ),
                        ),
                        onChanged: (value) {
                          setState(() {
                            _selectedSeverity = value ?? 1;
                          });
                        },
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (_descriptionController.text.isNotEmpty) {
                            controller.addReport(
                              TriggerReport(
                                description: _descriptionController.text,
                                severity: _selectedSeverity,
                              ),
                            );
                            _descriptionController.clear();
                            Navigator.of(context).pop();
                          }
                        },
                        child: Text("Submit"),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },

        child: Icon(Icons.add),
      ),
      body: Column(
        children: [
          if (controller.reports.isEmpty) ...[
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "No triggers logged yet. Tap the + button to add a new trigger report.",
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ),
          ] else ...[
            Expanded(
              child: ListView.builder(
                itemCount: controller.reports.length,
                itemBuilder: (context, index) {
                  final report = controller.reports[index];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.redAccent,
                        child: Text(report.severity.toString()),
                      ),
                      title: Text(report.description),
                      subtitle: Text("Severity: ${report.severity}"),
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}
