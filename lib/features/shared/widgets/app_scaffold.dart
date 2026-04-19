import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/vitriol_theme.dart';

class AppScaffold extends StatelessWidget {
  final Widget child;

  const AppScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;

    return Scaffold(
      body: child,
      bottomNavigationBar: DecoratedBox(
        // Separador superior sutil: un borde de 1px con borderDim
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: VitrioleColors.borderDim, width: 1),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _indexForPath(location),
          onDestinationSelected: (index) => _navigate(context, index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'El Athanor',
            ),
            NavigationDestination(
              icon: Icon(Icons.camera_alt_outlined),
              selectedIcon: Icon(Icons.camera_alt),
              label: 'Destilación',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Perfil',
            ),
          ],
        ),
      ),
    );
  }

  int _indexForPath(String path) {
    if (path.startsWith('/scan')) return 1;
    if (path.startsWith('/profile')) return 2;
    return 0;
  }

  void _navigate(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go('/');
      case 1:
        context.go('/scan');
      case 2:
        context.go('/profile');
    }
  }
}
