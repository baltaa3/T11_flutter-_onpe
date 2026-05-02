import 'package:flutter/material.dart';
import '../widgets/onpe_app_bar.dart';
import '../widgets/onpe_bottom_nav.dart';
import 'tabs/actas_tab.dart';
import 'tabs/participacion_tab.dart';
import 'tabs/presidencial_tab.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _titles = [
    'ONPE - ELECCIONES 2016',
    'ONPE - ELECCIONES 2016',
    'ONPE 2016',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: OnpeAppBar(title: _titles[_index]),
      body: IndexedStack(
        index: _index,
        children: const [
          PresidencialTab(),
          ParticipacionTab(),
          ActasTab(),
        ],
      ),
      bottomNavigationBar: OnpeBottomNav(
        currentIndex: _index,
        onChanged: (i) => setState(() => _index = i),
      ),
    );
  }
}
