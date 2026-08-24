import 'package:flutter/material.dart';

import 'flavor.dart';
import 'flavor_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final Flavor flavor = FlavorProvider.of(context);

    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Flavor:\n'
              '${flavor.name}',
            ),
          ],
        ),
      ),
    );
  }
}
