import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/profile_stats_provider.dart';
import '../../profile/alchemical_avatar.dart';
import '../../profile/alchemical_title.dart';

class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final currentPath = GoRouterState.of(context).uri.path;

    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            // Header
            InkWell(
              onTap: () {
                Navigator.of(context).pop();
                context.go('/profile');
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
                color: Theme.of(context).colorScheme.primaryContainer,
                child: Row(
                  children: [
                    AlchemicalAvatar(
                      avatarId: user?.avatarId ?? 'mercury',
                      radius: 26,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ref.watch(profileStatsProvider).maybeWhen(
                                  data: (s) => getTituloAlquimico(s.totalItems).titulo(context),
                                  orElse: () => context.l10n.profileTitle,
                                ),
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: Theme.of(context).colorScheme.onPrimaryContainer.withAlpha(180),
                                  letterSpacing: 0.8,
                                ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            user?.email ?? '',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Navigation items
            _DrawerTile(
              icon: Icons.style_outlined,
              selectedIcon: Icons.style,
              label: context.l10n.navCollection,
              selected: currentPath.startsWith('/collection'),
              onTap: () {
                Navigator.of(context).pop();
                context.go('/collection');
              },
            ),
            _DrawerTile(
              icon: Icons.inventory_2_outlined,
              selectedIcon: Icons.inventory_2,
              label: context.l10n.navLocations,
              selected: currentPath.startsWith('/locations'),
              onTap: () {
                Navigator.of(context).pop();
                context.go('/locations');
              },
            ),
            _DrawerTile(
              icon: Icons.layers_outlined,
              selectedIcon: Icons.layers,
              label: context.l10n.navDecks,
              selected: currentPath.startsWith('/decks'),
              onTap: () {
                Navigator.of(context).pop();
                context.go('/decks');
              },
            ),
            _DrawerTile(
              icon: Icons.search_outlined,
              selectedIcon: Icons.search,
              label: context.l10n.navSearch,
              selected: currentPath.startsWith('/search'),
              onTap: () {
                Navigator.of(context).pop();
                context.go('/search');
              },
            ),
            _DrawerTile(
              icon: Icons.upload_file_outlined,
              selectedIcon: Icons.upload_file,
              label: context.l10n.navImport,
              selected: currentPath.startsWith('/import'),
              onTap: () {
                Navigator.of(context).pop();
                context.go('/import');
              },
            ),
            const Divider(),
            _DrawerTile(
              icon: Icons.logout,
              selectedIcon: Icons.logout,
              label: context.l10n.actionLogout,
              selected: false,
              onTap: () {
                Navigator.of(context).pop();
                ref.read(authNotifierProvider.notifier).logout();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _DrawerTile({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        selected ? selectedIcon : icon,
        color: selected ? Theme.of(context).colorScheme.primary : null,
      ),
      title: Text(
        label,
        style: TextStyle(
          color: selected ? Theme.of(context).colorScheme.primary : null,
          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: selected,
      selectedTileColor:
          Theme.of(context).colorScheme.primaryContainer.withAlpha(100),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      onTap: onTap,
    );
  }
}
