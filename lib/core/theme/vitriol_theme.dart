import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ============================================================================
// Tokens de color — Paleta Vitriol TCG
// ============================================================================

abstract final class VitrioleColors {
  // Fondos (de más oscuro a más claro)
  static const Color surfaceDeepest = Color(0xFF0A0A0C);
  static const Color surfaceBase = Color(0xFF111115);
  static const Color surfaceElevated = Color(0xFF1C1C22);
  static const Color surfaceOverlay = Color(0xFF25252D);
  static const Color borderDim = Color(0xFF2E2E38);
  static const Color borderBright = Color(0xFF4A4A5A);

  // Acentos
  static const Color vitriolPrimary = Color(0xFF00C9B0);
  static const Color vitriolGlow = Color(0xFF00FFD9);
  static const Color vitriolDim = Color(0xFF007A6C);
  static const Color rustWarning = Color(0xFFC84B31);
  static const Color rustSoft = Color(0xFFE8836A);
  static const Color brass = Color(0xFFB87333);
  static const Color ash = Color(0xFF8C8C9A);

  // Texto
  static const Color textPrimary = Color(0xFFE8E8EE);
  static const Color textSecondary = Color(0xFF8C8C9A);
  static const Color textDisabled = Color(0xFF4A4A5A);
}

// ============================================================================
// Colores de maná MTG (representación canónica para filtros y badges)
// ============================================================================

abstract final class MtgManaColors {
  static const Color white   = Color(0xFFE8D5A0);
  static const Color blue    = Color(0xFF4A9FE8);
  static const Color black   = Color(0xFFB0A8C8);
  static const Color red     = Color(0xFFE85040);
  static const Color green   = Color(0xFF48C878);
}

// ============================================================================
// Escala de espaciado (base 4px)
// ============================================================================

abstract final class VitrioleSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

// ============================================================================
// Border radius — estética angular
// ============================================================================

abstract final class VitrioleRadius {
  /// Containers principales: cuadrado casi puro
  static const double none = 0.0;
  static const double sharp = 2.0;
  /// Cards de UI: mínimo redondeado
  static const double card = 4.0;
  /// Cartas físicas: imitan el corte real de Magic
  static const double physCard = 8.0;
  static const double chip = 4.0;
  static const double button = 4.0;
  static const double input = 4.0;
}

// ============================================================================
// Familias tipográficas (via google_fonts)
// ============================================================================

abstract final class VitrioleFont {
  /// Display / titulares — Chakra Petch (industrial, técnico)
  static String get display => GoogleFonts.chakraPetch().fontFamily!;

  /// Body / UI — IBM Plex Sans (legible, neutral-técnico)
  static String get body => GoogleFonts.ibmPlexSans().fontFamily!;

  /// Monoespaciado — códigos de carta, números de set
  static String get mono => GoogleFonts.ibmPlexMono().fontFamily!;
}

// ============================================================================
// TextTheme Vitriol
// Base: IBM Plex Sans para toda la jerarquía UI.
// Display + headline overrideados a Chakra Petch.
// ============================================================================

TextTheme _buildTextTheme() {
  final base = GoogleFonts.ibmPlexSansTextTheme(
    const TextTheme(
      displayLarge:  TextStyle(fontSize: 57, fontWeight: FontWeight.w300, letterSpacing: -0.25, color: VitrioleColors.textPrimary),
      displayMedium: TextStyle(fontSize: 45, fontWeight: FontWeight.w300, color: VitrioleColors.textPrimary),
      displaySmall:  TextStyle(fontSize: 36, fontWeight: FontWeight.w400, color: VitrioleColors.textPrimary),
      headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w600, letterSpacing: 0.5, color: VitrioleColors.textPrimary),
      headlineMedium:TextStyle(fontSize: 28, fontWeight: FontWeight.w600, letterSpacing: 0.3, color: VitrioleColors.textPrimary),
      headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: VitrioleColors.textPrimary),
      titleLarge:    TextStyle(fontSize: 22, fontWeight: FontWeight.w600, letterSpacing: 0.15, color: VitrioleColors.textPrimary),
      titleMedium:   TextStyle(fontSize: 16, fontWeight: FontWeight.w500, letterSpacing: 0.15, color: VitrioleColors.textPrimary),
      titleSmall:    TextStyle(fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 0.1, color: VitrioleColors.textPrimary),
      bodyLarge:     TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: VitrioleColors.textPrimary),
      bodyMedium:    TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: VitrioleColors.textPrimary),
      bodySmall:     TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: VitrioleColors.textSecondary),
      labelLarge:    TextStyle(fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.5, color: VitrioleColors.textPrimary),
      labelMedium:   TextStyle(fontSize: 12, fontWeight: FontWeight.w500, letterSpacing: 0.4, color: VitrioleColors.textSecondary),
      labelSmall:    TextStyle(fontSize: 11, fontWeight: FontWeight.w500, letterSpacing: 0.4, color: VitrioleColors.textSecondary),
    ),
  );

  // Los roles de display y headline usan Chakra Petch (tipografía industrial)
  final displayFont = VitrioleFont.display;
  return base.copyWith(
    displayLarge:  base.displayLarge?.copyWith(fontFamily: displayFont),
    displayMedium: base.displayMedium?.copyWith(fontFamily: displayFont),
    displaySmall:  base.displaySmall?.copyWith(fontFamily: displayFont),
    headlineLarge: base.headlineLarge?.copyWith(fontFamily: displayFont),
    headlineMedium:base.headlineMedium?.copyWith(fontFamily: displayFont),
    headlineSmall: base.headlineSmall?.copyWith(fontFamily: displayFont),
    titleLarge:    base.titleLarge?.copyWith(fontFamily: displayFont),
  );
}

// ============================================================================
// Theme principal
// ============================================================================

abstract final class VitrioleTheme {
  static ThemeData get dark {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,

      // Primario: vitriolo azul-verde
      primary: VitrioleColors.vitriolPrimary,
      onPrimary: VitrioleColors.surfaceDeepest,
      primaryContainer: VitrioleColors.vitriolDim,
      onPrimaryContainer: VitrioleColors.vitriolGlow,

      // Secundario: latón oxidado
      secondary: VitrioleColors.brass,
      onSecondary: VitrioleColors.surfaceDeepest,
      secondaryContainer: Color(0xFF3D2A0F),
      onSecondaryContainer: VitrioleColors.brass,

      // Terciario: ceniza
      tertiary: VitrioleColors.ash,
      onTertiary: VitrioleColors.surfaceDeepest,
      tertiaryContainer: VitrioleColors.surfaceOverlay,
      onTertiaryContainer: VitrioleColors.ash,

      // Error: óxido
      error: VitrioleColors.rustWarning,
      onError: VitrioleColors.surfaceDeepest,
      errorContainer: Color(0xFF3D1509),
      onErrorContainer: VitrioleColors.rustSoft,

      // Superficies
      surface: VitrioleColors.surfaceBase,
      onSurface: VitrioleColors.textPrimary,
      surfaceContainerLowest: VitrioleColors.surfaceDeepest,
      surfaceContainerLow: VitrioleColors.surfaceBase,
      surfaceContainer: VitrioleColors.surfaceElevated,
      surfaceContainerHigh: VitrioleColors.surfaceOverlay,
      surfaceContainerHighest: VitrioleColors.borderDim,
      onSurfaceVariant: VitrioleColors.ash,

      // Bordes y sombras
      outline: VitrioleColors.borderDim,
      outlineVariant: VitrioleColors.borderBright,
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: VitrioleColors.textPrimary,
      onInverseSurface: VitrioleColors.surfaceDeepest,
      inversePrimary: VitrioleColors.vitriolDim,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: VitrioleColors.surfaceDeepest,
      fontFamily: VitrioleFont.body,
      textTheme: _buildTextTheme(),

      // ── AppBar ──────────────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor: VitrioleColors.surfaceDeepest,
        foregroundColor: VitrioleColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: VitrioleFont.display,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.9,
          color: VitrioleColors.textPrimary,
        ),
        iconTheme: const IconThemeData(color: VitrioleColors.ash),
        actionsIconTheme: const IconThemeData(color: VitrioleColors.ash),
      ),

      // ── Cards ────────────────────────────────────────────────────────────
      cardTheme: const CardTheme(
        color: VitrioleColors.surfaceBase,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(VitrioleRadius.card)),
          side: BorderSide(color: VitrioleColors.borderDim),
        ),
        surfaceTintColor: Colors.transparent,
      ),

      // ── Inputs ───────────────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: VitrioleColors.surfaceOverlay,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(VitrioleRadius.input),
          borderSide: const BorderSide(color: VitrioleColors.borderDim),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(VitrioleRadius.input),
          borderSide: const BorderSide(color: VitrioleColors.borderDim),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(VitrioleRadius.input),
          borderSide: const BorderSide(
            color: VitrioleColors.vitriolPrimary,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(VitrioleRadius.input),
          borderSide: const BorderSide(color: VitrioleColors.rustWarning),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(VitrioleRadius.input),
          borderSide: const BorderSide(
            color: VitrioleColors.rustWarning,
            width: 1.5,
          ),
        ),
        labelStyle: const TextStyle(color: VitrioleColors.ash),
        hintStyle: const TextStyle(color: VitrioleColors.textDisabled),
        prefixIconColor: VitrioleColors.ash,
        suffixIconColor: VitrioleColors.ash,
        errorStyle: const TextStyle(color: VitrioleColors.rustSoft, fontSize: 12),
      ),

      // ── FilledButton — CTA principal ─────────────────────────────────────
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return VitrioleColors.vitriolDim.withOpacity(0.35);
            }
            if (states.contains(WidgetState.pressed)) {
              return VitrioleColors.vitriolGlow;
            }
            return VitrioleColors.vitriolPrimary;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return VitrioleColors.textDisabled;
            }
            return VitrioleColors.surfaceDeepest;
          }),
          shape: WidgetStateProperty.all(
            const RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.all(Radius.circular(VitrioleRadius.button)),
            ),
          ),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
          textStyle: WidgetStateProperty.all(
            TextStyle(
              fontFamily: VitrioleFont.body,
              fontWeight: FontWeight.w600,
              fontSize: 15,
              letterSpacing: 0.6,
            ),
          ),
          elevation: WidgetStateProperty.all(0),
          overlayColor: WidgetStateProperty.all(Colors.transparent),
        ),
      ),

      // ── OutlinedButton — secundario ──────────────────────────────────────
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return VitrioleColors.textDisabled;
            }
            if (states.contains(WidgetState.pressed) ||
                states.contains(WidgetState.focused)) {
              return VitrioleColors.vitriolPrimary;
            }
            return VitrioleColors.textPrimary;
          }),
          side: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return const BorderSide(color: VitrioleColors.borderDim);
            }
            if (states.contains(WidgetState.focused) ||
                states.contains(WidgetState.pressed)) {
              return const BorderSide(color: VitrioleColors.vitriolPrimary);
            }
            return const BorderSide(color: VitrioleColors.borderBright);
          }),
          shape: WidgetStateProperty.all(
            const RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.all(Radius.circular(VitrioleRadius.button)),
            ),
          ),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
          textStyle: WidgetStateProperty.all(
            TextStyle(
              fontFamily: VitrioleFont.body,
              fontWeight: FontWeight.w500,
              fontSize: 15,
              letterSpacing: 0.4,
            ),
          ),
          elevation: WidgetStateProperty.all(0),
        ),
      ),

      // ── TextButton / links ───────────────────────────────────────────────
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.pressed)) {
              return VitrioleColors.vitriolGlow;
            }
            return VitrioleColors.vitriolPrimary;
          }),
          overlayColor: WidgetStateProperty.all(
            VitrioleColors.vitriolPrimary.withOpacity(0.08),
          ),
        ),
      ),

      // ── NavigationBar ─────────────────────────────────────────────────────
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: VitrioleColors.surfaceDeepest,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        indicatorColor:
            VitrioleColors.vitriolPrimary.withOpacity(0.12),
        indicatorShape: const RoundedRectangleBorder(
          borderRadius:
              BorderRadius.all(Radius.circular(VitrioleRadius.card)),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(
              color: VitrioleColors.vitriolPrimary,
              size: 22,
            );
          }
          return const IconThemeData(color: VitrioleColors.ash, size: 22);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return TextStyle(
              fontFamily: VitrioleFont.body,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: VitrioleColors.vitriolPrimary,
              letterSpacing: 0.5,
            );
          }
          return TextStyle(
            fontFamily: VitrioleFont.body,
            fontSize: 11,
            color: VitrioleColors.ash,
          );
        }),
        height: 64,
        elevation: 0,
      ),

      // ── BottomSheet ──────────────────────────────────────────────────────
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: VitrioleColors.surfaceElevated,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: VitrioleColors.surfaceElevated,
        modalBarrierColor: Color(0xB3000000), // negro 70%
        dragHandleColor: VitrioleColors.borderBright,
        dragHandleSize: Size(40, 3),
        showDragHandle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(VitrioleRadius.physCard),
          ),
        ),
      ),

      // ── Chips ────────────────────────────────────────────────────────────
      chipTheme: ChipThemeData(
        backgroundColor: VitrioleColors.surfaceOverlay,
        selectedColor:
            VitrioleColors.vitriolPrimary.withOpacity(0.18),
        disabledColor: VitrioleColors.surfaceOverlay.withOpacity(0.5),
        labelStyle: TextStyle(
          fontFamily: VitrioleFont.body,
          fontSize: 13,
          color: VitrioleColors.textPrimary,
        ),
        side: const BorderSide(color: VitrioleColors.borderDim),
        shape: const RoundedRectangleBorder(
          borderRadius:
              BorderRadius.all(Radius.circular(VitrioleRadius.chip)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),

      // ── Dialog ───────────────────────────────────────────────────────────
      dialogTheme: DialogTheme(
        backgroundColor: VitrioleColors.surfaceElevated,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius:
              BorderRadius.all(Radius.circular(VitrioleRadius.card)),
          side: BorderSide(color: VitrioleColors.borderDim),
        ),
        titleTextStyle: TextStyle(
          fontFamily: VitrioleFont.display,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
          color: VitrioleColors.textPrimary,
        ),
      ),

      // ── Divider ──────────────────────────────────────────────────────────
      dividerTheme: const DividerThemeData(
        color: VitrioleColors.borderDim,
        thickness: 1,
        space: 1,
      ),

      // ── ListTile ─────────────────────────────────────────────────────────
      listTileTheme: const ListTileThemeData(
        iconColor: VitrioleColors.ash,
        textColor: VitrioleColors.textPrimary,
        subtitleTextStyle: TextStyle(
          color: VitrioleColors.ash,
          fontSize: 13,
        ),
      ),

      // ── ProgressIndicator ────────────────────────────────────────────────
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: VitrioleColors.vitriolPrimary,
        linearTrackColor: VitrioleColors.surfaceOverlay,
        circularTrackColor: VitrioleColors.surfaceOverlay,
      ),

      // ── FloatingActionButton ─────────────────────────────────────────────
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: VitrioleColors.vitriolPrimary,
        foregroundColor: VitrioleColors.surfaceDeepest,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.all(Radius.circular(VitrioleRadius.card)),
        ),
      ),

      // ── Switch ───────────────────────────────────────────────────────────
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return VitrioleColors.vitriolPrimary;
          }
          return VitrioleColors.ash;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return VitrioleColors.vitriolDim;
          }
          return VitrioleColors.surfaceOverlay;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.transparent;
          }
          return VitrioleColors.borderBright;
        }),
      ),

      // ── Drawer ───────────────────────────────────────────────────────────
      drawerTheme: const DrawerThemeData(
        backgroundColor: VitrioleColors.surfaceBase,
        surfaceTintColor: Colors.transparent,
        width: 280,
      ),

      // ── SnackBar ─────────────────────────────────────────────────────────
      snackBarTheme: SnackBarThemeData(
        backgroundColor: VitrioleColors.surfaceOverlay,
        contentTextStyle: const TextStyle(color: VitrioleColors.textPrimary),
        actionTextColor: VitrioleColors.vitriolPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(VitrioleRadius.card),
          side: const BorderSide(color: VitrioleColors.borderDim),
        ),
        behavior: SnackBarBehavior.floating,
        elevation: 0,
      ),

      // ── PopupMenu ────────────────────────────────────────────────────────
      popupMenuTheme: const PopupMenuThemeData(
        color: VitrioleColors.surfaceElevated,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.all(Radius.circular(VitrioleRadius.card)),
          side: BorderSide(color: VitrioleColors.borderDim),
        ),
        textStyle: TextStyle(
          color: VitrioleColors.textPrimary,
          fontSize: 14,
        ),
      ),
    );
  }
}
