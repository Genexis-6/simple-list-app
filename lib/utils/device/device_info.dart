import 'dart:io';

import 'package:flutter/material.dart';

class KDeviceInfo {
  static double deviceWidth(context) {
    return MediaQuery.of(context).size.width;
  }

  static double deviceHeight(context) {
    return MediaQuery.of(context).size.width;
  }

  static bool isIos() => Platform.isIOS;
  static bool isAndroid() => Platform.isAndroid;
}
