import 'package:flutter/material.dart';
import 'package:list_app/common/widgets/default_text.dart';
import 'package:list_app/utils/constants/sizes.dart';

class KSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 3),
    IconData? icon,
  }) {
    final snackBar = SnackBar(
      behavior: SnackBarBehavior.floating,
      duration: duration,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
      ),
      content: Row(
        children: [
          if (icon != null) ...[
            Icon(icon),
            const SizedBox(width: KSize.defaultSpacingSm),
          ],
          Expanded(
            child: DefaultText(text: message, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar() // hide any previous snackbar
      ..showSnackBar(snackBar);
  }
}
