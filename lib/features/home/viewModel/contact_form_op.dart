import 'package:flutter/material.dart';
import 'package:list_app/features/home/model/contact_model.dart';
import 'package:list_app/features/home/provider/contact_provider.dart';
import 'package:list_app/utils/notifications/snack_bar.dart';
import 'package:provider/provider.dart';

class ContactFormOp {
  static void addContact(
    BuildContext context, {
    required ContactModel contact,
    required GlobalKey<FormState> formState,
  }) {
    if (formState.currentState!.validate()) {
      context.read<ContactProvider>().addContact(contact);
      Navigator.pop(context);
      KSnackBar.show(context, message: 'Contact added');
    }
  }


  static void editContact(
    BuildContext context, {
    required ContactModel oldContact,
    required ContactModel newContact,
    required GlobalKey<FormState> formState,
  }) {
    if (formState.currentState!.validate()) {
      context.read<ContactProvider>().updateContact(oldContact, newContact);
      Navigator.pop(context);
      KSnackBar.show(context, message: 'Contact updated');
    }
  }
}
