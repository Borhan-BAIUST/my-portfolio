import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Bone paper, forest ink, one persimmon accent.
///
/// Light surfaces use [paper]; the rail, compact header, code block and
/// contact panel sit on [forest]. [signal] is the accent: use it for the
/// "tick" motif, active states and one phrase per block, never for body text.
class Palette {
  Palette._();

  // Light surfaces
  static const paper = Color(0xFFF4F0E8);
  static const paperDeep = Color(0xFFEAE4D6);
  static const paperClear = Color(0x00EAE4D6);
  static const ink = Color(0xFF0E1A16);
  static const inkSoft = Color(0xFF2B3732);
  static const muted = Color(0xFF636A62);
  static const rule = Color(0xFFD8D1C2);

  // Dark surfaces
  static const forest = Color(0xFF12241D);
  static const forestRaised = Color(0xFF193028);
  static const forestRule = Color(0xFF2B443A);
  static const onForest = Color(0xFFEDE7DA);
  static const onForestMuted = Color(0xFF93A399);

  // Accents
  static const signal = Color(0xFFE0552B); // persimmon: large type, marks
  static const signalInk =
      Color(0xFFB9431E); // persimmon for small text on paper
  static const brass =
      Color(0xFFCDAA62); // secondary accent, dark surfaces only
  static const live = Color(0xFF3E9E6E);

  static const selection = Color(0x40E0552B);
}

/// Three voices: a serif for display, a grotesk for reading, a mono for metadata.
class Txt {
  Txt._();

  /// Fraunces. Large sizes drop to a lighter weight, as in print.
  static TextStyle display(
    double size, {
    Color color = Palette.ink,
    bool italic = false,
    FontWeight? weight,
  }) =>
      GoogleFonts.fraunces(
        fontSize: size,
        height: size >= 40 ? 1.04 : 1.12,
        fontWeight: weight ?? (size >= 40 ? FontWeight.w300 : FontWeight.w400),
        fontStyle: italic ? FontStyle.italic : FontStyle.normal,
        letterSpacing: -size * (size >= 40 ? 0.03 : 0.015),
        color: color,
      );

  static TextStyle body({
    double size = 15.5,
    Color color = Palette.ink,
    FontWeight weight = FontWeight.w400,
  }) =>
      GoogleFonts.interTight(
        fontSize: size,
        height: 1.62,
        color: color,
        fontWeight: weight,
      );

  static TextStyle mono({double size = 11.5, Color color = Palette.muted}) =>
      GoogleFonts.jetBrainsMono(
        fontSize: size,
        height: 1.5,
        letterSpacing: 0.6,
        color: color,
      );
}

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: Palette.paper,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Palette.forest,
      surface: Palette.paper,
    ),
    textTheme: GoogleFonts.interTightTextTheme(),
    textSelectionTheme: const TextSelectionThemeData(
      selectionColor: Palette.selection,
      cursorColor: Palette.ink,
    ),
    scrollbarTheme: ScrollbarThemeData(
      thickness: WidgetStateProperty.all(4),
      radius: Radius.zero,
      thumbColor: WidgetStateProperty.all(const Color(0x550E1A16)),
    ),
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
  );
}

/// Layout breakpoints shared by every section.
bool isCompact(BuildContext context) => MediaQuery.sizeOf(context).width < 760;
bool isWide(BuildContext context) => MediaQuery.sizeOf(context).width >= 1000;

/// True when the OS asks for reduced motion; decorative motion is skipped.
bool reduceMotion(BuildContext context) =>
    MediaQuery.maybeDisableAnimationsOf(context) ?? false;
