import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class RatingStar extends StatefulWidget {
  const RatingStar({super.key});

  @override
  State<RatingStar> createState() => _RatingStarState();
}

class _RatingStarState extends State<RatingStar> {
  @override
  Widget build(BuildContext context) {
    return RatingBar.builder(
      initialRating: 4.5,
      minRating: 1,
      direction: Axis.horizontal,
      itemCount: 5,
      itemSize: 14,
      itemBuilder: (context, _) => Image.asset('assets/star.png'),
      onRatingUpdate: (rating) {
        // print(rating);
      },
    );
  }
}
