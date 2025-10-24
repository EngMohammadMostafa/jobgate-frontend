import 'dart:math';
import 'package:flutter/material.dart';

class AnimatedBackground extends StatefulWidget {
  final Widget child;

  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();
  late List<Circle> _circles;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 200),
    )..repeat();
    _circles = List.generate(15, (index) => _createCircle());
  }

  Circle _createCircle() {
    return Circle(
      position: Offset(_random.nextDouble(), _random.nextDouble()),
      radius: _random.nextDouble() * 30 + 10,
      color: Colors.blue.withOpacity(_random.nextDouble() * 0.1 + 0.05),
      speed: _random.nextDouble() * 7.002 + 5.01,
      angle: _random.nextDouble() * 2 * pi,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              painter: _BackgroundPainter(
                circles: _circles,
                animationValue: _controller.value,
              ),
              child: Container(),
            );
          },
        ),
        widget.child,
      ],
    );
  }
}

class _BackgroundPainter extends CustomPainter {
  final List<Circle> circles;
  final double animationValue;

  _BackgroundPainter({required this.circles, required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    for (var circle in circles) {
      final position = Offset(
        (circle.position.dx * size.width +
                cos(circle.angle) *
                    circle.speed *
                    animationValue *
                    size.width) %
            size.width,
        (circle.position.dy * size.height +
                sin(circle.angle) *
                    circle.speed *
                    animationValue *
                    size.height) %
            size.height,
      );
      canvas.drawCircle(position, circle.radius, Paint()..color = circle.color);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class Circle {
  Offset position;
  double radius;
  Color color;
  double speed;
  double angle;

  Circle({
    required this.position,
    required this.radius,
    required this.color,
    required this.speed,
    required this.angle,
  });
}
