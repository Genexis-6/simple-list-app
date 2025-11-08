import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:list_app/common/style/input_decoration_stlye.dart';
import 'package:list_app/common/widgets/default_text.dart';
import 'package:list_app/features/home/model/contact_model.dart';
import 'package:list_app/features/home/viewModel/contact_form_op.dart';
import 'package:list_app/features/home/viewModel/hold_selected_image_path.dart';
import 'package:list_app/utils/constants/colors.dart';
import 'package:list_app/utils/constants/sizes.dart';
import 'package:list_app/utils/constants/text.dart';
import 'package:list_app/utils/notifications/snack_bar.dart';
import 'package:list_app/utils/validators/form_validators.dart';
import 'package:permission_handler/permission_handler.dart';

class AddContactForm extends StatefulWidget {
  const AddContactForm({super.key});

  @override
  State<AddContactForm> createState() => _AddContactFormState();
}

class _AddContactFormState extends State<AddContactForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override void initState() {
    super.initState();
    
  }
  @override
  void dispose() {
    _usernameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          color: KColors.background,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(KSize.borderRaduisXXl),
            topRight: Radius.circular(KSize.borderRaduisXXl),
          ),
        ),
        padding: EdgeInsets.symmetric(
          vertical: KSize.paddingMdX,
          horizontal: KSize.paddingMd,
        ),
        child: Column(
          children: [
            DefaultText(
              text: KText.addContactHeading,
              fontWeight: FontWeight.w600,
              fontSize: KSize.headingSize,
              color: Colors.blueGrey,
            ),
            SizedBox(height: KSize.defaultSpacingMd),
            ValueListenableBuilder(
              valueListenable: HoldSelectedImagePath(),
              builder: (context, value, child) {
                return GestureDetector(
                  onTap: () async => await ContactFormOp.imagePicker(context),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.grey[300],
                    backgroundImage: value != null
                        ? FileImage(File(value))
                        : null,
                    child: value == null
                        ? Icon(Icons.camera_alt, size: 30, color: Colors.grey[700])
                        : null,
                  ),
                );
              }
            ),

            SizedBox(height: KSize.defaultSpacingMd),

            Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: _usernameController,
                    decoration: DefaultInputDecorationStlye.inputDecoration(
                      KText.usernameHintText,
                      KText.usernameLableText,
                    ),
                    validator: (value) => KFormValidators.validateName(value),
                  ),
                  SizedBox(height: KSize.paddingMd),
                  TextFormField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: DefaultInputDecorationStlye.inputDecoration(
                      KText.phonenumberHintText,
                      KText.phonenumberLabelText,
                    ),
                    validator: (value) => KFormValidators.validatePhone(value),
                  ),
                  SizedBox(height: KSize.paddingMdX),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => ContactFormOp.addContact(
                        context,
                        contact: ContactModel(
                          phone: _phoneController.text.trim(),
                          username: _usernameController.text.trim(),
                          profilePath: HoldSelectedImagePath().imagePath, // add image path here
                        ),
                        formState: _formKey,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey[700],
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          vertical: KSize.paddingMdX,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            KSize.borderRaduisMd,
                          ),
                        ),
                      ),
                      child: DefaultText(
                        text: KText.formButtonText,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
