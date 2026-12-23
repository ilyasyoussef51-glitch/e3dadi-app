import 'package:flutter/material.dart';

IconData getSubjectIcon(String iconName) {
  switch (iconName) {
    case 'menu_book':
      return Icons.menu_book_rounded;
    case 'translate':
      return Icons.translate_rounded;
    case 'language':
      return Icons.language_rounded;
    case 'calculate':
      return Icons.calculate_rounded;
    case 'science':
      return Icons.science_rounded;
    case 'biotech':
      return Icons.biotech_rounded;
    case 'public':
      return Icons.public_rounded;
    case 'mosque':
      return Icons.mosque_rounded;
    case 'sports_soccer':
      return Icons.sports_soccer_rounded;
    case 'computer':
      return Icons.computer_rounded;
    default:
      return Icons.book_rounded;
  }
}
