import 'package:flutter/material.dart';
import 'package:list_app/common/widgets/default_text.dart';
import 'package:list_app/utils/constants/image_text.dart';
import 'package:list_app/utils/constants/sizes.dart';

class PhoneLogEmpty extends StatelessWidget {
  const PhoneLogEmpty({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(
              width: KSize.emptyImageSize,
              height:  KSize.emptyImageSize,
              image: AssetImage(KImageText.emptyLogPath)),
            const SizedBox(height: KSize.defaultSpacingMd),
            DefaultText(
              text: "Phone Book is Empty",
              fontWeight: FontWeight.w600,
              fontSize: KSize.headingSize,
            ),
          ],
        ),
      ),
    );
  }
}