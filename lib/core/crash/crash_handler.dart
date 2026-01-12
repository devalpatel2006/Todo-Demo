import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'crash_state.dart';
import 'crash_wrapper.dart';

typedef AppBuilder = Widget Function();

class CrashHandler {
  static void run(AppBuilder appBuilder) {
    runZonedGuarded(
      () {
        // ✅ SAME ZONE
        WidgetsFlutterBinding.ensureInitialized();

        FlutterError.onError = (FlutterErrorDetails details) {
          FlutterError.presentError(details);

          if (kReleaseMode) {
            crashState.crash();
          }
        };

        runApp(CrashWrapper(appBuilder));
      },
      (error, stack) {
        if (kReleaseMode) {
          crashState.crash();
        }
      },
    );
  }
}
