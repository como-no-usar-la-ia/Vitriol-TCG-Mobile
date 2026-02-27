import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A compact quantity selector with +/- buttons.
/// Used in ItemCard for quick quantity updates.
class QuantitySelector extends StatelessWidget {
  final int quantity;
  final ValueChanged<int> onChanged;
  final int minValue;
  final int maxValue;
  final bool isLoading;
  final bool compact;

  const QuantitySelector({
    super.key,
    required this.quantity,
    required this.onChanged,
    this.minValue = 1,
    this.maxValue = 999,
    this.isLoading = false,
    this.compact = true,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (compact) {
      return _buildCompact(scheme);
    }
    return _buildRegular(scheme);
  }

  Widget _buildCompact(ColorScheme scheme) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildButton(
          icon: Icons.remove,
          onPressed: quantity > minValue && !isLoading
              ? () => _decrement()
              : null,
          size: 24,
        ),
        Container(
          constraints: const BoxConstraints(minWidth: 32),
          alignment: Alignment.center,
          child: isLoading
              ? SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: scheme.primary,
                  ),
                )
              : Text(
                  '$quantity',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: scheme.onSurface,
                  ),
                ),
        ),
        _buildButton(
          icon: Icons.add,
          onPressed: quantity < maxValue && !isLoading
              ? () => _increment()
              : null,
          size: 24,
        ),
      ],
    );
  }

  Widget _buildRegular(ColorScheme scheme) {
    return Container(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildButton(
            icon: Icons.remove,
            onPressed: quantity > minValue && !isLoading
                ? () => _decrement()
                : null,
            size: 32,
          ),
          Container(
            constraints: const BoxConstraints(minWidth: 48),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: Alignment.center,
            child: isLoading
                ? SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: scheme.primary,
                    ),
                  )
                : Text(
                    '$quantity',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurface,
                    ),
                  ),
          ),
          _buildButton(
            icon: Icons.add,
            onPressed: quantity < maxValue && !isLoading
                ? () => _increment()
                : null,
            size: 32,
          ),
        ],
      ),
    );
  }

  Widget _buildButton({
    required IconData icon,
    required VoidCallback? onPressed,
    required double size,
  }) {
    final isEnabled = onPressed != null;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          if (isEnabled) {
            HapticFeedback.selectionClick();
            onPressed();
          }
        },
        borderRadius: BorderRadius.circular(size / 2),
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: size * 0.6,
            color: isEnabled ? null : Colors.grey,
          ),
        ),
      ),
    );
  }

  void _increment() => onChanged(quantity + 1);
  void _decrement() => onChanged(quantity - 1);
}
