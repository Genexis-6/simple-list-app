import 'package:flutter/material.dart';
import 'package:list_app/features/home/model/contact_model.dart';
import 'package:list_app/features/home/provider/contact_provider.dart';
import 'package:provider/provider.dart';

class AddContactFormOp {
  static void addContact(
    BuildContext context, {
    required ContactModel contact,
    required GlobalKey<FormState> formState,
  }) {
    if (formState.currentState!.validate()) {
      context.read<ContactProvider>().addContact(contact);
      Navigator.pop(context);
    }
  }
}
