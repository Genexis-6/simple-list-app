import 'package:flutter/material.dart';
import 'package:list_app/utils/constants/sizes.dart';

class DefaultInputDecorationStlye {

    static InputDecoration inputDecoration(String label, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: Colors.transparent,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
        borderSide: const BorderSide(color: Colors.blueGrey, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
        borderSide: const BorderSide(color: Colors.blueGrey, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
        borderSide: const BorderSide(color: Colors.red, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
        borderSide: const BorderSide(color: Colors.red, width: 2),
      ),
    );
  }

}