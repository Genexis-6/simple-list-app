// lib/features/home/view/widgets/contact_tile.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:list_app/common/widgets/default_text.dart';
import 'package:list_app/utils/constants/image_text.dart';
import 'package:list_app/utils/constants/sizes.dart';

class ContactTile extends StatelessWidget {
  const ContactTile({
    super.key,
    this.operation,
    required this.username,
    required this.phone,
    this.image,
  });

  final String username, phone;
  final String? image;
  final VoidCallback? operation;

  @override
  Widget build(BuildContext context) {


    return GestureDetector(
      onTap: operation,
      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: KSize.paddingMdX,
            horizontal: KSize.paddingMd,
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Theme.of(context).colorScheme.primary,
                backgroundImage: image != null
                    ? FileImage(File(image!)) as ImageProvider
                    : AssetImage(KImageText.emptyImage),
              ),
              const SizedBox(width: KSize.defaultSpacingMd),
      
              // NAME & PHONE
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DefaultText(
                      text: username,
                      fontWeight: FontWeight.w600,
                      fontSize: KSize.headingSize,
                      // color: colorScheme.onSurface,
                    ),
                    const SizedBox(height: KSize.defaultSpacingSm),
                    DefaultText(
                      text: phone,
                      // color: colorScheme.onSurface.withOpacity(0.7),
                      fontSize: 14,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
