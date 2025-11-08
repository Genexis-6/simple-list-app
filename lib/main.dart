import 'package:flutter/material.dart';
import 'package:list_app/features/home/provider/contact_provider.dart';
import 'package:list_app/features/home/view/screens/home_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const ListApp());
}

class ListApp extends StatelessWidget {
  const ListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ContactProvider(),
      child: MaterialApp(
        title: "List App",
        debugShowCheckedModeBanner: false,
        home: HomeScreen(),
      ),
    );
  }
}
