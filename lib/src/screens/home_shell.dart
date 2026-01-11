// home_shell.dart - SÖZLÜKSÜZ TEMİZ HALİ
import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'topics_screen.dart';
import 'emergency_screen.dart';
import 'profile_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  final _pages = const [
    HomeScreen(),
    TopicsScreen(),
    EmergencyScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    const emergencyRed = Color(0xFFD32F2F); // Ana uygulama rengi
    
    return WillPopScope(
      onWillPop: () async {
        // Back tuşunda:
        // - Ana sayfa dışındaysak ana sayfaya dön.
        // - Ana sayfadaysak çıkış onayı sor.
        if (_index != 0) {
          setState(() => _index = 0);
          return false;
        }

        final shouldExit = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Uygulamadan çıkılsın mı?'),
            content: const Text('Çıkmak istediğinize emin misiniz?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('İptal'),
              ),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Çık'),
              ),
            ],
          ),
        );
        return shouldExit ?? false;
      },
      child: Scaffold(
        body: _pages[_index],
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: emergencyRed, // 🔴 NAVBAR ARKA PLANI KIRMIZI
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
            border: Border(
              top: BorderSide(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
            ),
          ),
          child: SafeArea(
            top: false,
            child: NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: (v) => setState(() => _index = v),
              backgroundColor: Colors.transparent, // Şeffaf yap ki kırmızı arkaplan görünsün
              indicatorColor: Colors.white.withOpacity(0.2), // Seçili gösterge
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow, // Her zaman label göster
              surfaceTintColor: Colors.transparent, // Yüzey renk efekti kaldır
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined, color: Colors.white70),
                  selectedIcon: Icon(Icons.home, color: Colors.white),
                  label: 'Ana Sayfa',
                  tooltip: 'Ana Sayfa',
                ),
                NavigationDestination(
                  icon: Icon(Icons.menu_book_outlined, color: Colors.white70),
                  selectedIcon: Icon(Icons.menu_book, color: Colors.white),
                  label: 'Konular',
                  tooltip: 'Konular',
                ),
                NavigationDestination(
                  icon: Icon(Icons.warning_amber_outlined, color: Colors.white70),
                  selectedIcon: Icon(Icons.warning_amber, color: Colors.white),
                  label: 'Acil',
                  tooltip: 'Acil Durum',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outlined, color: Colors.white70),
                  selectedIcon: Icon(Icons.person, color: Colors.white),
                  label: 'Profil',
                  tooltip: 'Profil',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}