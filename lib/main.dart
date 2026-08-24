import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_flavor/my_app.dart';

import 'flavor.dart';
import 'flavor_provider.dart';

void main() {
  final Flavor flavor = switch (appFlavor) {
    'staging' => Flavor.staging,
    'production' => Flavor.production,
    _ => throw 'Unrecognised flavor!',
  };

  runApp(
    FlavorProvider(
      flavor: flavor,
      child: const MyApp(),
    ),
  );
}
