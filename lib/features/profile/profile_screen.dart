import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../models/auth.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_stats_provider.dart';
import '../../services/auth_service.dart';
import '../shared/widgets/app_drawer.dart';
import 'alchemical_avatar.dart';
import 'alchemical_title.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final statsAsync = ref.watch(profileStatsProvider);
    final totalItems = statsAsync.valueOrNull?.totalItems ?? 0;
    final titulo = getTituloAlquimico(totalItems);
    final progreso = getProgresoTitulo(totalItems);
    final minSiguiente = getMinSiguienteTitulo(totalItems);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('El Adepto')),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _AvatarHeader(
              user: user,
              titulo: titulo,
              onEditAvatar: () => _mostrarSelectorAvatar(context, ref, user),
            ),
            const SizedBox(height: 20),
            statsAsync.when(
              data: (_) => _TituloCard(
                titulo: titulo,
                totalItems: totalItems,
                totalCards: statsAsync.valueOrNull?.totalCards ?? 0,
                progreso: progreso,
                minSiguiente: minSiguiente,
              ),
              loading: () => const LinearProgressIndicator(),
              error: (_, __) => _TituloCard(
                titulo: titulo,
                totalItems: 0,
                totalCards: 0,
                progreso: 0,
                minSiguiente: getMinSiguienteTitulo(0),
              ),
            ),
            const SizedBox(height: 20),
            _InfoCard(
              user: user,
              onEditName: () => _mostrarEditorNombre(context, ref, user),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.lock_reset_outlined),
                label: const Text('Cambiar contraseña'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () => context.go('/profile/change-password'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.devices_outlined),
                label: const Text('Sesiones activas'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () => context.go('/profile/devices'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text('Cerrar sesión'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: colorScheme.error,
                  side: BorderSide(color: colorScheme.error),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () => _confirmLogout(context, ref),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _mostrarSelectorAvatar(BuildContext context, WidgetRef ref, UserResponse? user) async {
    if (user == null) return;

    // Capturamos el messenger antes del gap asíncrono
    final messenger = ScaffoldMessenger.of(context);
    String seleccionado = user.avatarId;

    final confirmado = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Elige tu emblema',
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                'El símbolo que te representa en el laboratorio.',
                style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                      color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: 24),
              AlchemicalAvatarPicker(
                selectedAvatarId: seleccionado,
                onSelected: (id) => setModalState(() => seleccionado = id),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(false),
                    child: const Text('Cancelar'),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () => Navigator.of(ctx).pop(true),
                    child: const Text('Confirmar'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    if (confirmado == true && seleccionado != user.avatarId) {
      await _guardarAvatar(messenger, ref, seleccionado);
    }
  }

  Future<void> _mostrarEditorNombre(BuildContext context, WidgetRef ref, UserResponse? user) async {
    if (user == null) return;

    final messenger = ScaffoldMessenger.of(context);
    final controller = TextEditingController(text: user.fullName ?? '');

    final confirmado = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          24,
          24,
          24,
          MediaQuery.of(ctx).viewInsets.bottom + 40,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Editar nombre', style: Theme.of(ctx).textTheme.titleLarge),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Nombre completo',
                prefixIcon: Icon(Icons.person_outline),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: const Text('Cancelar'),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () => Navigator.of(ctx).pop(true),
                  child: const Text('Guardar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    final nuevoNombre = controller.text.trim();
    controller.dispose();

    if (confirmado == true) {
      await _guardarNombre(messenger, ref, nuevoNombre.isEmpty ? null : nuevoNombre);
    }
  }

  Future<void> _guardarNombre(ScaffoldMessengerState messenger, WidgetRef ref, String? nombre) async {
    try {
      final updated = await ref.read(authServiceProvider).updateProfile(fullName: nombre);
      ref.read(authNotifierProvider.notifier).updateUser(updated);
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text('No se pudo actualizar el nombre: $e')),
      );
    }
  }

  Future<void> _guardarAvatar(ScaffoldMessengerState messenger, WidgetRef ref, String avatarId) async {
    try {
      final updated = await ref.read(authServiceProvider).updateProfile(avatarId: avatarId);
      ref.read(authNotifierProvider.notifier).updateUser(updated);
      ref.invalidate(profileStatsProvider);
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text('No se pudo actualizar el avatar: $e')),
      );
    }
  }

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cerrar sesión'),
        content: const Text('¿Querés abandonar el laboratorio?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(authNotifierProvider.notifier).logout();
    }
  }
}

// ============================================================================
// Widgets internos
// ============================================================================

class _AvatarHeader extends StatelessWidget {
  final UserResponse? user;
  final AlchemicalTitle titulo;
  final VoidCallback onEditAvatar;

  const _AvatarHeader({
    required this.user,
    required this.titulo,
    required this.onEditAvatar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            AlchemicalAvatar(
              avatarId: user?.avatarId ?? 'mercury',
              radius: 52,
            ),
            GestureDetector(
              onTap: onEditAvatar,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.edit, size: 14, color: Colors.white),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          titulo.titulo,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          user?.email ?? '',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _TituloCard extends StatelessWidget {
  final AlchemicalTitle titulo;
  final int totalItems;
  final int totalCards;
  final double progreso;
  final int? minSiguiente;

  const _TituloCard({
    required this.titulo,
    required this.totalItems,
    required this.totalCards,
    required this.progreso,
    required this.minSiguiente,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_awesome, size: 16, color: colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  'Rango alquímico',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        letterSpacing: 1,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              titulo.descripcion,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(
                  label: 'Cartas únicas',
                  value: totalItems.toString(),
                ),
                _StatItem(
                  label: 'Total ejemplares',
                  value: totalCards.toString(),
                ),
              ],
            ),
            if (minSiguiente != null) ...[
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progreso,
                  minHeight: 6,
                  backgroundColor: colorScheme.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '$totalItems / $minSiguiente cartas para el siguiente título',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
            ] else ...[
              const SizedBox(height: 8),
              Text(
                '¡Has alcanzado el título máximo!',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final UserResponse? user;
  final VoidCallback onEditName;

  const _InfoCard({required this.user, required this.onEditName});

  @override
  Widget build(BuildContext context) {
    final nombreMostrado = (user?.fullName != null && user!.fullName!.isNotEmpty)
        ? user!.fullName!
        : 'Sin nombre';

    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.mail_outline),
            title: const Text('Correo'),
            subtitle: Text(user?.email ?? ''),
          ),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('Nombre'),
            subtitle: Text(nombreMostrado),
            trailing: IconButton(
              icon: const Icon(Icons.edit_outlined, size: 18),
              tooltip: 'Editar nombre',
              onPressed: onEditName,
            ),
          ),
          ListTile(
            leading: const Icon(Icons.shield_outlined),
            title: const Text('Rol'),
            subtitle: Text(user?.role ?? 'user'),
          ),
        ],
      ),
    );
  }
}
