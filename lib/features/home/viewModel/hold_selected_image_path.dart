import 'package:flutter/cupertino.dart';

class HoldSelectedImagePath extends ValueNotifier<String?> {
  static final HoldSelectedImagePath _holdSelectedImagePath =
      HoldSelectedImagePath._internal();

  factory HoldSelectedImagePath() {
    return _holdSelectedImagePath;
  }

  HoldSelectedImagePath._internal() : super(null);

  String? get imagePath => value;

  void setImagePath(String? path) {
    value = path;
    notifyListeners();
  }

  void clearImagePath() {
    value = null;
    notifyListeners();
  }
}
