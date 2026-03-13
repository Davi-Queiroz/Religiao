import 'package:flutter/material.dart';

class HogwartsLogo extends StatelessWidget {
  const HogwartsLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Pote raro",
      style: TextStyle(
        fontSize: 96,
        fontFamily: "HarryPotter"
      ),
    );
  }
}