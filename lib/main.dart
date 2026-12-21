import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'layar/alat.dart';
import 'layar/beranda.dart';
import 'layar/kebun.dart';
import 'layar/panduan.dart';
import 'layar/tanaman.dart';
import 'layar/tentang.dart';
import 'simpan.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Simpan.i.muat();
  runApp(const KebunKuApp());
}

class KebunKuApp extends StatelessWidget {
  const KebunKuApp({super.key});

  /// Font cadangan (dipakai test screenshot untuk emoji). Di HP dibiarkan kosong.
  static List<String>? fontCadangan;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KebunKu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF2E7D32),
        useMaterial3: true,
        fontFamilyFallback: fontCadangan,
        appBarTheme: const AppBarTheme(centerTitle: false),
      ),
      locale: const Locale('id'),
      supportedLocales: const [Locale('id'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const Rumah(),
    );
  }
}

class Rumah extends StatefulWidget {
  const Rumah({super.key});

  @override
  State<Rumah> createState() => _RumahState();
}

class _RumahState extends State<Rumah> {
  int _tab = 0;

  @override
  void initState() {
    super.initState();
    // Disclaimer wajib dibaca sekali saat pertama kali aplikasi dibuka.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!Simpan.i.setujuDisclaimer && mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(fullscreenDialog: true, builder: (_) => const LayarDisclaimer(pertama: true)),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _tab == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _tab = 0);
      },
      child: Scaffold(
        body: IndexedStack(
          index: _tab,
          children: [
            Beranda(keTab: (i) => setState(() => _tab = i)),
            const DaftarPanduan(),
            const DaftarTanaman(),
            const DaftarKebun(),
            const LayarAlat(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: (i) => setState(() => _tab = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Beranda'),
            NavigationDestination(
                icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Panduan'),
            NavigationDestination(icon: Icon(Icons.eco_outlined), selectedIcon: Icon(Icons.eco), label: 'Tanaman'),
            NavigationDestination(icon: Icon(Icons.yard_outlined), selectedIcon: Icon(Icons.yard), label: 'Kebunku'),
            NavigationDestination(
                icon: Icon(Icons.calculate_outlined), selectedIcon: Icon(Icons.calculate), label: 'Alat'),
          ],
        ),
      ),
    );
  }
}
