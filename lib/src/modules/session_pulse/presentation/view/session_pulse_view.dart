import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:live_coding_interview/src/modules/session_pulse/presentation/controller/session_pulse_controller.dart';
import 'package:live_coding_interview/src/modules/session_pulse/presentation/view/log_trigger_form_view.dart'
    show LogTriggerFormView;

class SessionPulseView extends ConsumerWidget {
  const SessionPulseView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(sessionPulseProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Session Pulse")),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => LogTriggerFormView()));
        },
        label: Text('Log Trigger'),
      ),
      body: StreamBuilder(
        stream: controller.therapistMessages,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          if (snapshot.hasData) {
            return Center(
              child: Column(
                children: [
                  Text(
                    snapshot.data ?? '',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  Text('Current Status: ${controller.status} '),

                  Text('Time Remaining: ${controller.timeRemaining} seconds'),
                ],
              ),
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
