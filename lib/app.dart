import 'package:material_ui/material_ui.dart';

import 'pages/higher_lower_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Higher or Lower',
      home: const HigherLowerPage(),
    );
  }
}
