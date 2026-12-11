import 'package:flutter/material.dart';

import 'screens/lista_screen.dart';

void main() => runApp(const ControleUpsApp());

class ControleUpsApp extends StatelessWidget {
  const ControleUpsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Controle de UPS',
      debugShowCheckedModeBanner: false,
      theme: _tema(Brightness.light),
      darkTheme: _tema(Brightness.dark), // segue o tema do sistema
      home: const ListaScreen(),
    );
  }
}

/// Tema único do app: cores, cartões e campos de formulário arredondados.
ThemeData _tema(Brightness brilho) {
  final cores = ColorScheme.fromSeed(
    seedColor: const Color(0xFF0F766E),
    brightness: brilho,
  );
  final arredondado = BorderRadius.circular(14);

  return ThemeData(
    colorScheme: cores,
    scaffoldBackgroundColor: cores.surface,
    appBarTheme: AppBarTheme(
      backgroundColor: cores.surface,
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: cores.onSurface,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      color: cores.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: cores.outlineVariant),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: cores.surfaceContainerHigh,
      border: OutlineInputBorder(borderRadius: arredondado, borderSide: BorderSide.none),
    ),
    chipTheme: const ChipThemeData(shape: StadiumBorder()),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: arredondado),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: arredondado),
      ),
    ),
  );
}
