import 'package:flutter/material.dart';

/// Logo FaunaNusa (jejak kaki) dari aset lokal.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo.png',
      width: size,
      height: size,
      semanticLabel: 'Logo FaunaNusa',
    );
  }
}
