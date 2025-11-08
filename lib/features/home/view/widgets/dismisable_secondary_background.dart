import 'package:flutter/material.dart';
import 'package:list_app/common/widgets/default_text.dart';
import 'package:list_app/utils/constants/colors.dart';
import 'package:list_app/utils/constants/sizes.dart';

class DismisableSecondaryBackground extends StatelessWidget {
  const DismisableSecondaryBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      padding: EdgeInsets.only(right: KSize.paddingMd),
      decoration: BoxDecoration(
        color: KColors.error,
        borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          DefaultText(
            text: 'Delete',
            color: KColors.white,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(width: KSize.paddingMd),
          Icon(Icons.delete, color: Colors.white),
        ],
      ),
    );
  }
}
