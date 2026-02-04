import 'package:flutter/material.dart';

/// Un indicador de carga personalizado con animación
class LoadingSpinner extends StatefulWidget {
  final Color color;
  final double size;
  final Duration duration;

  const LoadingSpinner({
    Key? key,
    this.color = Colors.blue,
    this.size = 50.0,
    this.duration = const Duration(seconds: 2),
  }) : super(key: key);

  @override
  State<LoadingSpinner> createState() => _LoadingSpinnerState();
}

class _LoadingSpinnerState extends State<LoadingSpinner>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.duration,
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _animationController,
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: widget.color.withOpacity(0.3),
            width: 4,
          ),
        ),
        child: CustomPaint(
          painter: _SpinnerPainter(
            color: widget.color,
            progress: _animationController,
          ),
        ),
      ),
    );
  }
}

class _SpinnerPainter extends CustomPainter {
  final Color color;
  final Animation<double> progress;

  _SpinnerPainter({
    required this.color,
    required this.progress,
  }) : super(repaint: progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      progress.value * 2 * 3.14159,
      1.5,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_SpinnerPainter oldDelegate) => true;
}
