import 'package:flutter/material.dart';
import 'package:list_app/common/widgets/default_text.dart';
import 'package:list_app/utils/constants/sizes.dart';

class DismisableSecondaryBackground extends StatelessWidget {
  const DismisableSecondaryBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      padding: EdgeInsets.only(right: KSize.paddingMd),
      decoration: BoxDecoration(
        color: Colors.red[400],
        borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(100),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          DefaultText(
            text: 'Delete',
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(width: KSize.paddingMd),
          Icon(Icons.delete, color: Colors.white),
        ],
      ),
    );
  }
}
