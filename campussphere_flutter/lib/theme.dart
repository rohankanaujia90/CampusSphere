import 'package:campussphere_client/campussphere_client.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const brandSeed = Color(0xFF5B4BDB);

ThemeData buildTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: brandSeed,
    brightness: brightness,
  );
  final base = ThemeData(colorScheme: scheme, useMaterial3: true);
  return base.copyWith(
    textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme),
    scaffoldBackgroundColor: brightness == Brightness.light
        ? const Color(0xFFF6F5FB)
        : const Color(0xFF111018),
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: scheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.5)),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      side: BorderSide(color: scheme.outlineVariant),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surfaceContainerLowest,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: GoogleFonts.plusJakartaSans(
        fontSize: 22,
        fontWeight: FontWeight.w800,
        color: scheme.onSurface,
      ),
    ),
  );
}

/// Gradients for project covers, indexed by [Project.coverStyle].
const coverGradients = <List<Color>>[
  [Color(0xFF5B4BDB), Color(0xFF9D4EDD)],
  [Color(0xFF0F766E), Color(0xFF22C55E)],
  [Color(0xFF166534), Color(0xFF84CC16)],
  [Color(0xFF1E3A8A), Color(0xFF0EA5E9)],
  [Color(0xFF7F1D1D), Color(0xFFF97316)],
  [Color(0xFFB45309), Color(0xFFFACC15)],
  [Color(0xFF831843), Color(0xFFEC4899)],
  [Color(0xFF334155), Color(0xFF64748B)],
];

List<Color> coverFor(int style) =>
    coverGradients[style.abs() % coverGradients.length];

const projectCategories = [
  'AI/ML',
  'Web',
  'App',
  'Cybersecurity',
  'CP',
  'Other',
];

IconData categoryIcon(String category) => switch (category) {
  'AI/ML' => Icons.psychology_alt_rounded,
  'Web' => Icons.language_rounded,
  'App' => Icons.phone_iphone_rounded,
  'Cybersecurity' => Icons.shield_rounded,
  'CP' => Icons.emoji_events_rounded,
  _ => Icons.rocket_launch_rounded,
};

String stageLabel(ProjectStage s) => switch (s) {
  ProjectStage.idea => 'Idea',
  ProjectStage.prototype => 'Prototype',
  ProjectStage.mvp => 'MVP',
  ProjectStage.launched => 'Launched',
};

String opportunityTypeLabel(OpportunityType t) => switch (t) {
  OpportunityType.hackathon => 'Hackathon',
  OpportunityType.competition => 'Competition',
  OpportunityType.internship => 'Internship',
  OpportunityType.workshop => 'Workshop',
};

IconData opportunityIcon(OpportunityType t) => switch (t) {
  OpportunityType.hackathon => Icons.bolt_rounded,
  OpportunityType.competition => Icons.emoji_events_rounded,
  OpportunityType.internship => Icons.work_rounded,
  OpportunityType.workshop => Icons.school_rounded,
};

String yearLabel(int year) => switch (year) {
  1 => '1st year',
  2 => '2nd year',
  3 => '3rd year',
  _ => '${year}th year',
};
