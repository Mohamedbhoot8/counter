import 'package:flutter/material.dart';

class ButtonCounter extends StatelessWidget {
  final IconData? icon;
  final void Function()? onPressed;
  const ButtonCounter({super.key, this.onPressed, this.icon});

  @override
  Widget build(BuildContext context) {
    return IconButton(
        onPressed: onPressed,
        icon: Icon(
          icon,
          size: 40,
        ));
  }
}

class Textcounter extends StatelessWidget {
  final Color color;
  final int counter;
  const Textcounter({
    super.key,
    required this.counter,
    this.color = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Text("$counter", style: TextStyle(fontSize: 50, color: color));
  }
}
