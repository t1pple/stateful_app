import 'dart:math';
import 'package:flutter/material.dart';

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});

  @override
  State<ColorChanger> createState() => _ColorChangerState();
}

class _ColorChangerState extends State<ColorChanger> {
  Color _currentColor = Colors.blue;
  final List<Color> _colors = [
    Colors.red,
    Colors.green,
    Colors.yellow,
    Colors.purple,
  ];

  @override
  void initState() {
    super.initState();
    _currentColor = Colors.blue;
  }

  final Random _random = Random();

  void _changeColor() {
    setState(() {
      _currentColor = _colors[_random.nextInt(_colors.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _changeColor,
      child: Container(
        width: double.infinity, // ให้เต็มหน้าจอแนวนอน
        height: double.infinity, // ให้เต็มหน้าจอแนวตั้ง
        color: _currentColor,
        alignment: Alignment.center, // จัดข้อความกลางจอ
        child: const Text(
          'Tap me',
          style: TextStyle(fontSize: 24, color: Colors.white),
        ),
      ),
    );
  }
}
