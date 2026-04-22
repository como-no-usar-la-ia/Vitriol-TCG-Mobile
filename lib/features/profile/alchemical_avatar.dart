import 'package:flutter/material.dart';

import '../../core/extensions/context_extensions.dart';

/// Define los avatares alquímicos disponibles en el perfil.
enum AlchemicalAvatarId {
  mercury,
  sulfur,
  fire,
  night,
  alembic,
  air;

  static AlchemicalAvatarId fromString(String id) {
    return AlchemicalAvatarId.values.firstWhere(
      (e) => e.name == id,
      orElse: () => AlchemicalAvatarId.mercury,
    );
  }

  /// Nombre localizado del avatar.
  String label(BuildContext context) => switch (this) {
    mercury => context.l10n.profileAvatarMercury,
    sulfur => context.l10n.profileAvatarSulfur,
    fire => context.l10n.profileAvatarFire,
    night => context.l10n.profileAvatarNight,
    alembic => context.l10n.profileAvatarAlembic,
    air => context.l10n.profileAvatarAir,
  };
}

/// Datos de cada avatar: símbolo Unicode y colores.
class _AvatarData {
  final String symbol;
  final Color backgroundColor;
  final Color symbolColor;

  const _AvatarData({
    required this.symbol,
    required this.backgroundColor,
    required this.symbolColor,
  });
}

const _avatarData = {
  AlchemicalAvatarId.mercury: _AvatarData(
    symbol: '☿',
    backgroundColor: Color(0xFF2D1B4E),
    symbolColor: Color(0xFFD4A8FF),
  ),
  AlchemicalAvatarId.sulfur: _AvatarData(
    symbol: '🜔',
    backgroundColor: Color(0xFF3D2000),
    symbolColor: Color(0xFFFFB830),
  ),
  AlchemicalAvatarId.fire: _AvatarData(
    symbol: '🜂',
    backgroundColor: Color(0xFF3D0A00),
    symbolColor: Color(0xFFFF6B35),
  ),
  AlchemicalAvatarId.night: _AvatarData(
    symbol: '🝎',
    backgroundColor: Color(0xFF0A0A0A),
    symbolColor: Color(0xFFB0B0C8),
  ),
  AlchemicalAvatarId.alembic: _AvatarData(
    symbol: '⚗',
    backgroundColor: Color(0xFF003D3D),
    symbolColor: Color(0xFF4ECDC4),
  ),
  AlchemicalAvatarId.air: _AvatarData(
    symbol: '🜁',
    backgroundColor: Color(0xFF001A3D),
    symbolColor: Color(0xFF6BAED6),
  ),
};

/// Widget circular que muestra el avatar alquímico del usuario.
class AlchemicalAvatar extends StatelessWidget {
  final String avatarId;
  final double radius;

  const AlchemicalAvatar({
    super.key,
    required this.avatarId,
    this.radius = 32,
  });

  @override
  Widget build(BuildContext context) {
    final id = AlchemicalAvatarId.fromString(avatarId);
    final data = _avatarData[id]!;

    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: data.backgroundColor,
        border: Border.all(
          color: data.symbolColor.withAlpha(100),
          width: 1.5,
        ),
      ),
      child: Center(
        child: Text(
          data.symbol,
          style: TextStyle(
            fontSize: radius * 0.9,
            color: data.symbolColor,
            height: 1.0,
          ),
        ),
      ),
    );
  }
}

/// Grid de selección de avatares para el bottom sheet del perfil.
class AlchemicalAvatarPicker extends StatelessWidget {
  final String selectedAvatarId;
  final ValueChanged<String> onSelected;

  const AlchemicalAvatarPicker({
    super.key,
    required this.selectedAvatarId,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      children: AlchemicalAvatarId.values.map((id) {
        final isSelected = id.name == selectedAvatarId;

        return GestureDetector(
          onTap: () => onSelected(id.name),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? Theme.of(context).colorScheme.primary
                        : Colors.transparent,
                    width: 3,
                  ),
                ),
                child: AlchemicalAvatar(avatarId: id.name, radius: 30),
              ),
              const SizedBox(height: 6),
              Text(
                id.label(context),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

/// Devuelve el nombre visible del avatar dado su id.
String alchemicalAvatarNombre(BuildContext context, String avatarId) {
  final id = AlchemicalAvatarId.fromString(avatarId);
  return id.label(context);
}
