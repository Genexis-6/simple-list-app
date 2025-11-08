import 'package:flutter/material.dart';
import 'package:list_app/common/widgets/default_text.dart';
import 'package:list_app/utils/constants/sizes.dart';

class ContactTile extends StatelessWidget {
  const ContactTile({super.key, required this.username, required this.phone});

  final String username, phone;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(50),
            blurRadius: 0.5,
            offset: Offset(0, 1),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(
        vertical: KSize.paddingMdX,
        horizontal: KSize.paddingMd,
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 30, backgroundColor: Colors.white),
          const SizedBox(width: KSize.defaultSpacingMd),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DefaultText(
                text: username,
                fontWeight: FontWeight.w600,
                fontSize: KSize.headingSize,
              ),
              const SizedBox(width: KSize.defaultSpacingSm),
              DefaultText(text: phone, color: Colors.grey),
            ],
          ),
        ],
      ),
    );
  }
}
