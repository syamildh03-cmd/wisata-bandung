import 'package:material_ui/material_ui.dart';

import 'detail_screen.dart';

void main() {
  runApp(const WisataBandungApp());
}

class WisataBandungApp extends StatelessWidget {
  const WisataBandungApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seedColor = Color(0xFF2E6B5A);

    return MaterialApp(
      title: 'Wisata Bandung',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F7F2),
      ),
      home: const DetailScreen(),
    );
  }
}
