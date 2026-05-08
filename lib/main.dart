import 'package:flutter/cupertino.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'pages/root_tab.dart';
import 'pages/user_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);

  await UserModel.load();

  print("DATA LOADED: ${UserModel.name}");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,

      theme: const CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: CupertinoColors.activeBlue,

        // 🔥 INI YANG BIKIN FONT KAYAK IOS
        textTheme: CupertinoTextThemeData(
          textStyle: TextStyle(
            fontFamily: '.SF Pro Text',
          ),
        ),
      ),

      home: const RootTab(),
    );
  }
}