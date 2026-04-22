import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/vitriol_theme.dart';
import '../../providers/onboarding_provider.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Datos de cada slide
// ─────────────────────────────────────────────────────────────────────────────

class _SlideData {
  final String romanNumeral;
  final String alchemicalLabel;
  final String Function(BuildContext) titleBuilder;
  final String Function(BuildContext) descriptionBuilder;
  final Color accentColor;
  final Widget painter;

  const _SlideData({
    required this.romanNumeral,
    required this.alchemicalLabel,
    required this.titleBuilder,
    required this.descriptionBuilder,
    required this.accentColor,
    required this.painter,
  });
}

const _slides = <_SlideData>[
  _SlideData(
    romanNumeral: 'I',
    alchemicalLabel: 'VISITA',
    titleBuilder: _slide1Title,
    descriptionBuilder: _slide1Description,
    accentColor: VitrioleColors.vitriolPrimary,
    painter: _ScannerPainter(),
  ),
  _SlideData(
    romanNumeral: 'II',
    alchemicalLabel: 'RECTIFICA',
    titleBuilder: _slide2Title,
    descriptionBuilder: _slide2Description,
    accentColor: VitrioleColors.brass,
    painter: _GrimoirePainter(),
  ),
  _SlideData(
    romanNumeral: 'III',
    alchemicalLabel: 'INVENIES',
    titleBuilder: _slide3Title,
    descriptionBuilder: _slide3Description,
    accentColor: VitrioleColors.rustSoft,
    painter: _CruciblePainter(),
  ),
];

String _slide1Title(BuildContext context) => context.l10n.onboardingSlide1Title;
String _slide1Description(BuildContext context) => context.l10n.onboardingSlide1Description;
String _slide2Title(BuildContext context) => context.l10n.onboardingSlide2Title;
String _slide2Description(BuildContext context) => context.l10n.onboardingSlide2Description;
String _slide3Title(BuildContext context) => context.l10n.onboardingSlide3Title;
String _slide3Description(BuildContext context) => context.l10n.onboardingSlide3Description;

// ─────────────────────────────────────────────────────────────────────────────
// Pantalla principal
// ─────────────────────────────────────────────────────────────────────────────

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();
  int _currentPage = 0;
  bool _isCompleting = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) => setState(() => _currentPage = page);

  bool get _isLastSlide => _currentPage == _slides.length - 1;

  Future<void> _complete() async {
    if (_isCompleting) return;
    setState(() => _isCompleting = true);

    await ref.read(appPrefsProvider).setOnboardingDone();
    ref.read(onboardingDoneProvider.notifier).state = true;

    if (mounted) context.go('/');
  }

  void _next() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_currentPage];

    return Scaffold(
      backgroundColor: VitrioleColors.surfaceDeepest,
      body: SafeArea(
        child: Column(
          children: [
            // ── Barra superior con "Saltar" ───────────────────────────────
            _TopBar(
              onSkip: _isLastSlide ? null : _complete,
            ),

            // ── PageView ─────────────────────────────────────────────────
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                itemCount: _slides.length,
                itemBuilder: (context, index) =>
                    _SlidePage(data: _slides[index]),
              ),
            ),

            // ── Dots + botón ─────────────────────────────────────────────
            _BottomControls(
              total: _slides.length,
              current: _currentPage,
              accentColor: slide.accentColor,
              isLast: _isLastSlide,
              isLoading: _isCompleting,
              onNext: _isLastSlide ? _complete : _next,
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Página individual de slide
// ─────────────────────────────────────────────────────────────────────────────

class _SlidePage extends StatelessWidget {
  final _SlideData data;

  const _SlidePage({required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: VitrioleSpacing.xl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Etiqueta romana alquímica
          Text(
            '${data.romanNumeral}. ${data.alchemicalLabel}',
            style: TextStyle(
              fontFamily: VitrioleFont.display,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: data.accentColor.withOpacity(0.7),
              letterSpacing: 3.5,
            ),
          ),
          const SizedBox(height: VitrioleSpacing.xl),

          // Ilustración central
          SizedBox(width: 140, height: 140, child: data.painter),
          const SizedBox(height: VitrioleSpacing.xl),

          // Título
          Text(
            data.titleBuilder(context),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: VitrioleFont.display,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: VitrioleColors.textPrimary,
              letterSpacing: 0.5,
              height: 1.2,
            ),
          ),
          const SizedBox(height: VitrioleSpacing.md),

          // Descripción
          Text(
            data.descriptionBuilder(context),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              color: VitrioleColors.ash,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Barra superior
// ─────────────────────────────────────────────────────────────────────────────

class _TopBar extends StatelessWidget {
  final VoidCallback? onSkip;

  const _TopBar({this.onSkip});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: VitrioleSpacing.md,
        vertical: VitrioleSpacing.sm,
      ),
      child: Row(
        children: [
          // Nombre de la app
          Text(
            context.l10n.homeAppTitle,
            style: TextStyle(
              fontFamily: VitrioleFont.display,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              letterSpacing: 4,
              color: VitrioleColors.vitriolDim,
            ),
          ),
          const Spacer(),
          if (onSkip != null)
            TextButton(
              onPressed: onSkip,
              style: TextButton.styleFrom(
                foregroundColor: VitrioleColors.ash,
                padding: const EdgeInsets.symmetric(
                  horizontal: VitrioleSpacing.sm,
                ),
              ),
              child: Text(context.l10n.onboardingSkip),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Controles inferiores: dots + botón
// ─────────────────────────────────────────────────────────────────────────────

class _BottomControls extends StatelessWidget {
  final int total;
  final int current;
  final Color accentColor;
  final bool isLast;
  final bool isLoading;
  final VoidCallback onNext;

  const _BottomControls({
    required this.total,
    required this.current,
    required this.accentColor,
    required this.isLast,
    required this.isLoading,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        VitrioleSpacing.xl,
        VitrioleSpacing.md,
        VitrioleSpacing.xl,
        VitrioleSpacing.xl,
      ),
      child: Row(
        children: [
          // Dots
          Row(
            children: List.generate(total, (i) {
              final active = i == current;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeInOut,
                margin: const EdgeInsets.only(right: 6),
                width: active ? 20 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: active ? accentColor : VitrioleColors.borderBright,
                  borderRadius: BorderRadius.circular(VitrioleRadius.sharp),
                ),
              );
            }),
          ),
          const Spacer(),

          // Botón siguiente / comenzar
          FilledButton(
            onPressed: isLoading ? null : onNext,
            style: FilledButton.styleFrom(
              backgroundColor: accentColor,
              foregroundColor: VitrioleColors.surfaceDeepest,
              padding: const EdgeInsets.symmetric(
                horizontal: VitrioleSpacing.lg,
                vertical: VitrioleSpacing.sm + 4,
              ),
              shape: const RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.all(Radius.circular(VitrioleRadius.button)),
              ),
            ),
            child: isLoading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: VitrioleColors.surfaceDeepest,
                    ),
                  )
                : Text(
                    isLast ? context.l10n.onboardingStart : context.l10n.onboardingNext,
                    style: TextStyle(
                      fontFamily: VitrioleFont.body,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      letterSpacing: 0.4,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Painters — ilustraciones alquímicas por slide
// ─────────────────────────────────────────────────────────────────────────────

// Slide 1: Escáner / La Lupa
class _ScannerPainter extends StatelessWidget {
  const _ScannerPainter();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _ScannerCustomPainter());
  }
}

class _ScannerCustomPainter extends CustomPainter {
  static final _primary = Paint()
    ..color = VitrioleColors.vitriolPrimary
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.5
    ..strokeCap = StrokeCap.square;

  static final _dim = Paint()
    ..color = VitrioleColors.vitriolDim
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.0
    ..strokeCap = StrokeCap.square;

  @override
  void paint(Canvas canvas, Size s) {
    final cx = s.width / 2;
    final cy = s.height / 2;
    const corner = 22.0;
    const arm = 16.0;

    // Esquinas angulares del marco de escaneo
    _drawCorner(canvas, const Offset(corner, corner), 1, 1);
    _drawCorner(canvas, Offset(s.width - corner, corner), -1, 1);
    _drawCorner(canvas, Offset(corner, s.height - corner), 1, -1);
    _drawCorner(canvas, Offset(s.width - corner, s.height - corner), -1, -1);

    // Ojo en el centro
    final topLid = Path()
      ..moveTo(cx - 26, cy)
      ..quadraticBezierTo(cx, cy - 22, cx + 26, cy);
    final botLid = Path()
      ..moveTo(cx - 26, cy)
      ..quadraticBezierTo(cx, cy + 22, cx + 26, cy);
    canvas.drawPath(topLid, _primary);
    canvas.drawPath(botLid, _primary);

    // Iris
    canvas.drawCircle(Offset(cx, cy), 9, _primary);

    // Pupila
    final pupilPaint = Paint()
      ..color = VitrioleColors.vitriolPrimary
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy), 3.5, pupilPaint);

    // Crosshair exterior (apagado)
    canvas.drawLine(Offset(cx - arm - 10, cy), Offset(cx - arm, cy), _dim);
    canvas.drawLine(Offset(cx + arm, cy), Offset(cx + arm + 10, cy), _dim);
    canvas.drawLine(Offset(cx, cy - arm - 10), Offset(cx, cy - arm), _dim);
    canvas.drawLine(Offset(cx, cy + arm), Offset(cx, cy + arm + 10), _dim);
  }

  void _drawCorner(Canvas canvas, Offset origin, double dx, double dy) {
    const len = 14.0;
    canvas.drawLine(origin, origin + Offset(len * dx, 0), _primary);
    canvas.drawLine(origin, origin + Offset(0, len * dy), _primary);
  }

  @override
  bool shouldRepaint(_ScannerCustomPainter old) => false;
}

// ─────────────────────────────────────────────────────────────────────────────

// Slide 2: Grimorio / Colección
class _GrimoirePainter extends StatelessWidget {
  const _GrimoirePainter();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _GrimoireCustomPainter());
  }
}

class _GrimoireCustomPainter extends CustomPainter {
  static final _primary = Paint()
    ..color = VitrioleColors.brass
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.5
    ..strokeCap = StrokeCap.square;

  static final _dim = Paint()
    ..color = VitrioleColors.brass.withOpacity(0.45)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.0
    ..strokeCap = StrokeCap.square;

  @override
  void paint(Canvas canvas, Size s) {
    final cx = s.width / 2;
    const top = 18.0;
    final bottom = s.height - 18;
    const spread = 46.0;

    // Página izquierda (ligeramente perspectivada)
    final leftPage = Path()
      ..moveTo(cx - 4, top)
      ..lineTo(cx - spread, top + 6)
      ..lineTo(cx - spread, bottom - 6)
      ..lineTo(cx - 4, bottom)
      ..close();
    canvas.drawPath(leftPage, _primary);

    // Página derecha
    final rightPage = Path()
      ..moveTo(cx + 4, top)
      ..lineTo(cx + spread, top + 6)
      ..lineTo(cx + spread, bottom - 6)
      ..lineTo(cx + 4, bottom)
      ..close();
    canvas.drawPath(rightPage, _primary);

    // Lomo central
    canvas.drawLine(Offset(cx, top - 2), Offset(cx, bottom + 2), _primary);

    // Símbolo Vitriol en página derecha (diamante pequeño)
    final symCx = cx + spread * 0.52;
    final symCy = (top + bottom) / 2;
    const symR = 12.0;
    final diamond = Path()
      ..moveTo(symCx, symCy - symR)
      ..lineTo(symCx + symR, symCy)
      ..lineTo(symCx, symCy + symR)
      ..lineTo(symCx - symR, symCy)
      ..close();
    canvas.drawPath(diamond, _dim);
    canvas.drawCircle(Offset(symCx, symCy), symR * 0.25, _dim);

    // Líneas de texto en página izquierda
    final lineLeft = cx - spread + 8;
    final lineRight = cx - 8;
    for (int i = 0; i < 4; i++) {
      final y = top + 20 + i * 14.0;
      canvas.drawLine(Offset(lineLeft, y), Offset(lineRight, y), _dim);
    }
  }

  @override
  bool shouldRepaint(_GrimoireCustomPainter old) => false;
}

// ─────────────────────────────────────────────────────────────────────────────

// Slide 3: Crisol / Deckbuilder
class _CruciblePainter extends StatelessWidget {
  const _CruciblePainter();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _CrucibleCustomPainter());
  }
}

class _CrucibleCustomPainter extends CustomPainter {
  static final _primary = Paint()
    ..color = VitrioleColors.rustSoft
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.5
    ..strokeCap = StrokeCap.square;

  static final _dim = Paint()
    ..color = VitrioleColors.rustSoft.withOpacity(0.45)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.0
    ..strokeCap = StrokeCap.square;

  @override
  void paint(Canvas canvas, Size s) {
    final cx = s.width / 2;
    final bottom = s.height - 14;

    // Triángulo alquímico (fuego) — base del crisol
    final triangle = Path()
      ..moveTo(cx, bottom - 52)
      ..lineTo(cx + 38, bottom)
      ..lineTo(cx - 38, bottom)
      ..close();
    canvas.drawPath(triangle, _primary);

    // Barra horizontal en el triángulo (símbolo fuego con línea)
    canvas.drawLine(
      Offset(cx - 20, bottom - 18),
      Offset(cx + 20, bottom - 18),
      _primary,
    );

    // Cuello del alambique (líneas verticales)
    canvas.drawLine(Offset(cx - 8, bottom - 52), Offset(cx - 8, bottom - 70),
        _primary);
    canvas.drawLine(Offset(cx + 8, bottom - 52), Offset(cx + 8, bottom - 70),
        _primary);

    // Tapa del cuello
    canvas.drawLine(
        Offset(cx - 8, bottom - 70), Offset(cx + 8, bottom - 70), _primary);

    // Vaso / bulbo superior
    canvas.drawCircle(Offset(cx, bottom - 88), 18, _primary);

    // Línea divisoria interior del vaso (horizontal)
    canvas.drawLine(
      Offset(cx - 12, bottom - 88),
      Offset(cx + 12, bottom - 88),
      _dim,
    );

    // Vapores / wisps (líneas diagonales ascendentes)
    canvas.drawLine(Offset(cx - 6, bottom - 106), Offset(cx - 14, bottom - 116),
        _dim);
    canvas.drawLine(
        Offset(cx, bottom - 108), Offset(cx, bottom - 120), _dim);
    canvas.drawLine(Offset(cx + 6, bottom - 106), Offset(cx + 14, bottom - 116),
        _dim);
  }

  @override
  bool shouldRepaint(_CrucibleCustomPainter old) => false;
}
