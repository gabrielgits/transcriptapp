import 'package:flutter/material.dart';
import 'package:transcriptapp/src/shared/design/app_colors.dart';
import 'package:transcriptapp/src/shared/design/app_theme.dart';

/// Grades go from 0 to 20; 10 is the pass mark.
const passMark = 10.0;

/// Green for a pass, red for a fail.
Color scoreColor(BuildContext context, double score) =>
    score >= passMark ? context.palette.success : context.palette.danger;

/// Tone for a percentage (attendance).
AppTone percentTone(double percent) => switch (percent) {
      >= 90 => AppTone.green,
      >= 70 => AppTone.blue,
      >= 50 => AppTone.yellow,
      _ => AppTone.red,
    };

/// Tone and icon for a test status (`pending` / `ongoing` / `finished` / `missing`).
(AppTone, IconData) statusStyle(String status) => switch (status) {
      'ongoing' || 'started' => (AppTone.blue, Icons.play_arrow_rounded),
      'finished' || 'done' || 'submitted' || 'sended' => (AppTone.green, Icons.check_rounded),
      'missing' || 'missed' || 'absent' => (AppTone.red, Icons.close_rounded),
      _ => (AppTone.yellow, Icons.schedule_rounded),
    };
