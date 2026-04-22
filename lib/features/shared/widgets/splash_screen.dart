import 'package:flutter/material.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';
import 'vitriol_symbol.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VitrioleColors.surfaceDeepest,
      body: Center(
        child: FadeTransition(
          opacity: _fade,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const VitrioleSymbol(size: 80),
              const SizedBox(height: VitrioleSpacing.lg),
              Text(
                context.l10n.splashTitle,
                style: TextStyle(
                  fontFamily: VitrioleFont.display,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 6,
                  color: VitrioleColors.textPrimary,
                ),
              ),
              const SizedBox(height: VitrioleSpacing.sm),
              Text(
                context.l10n.splashSubtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: VitrioleColors.ash,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: VitrioleSpacing.xxl),
              const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
