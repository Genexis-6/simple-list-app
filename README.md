# list_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.



# 📱 List App

A simple yet powerful **Phone Book App** built with **Flutter**, designed to help users manage their contacts easily and efficiently.

---

## 🚀 Overview

**Phone Book App** allows users to **add**, **edit**, and **delete** contacts seamlessly.  
Users can also personalize their contacts by adding profile photos through the **Image Picker**.

### ✨ Key Features
- ➕ **Add Contacts:** Tap the floating action button to create a new contact. You can optionally attach a profile image.  
- ✏️ **Edit Contacts:** Edit existing contacts either by swiping from **left to right** or by simply tapping on a contact.  
- 🗑️ **Delete Contacts:** Remove unwanted contacts by swiping from **right to left**.  
- 💾 **Local Storage:** All contacts are saved locally on the device using **Shared Preferences**.

---

## 🧩 Project Structure

The project follows a **feature-based folder structure** for better scalability and organization.

### 🧠 State Management
- **ValueNotifier** – Used for managing simple or single-value states.  
- **Provider** – The main state management solution for handling and sharing the contact list across multiple screens.

### 💾 Local Storage
- Implemented with **Shared Preferences** for caching and retrieving user contacts locally.

---

## 🛠️ Packages Used

| Package | Purpose |
|----------|----------|
| **image_picker** | Allows users to select images from their gallery or take new photos using the camera. |
| **shared_preferences** | Used to store and retrieve user contacts locally on the device. |
| **permission_handler** | Manages camera and storage permissions for a smooth image selection process. |
| **device_preview** | Helps preview the app’s UI across multiple device types and screen sizes. |
| **provider** | Handles state management efficiently across the app. |
| **google_fonts** | Enhances the app’s typography with custom fonts. |

---
