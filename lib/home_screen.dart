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
            Image.asset(
              switch (flavor) {
                Flavor.staging => 'assets/app_icon/app_icon_staging.png',
                Flavor.production => 'assets/app_icon/app_icon_production.png',
              },
              width: 100,
              height: 100,
            ),
            const Text('wrong img:'),
            Image.asset(
              switch (flavor) {
                Flavor.production => 'assets/app_icon/app_icon_staging.png',
                Flavor.staging => 'assets/app_icon/app_icon_production.png',
              },
              width: 100,
              height: 100,
            ),
          ],
        ),
      ),
    );
  }
}
