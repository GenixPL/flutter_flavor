import 'package:flutter/material.dart';

import 'flavor.dart';

class FlavorProvider extends InheritedWidget {
  const FlavorProvider({
    super.key,
    required this.flavor,
    required super.child,
  });

  final Flavor flavor;

  static Flavor of(BuildContext context) {
    final FlavorProvider? result = context.dependOnInheritedWidgetOfExactType<FlavorProvider>();
    assert(result != null, 'No FlavorProvider found in context');
    return result!.flavor;
  }

  @override
  bool updateShouldNotify(FlavorProvider oldWidget) => false;
}
