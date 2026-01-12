import 'dart:io';

import 'package:flutter_jailbreak_detection_plus/flutter_jailbreak_detection_plus.dart';

class DeviceSecurityService {
  static Future<bool> isDeviceCompromised() async {
    try {
      if (Platform.isAndroid) {
        return await FlutterJailbreakDetectionPlus.jailbroken ||
            await FlutterJailbreakDetectionPlus.developerMode;
      }

      if (Platform.isIOS) {
        return await FlutterJailbreakDetectionPlus.jailbroken;
      }

      return false;
    } catch (_) {
      return false; // fail-safe
    }
  }
}
