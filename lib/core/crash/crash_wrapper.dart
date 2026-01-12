import 'package:flutter/material.dart';

import 'crash_screen.dart';
import 'crash_state.dart';

class CrashWrapper extends StatelessWidget {
  final Widget Function() appBuilder;

  const CrashWrapper(this.appBuilder, {super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: crashState, // ✅ SAME INSTANCE
      builder: (_, __) {
        if (crashState.hasCrashed) {
          return CrashScreen(onRestart: crashState.reset);
        }
        return appBuilder();
      },
    );
  }
}
