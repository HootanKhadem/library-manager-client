import 'package:flutter/material.dart';

class LibraryColors {
  static const Color background = Color(0xFF0A191E);
  static const Color sidebarBackground = Color(0xFF14282F);
  static const Color cardBackground = Color(0xFF1D2F36);
  static const Color accent = Color(0xFFF5C754);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFF9BA5A8);
  static const Color searchBarBackground = Color(0xFF1A3038);
}

class LibraryStyles {
  static final TextStyle headline = TextStyle(
    color: LibraryColors.textPrimary,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static final TextStyle subheadline = TextStyle(
    color: LibraryColors.textSecondary,
    fontSize: 16,
  );

  static final TextStyle cardTitle = TextStyle(
    color: LibraryColors.textPrimary,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle cardSubtitle = TextStyle(
    color: LibraryColors.textSecondary,
    fontSize: 12,
  );
}
