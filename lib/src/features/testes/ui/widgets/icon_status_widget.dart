import 'package:flutter/material.dart';

class IconStatusWidget extends StatelessWidget {
  const IconStatusWidget({super.key, required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (status) {
      'ongoing' || 'started' => (Icons.timelapse, Colors.yellow),
      'submitted' || 'sended' => (Icons.send, Colors.blue),
      'done' || 'finished' => (Icons.done_all, Colors.green),
      'missing' || 'missed' || 'absent' => (Icons.close, Colors.red),
      _ => (Icons.timer, Colors.orange),
    };
    return Icon(icon, color: color);
  }
}
