import 'dart:io';

import 'package:flutter/material.dart';

/// ANSI color codes for terminal printing
class AnsiColors {
  // Reset
  static const String reset = '\x1B[0m';
  
  // Regular colors
  static const String black = '\x1B[30m';
  static const String red = '\x1B[31m';
  static const String green = '\x1B[32m';
  static const String yellow = '\x1B[33m';
  static const String blue = '\x1B[34m';
  static const String magenta = '\x1B[35m';
  static const String cyan = '\x1B[36m';
  static const String white = '\x1B[37m';
  
  // Bright colors
  static const String brightBlack = '\x1B[90m';
  static const String brightRed = '\x1B[91m';
  static const String brightGreen = '\x1B[92m';
  static const String brightYellow = '\x1B[93m';
  static const String brightBlue = '\x1B[94m';
  static const String brightMagenta = '\x1B[95m';
  static const String brightCyan = '\x1B[96m';
  static const String brightWhite = '\x1B[97m';
  
  // Background colors
  static const String bgBlack = '\x1B[40m';
  static const String bgRed = '\x1B[41m';
  static const String bgGreen = '\x1B[42m';
  static const String bgYellow = '\x1B[43m';
  static const String bgBlue = '\x1B[44m';
  static const String bgMagenta = '\x1B[45m';
  static const String bgCyan = '\x1B[46m';
  static const String bgWhite = '\x1B[47m';
  
  // Styles
  static const String bold = '\x1B[1m';
  static const String dim = '\x1B[2m';
  static const String italic = '\x1B[3m';
  static const String underline = '\x1B[4m';
  static const String blink = '\x1B[5m';
  static const String reverse = '\x1B[7m';
  static const String hidden = '\x1B[8m';
}

/// Color options for printing
enum PrintColor {
  black(AnsiColors.black),
  red(AnsiColors.red),
  green(AnsiColors.green),
  yellow(AnsiColors.yellow),
  blue(AnsiColors.blue),
  magenta(AnsiColors.magenta),
  cyan(AnsiColors.cyan),
  white(AnsiColors.white),
  brightBlack(AnsiColors.brightBlack),
  brightRed(AnsiColors.brightRed),
  brightGreen(AnsiColors.brightGreen),
  brightYellow(AnsiColors.brightYellow),
  brightBlue(AnsiColors.brightBlue),
  brightMagenta(AnsiColors.brightMagenta),
  brightCyan(AnsiColors.brightCyan),
  brightWhite(AnsiColors.brightWhite);

  final String code;
  const PrintColor(this.code);
}

/// Background color options for printing
enum PrintBackgroundColor {
  black(AnsiColors.bgBlack),
  red(AnsiColors.bgRed),
  green(AnsiColors.bgGreen),
  yellow(AnsiColors.bgYellow),
  blue(AnsiColors.bgBlue),
  magenta(AnsiColors.bgMagenta),
  cyan(AnsiColors.bgCyan),
  white(AnsiColors.bgWhite);

  final String code;
  const PrintBackgroundColor(this.code);
}

/// Text style options
enum PrintStyle {
  bold(AnsiColors.bold),
  dim(AnsiColors.dim),
  italic(AnsiColors.italic),
  underline(AnsiColors.underline),
  blink(AnsiColors.blink),
  reverse(AnsiColors.reverse),
  hidden(AnsiColors.hidden);

  final String code;
  const PrintStyle(this.code);
}

/// Extension for printing colored text
extension ColorPrint on String {
  /// Print colored text to console
  void printColored({
    PrintColor? color,
    PrintBackgroundColor? backgroundColor,
    List<PrintStyle>? styles,
    bool addNewLine = true,
  }) {
    final buffer = StringBuffer();
    
    // Add styles
    if (styles != null) {
      for (final style in styles) {
        buffer.write(style.code);
      }
    }
    
    // Add foreground color
    if (color != null) {
      buffer.write(color.code);
    }
    
    // Add background color
    if (backgroundColor != null) {
      buffer.write(backgroundColor.code);
    }
    
    // Add the text
    buffer.write(this);
    
    // Reset all formatting
    buffer.write(AnsiColors.reset);
    
    // Print with or without new line
    if (addNewLine) {
      print(buffer.toString());
    } else {
      stdout.write(buffer.toString());
    }
  }
  
  /// Print as error (red color)
  void printError() {
    this.printColored(color: PrintColor.brightRed, styles: [PrintStyle.bold]);
  }
  
  /// Print as success (green color)
  void printSuccess() {
    this.printColored(color: PrintColor.brightGreen);
  }
  
  /// Print as warning (yellow color)
  void printWarning() {
    this.printColored(color: PrintColor.brightYellow);
  }
  
  /// Print as info (blue color)
  void printInfo() {
    this.printColored(color: PrintColor.brightBlue);
  }
  
  /// Print as debug (cyan color)
  void printDebug() {
    this.printColored(color: PrintColor.brightCyan, styles: [PrintStyle.dim]);
  }
  
  /// Print with rainbow colors (each character different color)
  void printRainbow() {
    final colors = PrintColor.values;
    final buffer = StringBuffer();
    
    for (int i = 0; i < length; i++) {
      final color = colors[i % colors.length];
      buffer.write('${color.code}${this[i]}${AnsiColors.reset}');
    }
    
    print(buffer.toString());
  }
  
  /// Print with gradient effect (simplified version)
  void printGradient(PrintColor startColor, PrintColor endColor) {
    final colors = _getGradientColors(startColor, endColor, length);
    final buffer = StringBuffer();
    
    for (int i = 0; i < length; i++) {
      buffer.write('${colors[i]}${this[i]}${AnsiColors.reset}');
    }
    
    print(buffer.toString());
  }
  
  List<String> _getGradientColors(PrintColor start, PrintColor end, int steps) {
    // Simplified gradient - for production, implement proper RGB interpolation
    final colors = <PrintColor>[];
    final startIndex = PrintColor.values.indexOf(start);
    final endIndex = PrintColor.values.indexOf(end);
    
    for (int i = 0; i < steps; i++) {
      final ratio = i / (steps - 1);
      final colorIndex = startIndex + ((endIndex - startIndex) * ratio).round();
      colors.add(PrintColor.values[colorIndex.clamp(0, PrintColor.values.length - 1)]);
    }
    
    return colors.map((c) => c.code).toList();
  }
}

/// Extension for printing with hex colors (for compatibility)
extension HexColorPrint on String {
  /// Print with hex color (approximates to nearest ANSI color)
  void printHex(String hexColor) {
    final color = _hexToPrintColor(hexColor);
    this.printColored(color: color);
  }
  
  PrintColor? _hexToPrintColor(String hexColor) {
    // Remove # if present
    hexColor = hexColor.replaceAll('#', '');
    if (hexColor.length != 6) return null;
    
    final r = int.parse(hexColor.substring(0, 2), radix: 16);
    final g = int.parse(hexColor.substring(2, 4), radix: 16);
    final b = int.parse(hexColor.substring(4, 6), radix: 16);
    
    // Find closest ANSI color
    if (r > 200 && g < 100 && b < 100) return PrintColor.red;
    if (r < 100 && g > 200 && b < 100) return PrintColor.green;
    if (r > 200 && g > 200 && b < 100) return PrintColor.yellow;
    if (r < 100 && g < 100 && b > 200) return PrintColor.blue;
    if (r > 200 && g < 100 && b > 200) return PrintColor.magenta;
    if (r < 100 && g > 200 && b > 200) return PrintColor.cyan;
    if (r > 200 && g > 200 && b > 200) return PrintColor.white;
    return PrintColor.white;
  }
}

// Helper function for quick colored printing
void cPrint(String text, PrintColor color) {
  text.printColored(color: color);
}

// Example usage and demo
void demoColorPrint() {
  print('\n=== Color Print Extension Demo ===\n');
  
  // Basic colored printing
  'Hello World!'.printColored(color: PrintColor.brightRed);
  'Success message'.printSuccess();
  'Warning message'.printWarning();
  'Info message'.printInfo();
  'Debug message'.printDebug();
  
  print('\n--- Styled Text ---\n');
  
  // Styled text
  'Bold Red Text'.printColored(
    color: PrintColor.red,
    styles: [PrintStyle.bold],
  );
  
  'Underlined Blue Text'.printColored(
    color: PrintColor.blue,
    styles: [PrintStyle.underline],
  );
  
  // Background colors
  'White on Red'.printColored(
    color: PrintColor.white,
    backgroundColor: PrintBackgroundColor.red,
  );
  
  'Bold Yellow on Black'.printColored(
    color: PrintColor.yellow,
    backgroundColor: PrintBackgroundColor.black,
    styles: [PrintStyle.bold],
  );
  
  print('\n--- Rainbow Text ---\n');
  
  // Rainbow effect
  'RAINBOW TEXT!'.printRainbow();
  
  print('\n--- Chained Printing ---\n');
  
  // Chain multiple prints
  'Log: '.printColored(color: PrintColor.cyan, addNewLine: false);
  'Server started'.printSuccess();
  
  // Using helper function
  cPrint('Helper function example', PrintColor.magenta);
}

// For Flutter applications, you can also create a widget to display colored text
class ColoredPrintWidget extends StatelessWidget {
  final String text;
  final PrintColor color;
  final List<PrintStyle>? styles;
  
  const ColoredPrintWidget({
    Key? key,
    required this.text,
    required this.color,
    this.styles,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: _mapPrintColorToFlutterColor(color),
        fontWeight: styles?.contains(PrintStyle.bold) == true 
            ? FontWeight.bold 
            : FontWeight.normal,
        decoration: styles?.contains(PrintStyle.underline) == true
            ? TextDecoration.underline
            : null,
        fontStyle: styles?.contains(PrintStyle.italic) == true
            ? FontStyle.italic
            : FontStyle.normal,
      ),
    );
  }
  
  Color _mapPrintColorToFlutterColor(PrintColor color) {
    switch (color) {
      case PrintColor.black:
        return Colors.black;
      case PrintColor.red:
        return Colors.red;
      case PrintColor.green:
        return Colors.green;
      case PrintColor.yellow:
        return Colors.yellow;
      case PrintColor.blue:
        return Colors.blue;
      case PrintColor.magenta:
        return Colors.purple;
      case PrintColor.cyan:
        return Colors.cyan;
      case PrintColor.white:
        return Colors.white;
      default:
        return Colors.white;
    }
  }
}