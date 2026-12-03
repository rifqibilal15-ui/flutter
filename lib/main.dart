import 'package:material_ui/material_ui.dart';

import 'detail_screen.dart';

void main() {
  runApp(const WisataBandungApp());
}

class WisataBandungApp extends StatelessWidget {
  const WisataBandungApp({super.key});

  @override
  Widget build(BuildContext context) {
    const forestGreen = Color(0xFF315C45);

    return MaterialApp(
      title: 'Wisata Bandung',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: forestGreen,
          primary: forestGreen,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F8F5),
        useMaterial3: true,
      ),
      home: const DetailScreen(),
    );
  }
}
