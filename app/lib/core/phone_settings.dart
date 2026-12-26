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
