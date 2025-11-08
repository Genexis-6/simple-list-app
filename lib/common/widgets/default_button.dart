import 'package:flutter/material.dart';
import 'package:list_app/common/widgets/default_text.dart';
import 'package:list_app/utils/constants/sizes.dart';

class DefaultButton extends StatelessWidget {
  const DefaultButton({super.key, this.operation, required this.text});

  final VoidCallback? operation;
  final String text;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: operation,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: KSize.paddingMdX),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
        ),
      ),
      child: DefaultText(text: text, fontWeight: FontWeight.w600),
    );
  }
}
