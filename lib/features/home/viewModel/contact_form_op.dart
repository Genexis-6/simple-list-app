import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:list_app/features/home/model/contact_model.dart';
import 'package:list_app/features/home/provider/contact_provider.dart';
import 'package:list_app/features/home/viewModel/hold_selected_image_path.dart';
import 'package:list_app/utils/notifications/snack_bar.dart';
import 'package:permission_handler/permission_handler.dart';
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
      HoldSelectedImagePath().clearImagePath();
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
      HoldSelectedImagePath().clearImagePath();
    }
  }

  // Function to pick image from gallery
  static Future<void> imagePicker(BuildContext context) async {
    // Request permissions
    final status = await requestPermissions();
    if (!status) {
      KSnackBar.show(
        context,
        message: 'Permission denied to access gallery/camera',
      );
      return;
    }

    // Pick image from gallery
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      HoldSelectedImagePath().setImagePath(image.path);
    }
  }

  // Permission request function
  static Future<bool> requestPermissions() async {
    var photosStatus = await Permission.photos.request();
    var cameraStatus = await Permission.camera.request();

    return photosStatus.isGranted && cameraStatus.isGranted;
  }
}
