import 'package:material_ui/material_ui.dart';

import 'theme/app_theme.dart';
import 'screens/main_navigation.dart';

void main() {
  runApp(const CoreShieldApp());
}

class CoreShieldApp extends StatelessWidget {
  const CoreShieldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Core Shield',
      theme: AppTheme.darkTheme,

      // MaterialApp provides MaterialLocalizations
      home: const MainNavigation(),
    );
  }
}
