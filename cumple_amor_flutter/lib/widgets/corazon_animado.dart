import 'package:flutter/material.dart';
import 'dart:math';
import '../models/corazon_data.dart';

class CorazonAnimado extends StatefulWidget {
  final CorazonData data;

  const CorazonAnimado({
    required Key key,
    required this.data,
  }) : super(key: key);

  @override
  State<CorazonAnimado> createState() => _CorazonAnimadoState();
}

class _CorazonAnimadoState extends State<CorazonAnimado>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 3000 + _random.nextInt(2000)),
      vsync: this,
    )..repeat();
    
    _controller.addListener(() {
      setState(() {
        widget.data.y += widget.data.velocidad;
        if (widget.data.y > 1.1) {
          widget.data.y = -0.1;
          widget.data.x = _random.nextDouble();
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    
    return Positioned(
      left: widget.data.x * size.width,
      top: widget.data.y * size.height,
      child: Image.asset(
        'assets/images/corazon_brillante.png',
        width: 35,
        height: 35,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(
            Icons.favorite,
            size: 35,
            color: Colors.pink,
          );
        },
      ),
    );
  }
}
