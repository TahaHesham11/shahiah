import 'package:flutter/material.dart';

class RectangleRPSCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Triangle

    Paint paintFill1 = Paint()
      ..color = const Color.fromARGB(255, 167, 151, 243)
      ..style = PaintingStyle.fill
      ..strokeWidth = size.width * 0.01
      ..strokeCap = StrokeCap.butt
      ..strokeJoin = StrokeJoin.miter;

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.5109380, size.height * 1.0062900);
    path_1.lineTo(size.width * 1.0192077, size.height * -0.0051761);
    path_1.lineTo(size.width * -0.0007216, size.height * 0.0016839);
    path_1.lineTo(size.width * 0.5109380, size.height * 1.0062900);
    path_1.close();

    canvas.drawPath(path_1, paintFill1);

    // Triangle

    Paint paintStroke1 = Paint()
      ..color = const Color.fromARGB(255, 167, 151, 243)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.01
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.miter;

    canvas.drawPath(path_1, paintStroke1);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
