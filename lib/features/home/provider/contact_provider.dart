import 'package:flutter/material.dart';
import 'package:list_app/features/home/model/contact_model.dart';
import 'package:list_app/utils/notifications/snack_bar.dart';

class ContactProvider extends ChangeNotifier {
  final List<ContactModel> _allContacts = [];

  List<ContactModel> get allContact => _allContacts;

  void addContact(ContactModel contact) {
    if (_allContacts.contains(contact)) return;
    _allContacts.add(contact);
    notifyListeners();
  }

  void removeContact(context, ContactModel contact) {
    _allContacts.remove(contact);
    KSnackBar.show(context, message: 'Contact removed');
    notifyListeners();
  }

    void updateContact(ContactModel oldContact, ContactModel newContact) {
    int index = _allContacts.indexOf(oldContact);
    if (index != -1) {
      _allContacts[index] = newContact;
      notifyListeners();
    }
  }
}
