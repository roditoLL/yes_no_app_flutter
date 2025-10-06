import 'package:flutter/material.dart';

/// estas variables se pueden declarar fuera de la clase AppTheme
const Color _customColor = Color(0xFF49149F);
const List<Color> _colors = [
  _customColor,
  Colors.blue,
  Colors.green,
  Colors.pink,
  Colors.orange,
  Colors.purple,
];

class AppTheme {
  final int selectedColor;
  AppTheme({required this.selectedColor})
    : assert(
        selectedColor >= 0 && selectedColor <= _colors.length - 1,
        "El selected color debe ser mayor a 0 y  menor ${_colors.length}",
      );
  ThemeData theme() {
    return ThemeData(
      colorSchemeSeed: _colors[selectedColor],
      //brightness: Brightness.dark,
    );
  }
}
