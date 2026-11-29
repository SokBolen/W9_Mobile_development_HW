// Problem: child is red. Fix it with a switch this time.
// Fix:
//
// switch (weather) {
//   case Weather.sunny:
//     ...
//   case Weather.cloudy:
//     ...
// }

import 'package:flutter/material.dart';

enum Weather { sunny, cloudy, rainy }

class WeatherIcon extends StatelessWidget {
  const WeatherIcon({super.key, required this.weather});

  final Weather weather;

  @override
  Widget build(BuildContext context) {

    
    return Center(
      // child: if (weather == Weather.sunny)
      //   const Icon(Icons.wb_sunny)
      // else if (weather == Weather.cloudy)
      //   const Icon(Icons.cloud)
      // else
      //   const Icon(Icons.umbrella),

      child: switch(weather) {
        Weather.sunny => Icon(Icons.wb_sunny),
        Weather.cloudy => Icon(Icons.cloud),
        Weather.rainy => Icon(Icons.umbrella)
      },
    );
  }
}
