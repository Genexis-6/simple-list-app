import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:list_app/features/home/model/contact_model.dart';
import 'package:list_app/utils/constants/text.dart';
import 'package:list_app/utils/notifications/snack_bar.dart';
import 'package:list_app/utils/storage/app_storage.dart';
class ContactProvider extends ChangeNotifier {
  final List<ContactModel> _allContacts = [];

  List<ContactModel> get allContact => _allContacts;

  // Add contact
  void addContact(ContactModel contact) async {
    if (_allContacts.contains(contact)) return;
    _allContacts.add(contact);

    // Save full list
    await _saveToStorage();
    notifyListeners();
  }

  // Remove contact
  void removeContact(BuildContext context, ContactModel contact) async {
    _allContacts.remove(contact);
    await _saveToStorage();
    if(context.mounted) KSnackBar.show(context, message: 'Contact removed');
    notifyListeners();
  }

  // Update contact
  void updateContact(ContactModel oldContact, ContactModel newContact) async {
    int index = _allContacts.indexOf(oldContact);
    if (index != -1) {
      _allContacts[index] = newContact;
      await _saveToStorage();
      notifyListeners();
    }
  }

  // Load all contacts from storage
  Future<void> loadFromStorage() async {
    String? data = AppStorage.get(KText.contactKey);
    if (data != null) {
      List<dynamic> jsonList = jsonDecode(data);
      _allContacts.clear();
      _allContacts.addAll(jsonList.map((e) => ContactModel.fromJson(e)));
      notifyListeners();
    }
  }

  // save all contacts to storage
  Future<void> _saveToStorage() async {
    String jsonString = jsonEncode(_allContacts.map((c) => c.toJson()).toList());
    await AppStorage.add(key: KText.contactKey, value: jsonString);
  }
}
