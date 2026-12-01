import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/views/home_view.dart';

void main() {
  runApp(const SouthseaCinemaApp());
}

class SouthseaCinemaApp extends StatelessWidget {
  const SouthseaCinemaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Southsea Cinema & Arts Centre',
        home: const HomeView(),
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: cinemaBrand,
            primary: cinemaBrand,
          ),
          scaffoldBackgroundColor: cinemaBackground,
          appBarTheme: const AppBarTheme(
            backgroundColor: cinemaBackground,
            foregroundColor: cinemaFontWhite,
            elevation: 0,
          ),
        ));
  }
}
