import 'dart:io';

import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens the page of this app in the phone's settings, where the camera and
/// the microphone can be allowed.
Future<void> openPhoneSettings() async {
  try {
    if (Platform.isIOS) {
      await launchUrl(Uri.parse('app-settings:'));
    } else {
      await const MethodChannel('app.calolens/phone')
          .invokeMethod<void>('openSettings');
    }
  } on Exception {
    // The page still says where to allow it.
  }
}

/// Opens the page of the phone where this app may be allowed to show a message
/// at an exact second. The answer is known when the app comes back.
Future<void> askExactTimes() async {
  if (!Platform.isAndroid) return;
  await const MethodChannel('app.calolens/phone')
      .invokeMethod<void>('allowExactTimes');
}
