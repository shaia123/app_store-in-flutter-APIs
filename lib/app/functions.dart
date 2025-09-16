import 'dart:io';

import 'package:complete_advanced_flutter/domain/model/model.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';

Future<DeviceInfo> getDeviceDetails() async {
  String name = "Unknown";
  String identifier = "Unknown";
  String version = "Unknown";
  DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();

  try {
    if (Platform.isAndroid) {
      // return device info for android
      var build = await deviceInfoPlugin.androidInfo;
      AndroidDeviceInfo androidInfo = await deviceInfoPlugin.androidInfo;
      // ignore: prefer_interpolation_to_compose_strings
      name = build.brand + " " + build.model;
      identifier = androidInfo.id;
      version = build.version.codename;
    } else if (Platform.isIOS) {
      // return device info for ios
      var build = await deviceInfoPlugin.iosInfo;
      // ignore: prefer_interpolation_to_compose_strings
      name = build.name + " " + build.model;
      identifier = build.identifierForVendor!;
      version = build.systemVersion;
      // IosDeviceInfo iosInfo = await deviceInfoPlugin.iosInfo;
      // name = iosInfo.name;
      // version = iosInfo.systemVersion;
    }
  } on PlatformException {
    // return default data here
    return DeviceInfo(name, identifier, version);
  }
  return DeviceInfo(name, identifier, version);
}

bool isEmailValid(String email) {
  return RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}\$").hasMatch(email);

}

