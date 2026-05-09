import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/extensions/context_extensions.dart';
import '../../models/auth.dart';
import '../../providers/auth_provider.dart';

// Provider que carga la lista de sesiones
final _devicesProvider = FutureProvider.autoDispose<List<DeviceSession>>((ref) {
  return ref.read(authNotifierProvider.notifier).getDevices();
});

class DevicesScreen extends ConsumerWidget {
  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final devicesAsync = ref.watch(_devicesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.profileActiveSessions),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: context.l10n.actionRefreshStatus,
            onPressed: () => ref.invalidate(_devicesProvider),
          ),
        ],
      ),
      body: devicesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48),
              const SizedBox(height: 12),
              Text(context.l10n.msgCouldNotLoadSessions,
                  style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => ref.invalidate(_devicesProvider),
                child: Text(context.l10n.actionRetry),
              ),
            ],
          ),
        ),
        data: (devices) {
          if (devices.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.devices_outlined,
                    size: 64,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    context.l10n.profileNoActiveSessions,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: devices.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) => _DeviceTile(
              device: devices[index],
              onRevoke: () => _confirmRevoke(context, ref, devices[index]),
            ),
          );
        },
      ),
    );
  }

  Future<void> _confirmRevoke(
    BuildContext context,
    WidgetRef ref,
    DeviceSession device,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.actionLogout),
        content: Text(
          device.deviceInfo != null
              ? context.l10n.msgConfirmRevokeSession(_truncate(device.deviceInfo!, 40))
              : context.l10n.msgConfirmRevokeSessionNoDevice,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(context.l10n.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            child: Text(context.l10n.actionLogout),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await ref.read(authNotifierProvider.notifier).revokeDevice(device.id);
        ref.invalidate(_devicesProvider);
        messenger.showSnackBar(
          SnackBar(
            content: Text(l10n.msgSessionClosed),
            behavior: SnackBarBehavior.floating,
          ),
        );
      } catch (e) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(l10n.msgCouldNotCloseSession('$e')),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  String _truncate(String text, int maxLength) {
    return text.length <= maxLength ? text : '${text.substring(0, maxLength)}…';
  }
}

class _DeviceTile extends StatelessWidget {
  final DeviceSession device;
  final VoidCallback onRevoke;

  const _DeviceTile({required this.device, required this.onRevoke});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // Derivar ícono del device_info (user agent)
    final icon = _iconFromUserAgent(device.deviceInfo);
    final label = _labelFromDeviceInfo(context, device.deviceInfo);
    final lastUsed = _formatDate(device.lastUsedAt ?? device.createdAt);

    return ListTile(
      leading: Icon(icon, color: colorScheme.primary),
      title: Text(label, style: textTheme.bodyMedium),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (device.lastUsedIp != null)
            Text(
              device.lastUsedIp!,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          Text(
            context.l10n.labelLastUsed(lastUsed),
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      trailing: IconButton(
        icon: Icon(Icons.logout, color: colorScheme.error, size: 20),
        tooltip: context.l10n.actionCloseThisSession,
        onPressed: onRevoke,
      ),
      isThreeLine: device.lastUsedIp != null,
    );
  }

  IconData _iconFromUserAgent(String? ua) {
    if (ua == null) return Icons.devices_outlined;
    final lower = ua.toLowerCase();
    if (lower.contains('android') || lower.contains('mobile')) {
      return Icons.smartphone_outlined;
    }
    if (lower.contains('iphone') || lower.contains('ipad')) {
      return Icons.phone_iphone_outlined;
    }
    return Icons.computer_outlined;
  }

  String _labelFromDeviceInfo(BuildContext context, String? info) {
    if (info == null || info.isEmpty) return context.l10n.profileUnknownDevice;
    // Mostrar los primeros 60 chars del user agent
    return info.length > 60 ? '${info.substring(0, 60)}…' : info;
  }

  String _formatDate(String isoDate) {
    try {
      final dt = DateTime.parse(isoDate).toLocal();
      return '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year} '
          '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      debugPrint('[Devices] Error formateando fecha: $e');
      return isoDate;
    }
  }
}
