import 'package:flutter/material.dart';

import 'favorit_page.dart';
import 'jelajah_page.dart';
import 'profil_page.dart';

/// Halaman utama setelah login, dengan navigasi bawah 3 tab.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  final _pages = const [JelajahPage(), FavoritPage(), ProfilPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack menjaga isi tiap tab supaya tidak dimuat ulang saat pindah tab.
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Jelajah',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorit',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
