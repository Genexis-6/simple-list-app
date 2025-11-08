import 'package:flutter/material.dart';
import 'package:list_app/utils/constants/sizes.dart';

class AddContactButton extends StatelessWidget {
  const AddContactButton({super.key, required this.operation});

  final VoidCallback operation;

  @override
  ElevatedButton build(BuildContext context) {
    return ElevatedButton(
      onPressed: operation,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(KSize.borderRaduisMd),
        ),
        elevation: 4,
        padding: const EdgeInsets.all(KSize.paddingMd),
        minimumSize: const Size(60, 60),
      ),
      child: Icon(
        Icons.add,
        size: KSize.iconMd, // your custom size constant
      ),
    );
  }
}
