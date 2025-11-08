import 'package:flutter/material.dart';
import 'package:list_app/common/widgets/default_text.dart';
import 'package:list_app/utils/constants/colors.dart';
import 'package:list_app/utils/constants/sizes.dart';

class DismisableBackground extends StatelessWidget {
  const DismisableBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.only(left: KSize.paddingMd),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
      ),
      child: Row(
        children: [
          Icon(Icons.edit_sharp, color: KColors.white,),
          SizedBox(width: KSize.paddingMd),
          DefaultText(
            text: 'Edit ',
            color: KColors.white,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}
