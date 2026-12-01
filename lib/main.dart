import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/views/home_view.dart';
import 'package:southsea_cinema/views/movie_listing.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/screens/basket_screen.dart';
import 'package:southsea_cinema/screens/settings_screen.dart';

void main() {
  runApp(const SouthseaCinemaApp());
}

class SouthseaCinemaApp extends StatelessWidget {
  const SouthseaCinemaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Southsea Cinema & Arts Centre',
        initialRoute: '/',
        routes: <String, WidgetBuilder>{
          '/': (BuildContext context) {
            return const HomeView();
          },
          '/basket': (BuildContext context) {
            return const BasketScreen();
          },
          '/listing': (BuildContext context) {
            final Object? arguments =
                ModalRoute.of(context)?.settings.arguments;
            return MovieListing(movie: arguments is Movie ? arguments : null);
          },
          '/settings': (BuildContext context) {
            return const SettingsScreen();
          },
        },
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: cinemaBrand,
            primary: cinemaBrand,
          ),
          scaffoldBackgroundColor: cinemaBackground,
          appBarTheme: const AppBarTheme(
            backgroundColor: cinemaBackground,
            iconTheme: IconThemeData(color: cinemaBrand),
            titleTextStyle: cinemaHeaderStyle,
            elevation: 0,
          ),
        ));
  }
}
