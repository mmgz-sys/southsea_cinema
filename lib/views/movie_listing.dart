import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/cart_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/cart_repository.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';

class MovieListing extends StatefulWidget {
  final Movie? movie;

  const MovieListing({super.key, this.movie});

  @override
  State<MovieListing> createState() => _MovieListingState();
}

class _MovieListingState extends State<MovieListing> {
  int _quantity = 0;
  String _bookingMessage = '';

  @override
  Widget build(BuildContext context) {
    final Movie? movie = widget.movie;

    return Scaffold(
      appBar: AppBar(
        title: const Text(appTitle),
      ),
      drawer: const NavDrawer(),
      body: Container(
        padding: const EdgeInsets.all(16),
        color: const Color.fromARGB(255, 36, 41, 54),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                movie == null
                    ? 'Ponyo (2008) (U)'
                    : '${movie.title} (${movie.ageRating})',
                style: const TextStyle(fontSize: 40, color: cinemaFontWhite),
              ),
              const SizedBox(height: 20),
              Text(
                movie?.synopsis ??
                    'The film tells the story of a young goldfish named Ponyo who desires to become human after forming a friendship with a five-year-old boy named Sosuke.',
              ),
              const SizedBox(height: 50),
              Row(
                children: [
                  const Text('Screen 5', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 20),
                  const Text('14:30', style: TextStyle(fontSize: 20)),
                ],
              ),
              const SizedBox(height: 80),
              const Text(
                'Select quantites (Only up to 6 total)',
                style: TextStyle(fontSize: 20),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Row(
                  children: [
                    DropdownMenu<int>(
                      initialSelection: _quantity,
                      onSelected: (int? value) {
                        if (value != null) {
                          setState(() {
                            _quantity = value;
                          });
                        }
                      },
                      dropdownMenuEntries: const [
                        DropdownMenuEntry(value: 0, label: '0'),
                        DropdownMenuEntry(value: 1, label: '1'),
                        DropdownMenuEntry(value: 2, label: '2'),
                        DropdownMenuEntry(value: 3, label: '3'),
                        DropdownMenuEntry(value: 4, label: '4'),
                        DropdownMenuEntry(value: 5, label: '5'),
                        DropdownMenuEntry(value: 6, label: '6'),
                      ],
                    ),
                    const SizedBox(width: 50),
                    Text('Adult ${movie?.formattedPrice ?? '£7.50'}'),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              PrimaryButton(
                label: 'Add to Order',
                onPressed: () {
                  if (_quantity == 0) {
                    setState(() {
                      _bookingMessage = 'Select at least one ticket.';
                    });
                    return;
                  }

                  final Movie? selectedMovie = widget.movie;
                  if (selectedMovie == null) {
                    setState(() {
                      _bookingMessage =
                          'Open a movie from the home screen to add it to your basket.';
                    });
                    return;
                  }

                  CartRepository.instance.addItem(
                    CartItem(movie: selectedMovie, quantity: _quantity),
                  );
                  setState(() {
                    _bookingMessage =
                        'Added $_quantity tickets for ${selectedMovie.title} to your basket.';
                  });
                },
              ),
              const SizedBox(height: 30),
              Text(_bookingMessage),
            ],
          ),
        ),
      ),
    );
  }
}
