import 'package:flutter/material.dart';
import 'package:list_app/features/home/view/widgets/add_contact_form.dart';
import 'package:list_app/utils/constants/sizes.dart';

class ShowModalForm {
  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // needed for keyboard
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(KSize.borderRaduisXXl)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: FractionallySizedBox(
          heightFactor: 0.65, // adjust this to control modal height
          child: AddContactForm(),
        ),
      ),
    );
  }
}
