import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:list_app/features/home/provider/change_app_theme.dart';
import 'package:list_app/features/home/provider/contact_provider.dart';
import 'package:list_app/features/home/view/screens/home_screen.dart';
import 'package:list_app/utils/constants/text.dart';
import 'package:list_app/utils/storage/app_storage.dart';
import 'package:list_app/utils/theme/theme.dart';
import 'package:provider/provider.dart';
import 'package:device_preview/device_preview.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppStorage.init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(
    DevicePreview(
      enabled: true,
      tools: const [...DevicePreview.defaultTools],
      builder: (context) => const ListApp(),
    ),
  );
}

class ListApp extends StatelessWidget {
  const ListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ContactProvider()..loadFromStorage(),
        ),
        ChangeNotifierProvider(create: (_) => ChangeAppTheme()),
      ],
      child: Consumer<ChangeAppTheme>(
        builder: (context, theme, child) => MaterialApp(
          title: KText.appName,
          debugShowCheckedModeBanner: false,
          theme: theme.appThemeState ? KAppTheme.light : KAppTheme.dark,
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
