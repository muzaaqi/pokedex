import 'package:flutter/material.dart';

class PokeColors {
  // PokeAPI color names mapped to Flutter Color objects.
  // Tones are adjusted to be slightly muted so white foreground text stays legible.
  static const _colors = <String, Color>{
    'black': Color(0xFF424242),
    'blue': Color(0xFF5B8DEF),
    'brown': Color(0xFF8D6E63),
    'gray': Color(0xFF78909C),
    'green': Color(0xFF4CAF50),
    'pink': Color(0xFFEC6FA0),
    'purple': Color(0xFF8E5BC8),
    'red': Color(0xFFE5533D),
    'white': Color(0xFFA0AEC0),
    'yellow': Color(0xFFE0A81E),
  };

  static Color of(String name) => _colors[name] ?? Colors.blueGrey;
}
