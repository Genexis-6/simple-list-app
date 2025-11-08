import 'dart:io';

import 'package:flutter/material.dart';
import 'package:list_app/common/style/input_decoration_stlye.dart';
import 'package:list_app/common/widgets/default_text.dart';
import 'package:list_app/features/home/model/contact_model.dart';
import 'package:list_app/features/home/viewModel/contact_form_op.dart';
import 'package:list_app/features/home/viewModel/hold_selected_image_path.dart';
import 'package:list_app/utils/constants/colors.dart';
import 'package:list_app/utils/constants/sizes.dart';
import 'package:list_app/utils/constants/text.dart';
import 'package:list_app/utils/validators/form_validators.dart';

class EdithContactForm extends StatefulWidget {
  const EdithContactForm({super.key, required this.contact});
  final ContactModel contact;
  @override
  State<EdithContactForm> createState() => _EdithContactFormState();
}

class _EdithContactFormState extends State<EdithContactForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    HoldSelectedImagePath().setImagePath(widget.contact.profilePath);
    _usernameController.text = widget.contact.username;
    _phoneController.text = widget.contact.phone;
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
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(KSize.borderRaduisXXl),
            topRight: Radius.circular(KSize.borderRaduisXXl),
          ),
        ),
        padding: EdgeInsets.symmetric(
          vertical: KSize.paddingMdX,
          horizontal: KSize.paddingMd,
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              DefaultText(
                text: KText.editContactHeading,
                fontWeight: FontWeight.w600,
                fontSize: KSize.headingSize,
              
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
                          ? Icon(
                              Icons.camera_alt,
                              size: 30,
                              color: Colors.grey[700],
                            )
                          : null,
                    ),
                  );
                },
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
                        onPressed: () => ContactFormOp.editContact(
                          context,
                          oldContact: widget.contact,
                          newContact: ContactModel(
                            profilePath: HoldSelectedImagePath().imagePath,
                            phone: _phoneController.text.trim(),
                            username: _usernameController.text.trim(),
                          ),
                          formState: _formKey,
                        ),
                        style: ElevatedButton.styleFrom(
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
                          text: KText.edithButtonText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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
