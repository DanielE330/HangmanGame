import 'package:flutter/material.dart';

class HangmanWidget extends StatelessWidget {
  final int wrongAttempts;
  final int maxAttempts;

  const HangmanWidget({
    super.key,
    required this.wrongAttempts,
    required this.maxAttempts,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 300,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          CustomPaint(
            size: const Size(200, 300),
            painter: HangmanPainter(wrongAttempts: wrongAttempts),
          ),

          // счетчик
          Positioned(
            bottom: 10,
            right: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.8),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Ошибок: $wrongAttempts/$maxAttempts',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // индикатор прогресса
          Positioned(
            top: 10,
            left: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _getProgressColor(),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                _getProgressText(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getProgressColor() {
    final progress = wrongAttempts / maxAttempts;
    if (progress < 0.2) return Colors.green;
    if (progress < 0.5) return Colors.yellow;
    if (progress < 0.8) return Colors.orange;
    return Colors.red;
  }

  String _getProgressText() {
    if (wrongAttempts == 0) return 'Начните игру';
    if (wrongAttempts < maxAttempts ~/ 2) return 'Хорошо';
    if (wrongAttempts < maxAttempts) return 'Осторожно!';
    return 'Игра окончена';
  }
}

class HangmanPainter extends CustomPainter {
  final int wrongAttempts;

  HangmanPainter({required this.wrongAttempts});

  @override
  void paint(Canvas canvas, Size size) {
    //Offset(точка по х, точка по у)
    final paint = Paint()
      ..color = Colors.brown
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..color = Colors.brown
      ..style = PaintingStyle.fill;

    //ВИСЕЛИЦА
    //снование
    paint.strokeWidth = 8;
    canvas.drawLine(
      Offset(size.width * 0.1, size.height * 0.85),
      Offset(size.width * 0.9, size.height * 0.85),
      paint,
    );

    //вертикальная стойка
    paint.strokeWidth = 6;
    canvas.drawLine(
      Offset(size.width * 0.3, size.height * 0.85),
      Offset(size.width * 0.3, size.height * 0.1),
      paint,
    );

    //верхняя балка
    canvas.drawLine(
      Offset(size.width * 0.3, size.height * 0.1),
      Offset(size.width * 0.7, size.height * 0.1),
      paint,
    );

    //веревка (тонкая)
    paint.strokeWidth = 2;
    canvas.drawLine(
      Offset(size.width * 0.7, size.height * 0.1),
      Offset(size.width * 0.7, size.height * 0.18),
      paint,
    );

    if (wrongAttempts >= 1) {
      //ГОЛОВА
      paint.strokeWidth = 2;
      paint.style = PaintingStyle.stroke;

      final headCenter = Offset(size.width * 0.7, size.height * 0.23);
      final headRadius = size.height * 0.05;

      canvas.drawCircle(headCenter, headRadius, paint);
    }

    if (wrongAttempts >= 2) {
      //ТЕЛО
      paint.strokeWidth = 3.1;
      paint.style = PaintingStyle.stroke;

      canvas.drawLine(
        Offset(size.width * 0.7, size.height * 0.28),
        Offset(size.width * 0.7, size.height * 0.55),
        paint,
      );
    }

    if (wrongAttempts >= 3) {
      // 3. ЛЕВАЯ РУКА
      paint.strokeWidth = 3;

      canvas.drawLine(
        Offset(size.width * 0.7, size.height * 0.3),
        Offset(size.width * 0.6, size.height * 0.44),
        paint,
      );
    }

    if (wrongAttempts >= 4) {
      //ПРАВАЯ РУКА
      canvas.drawLine(
        Offset(size.width * 0.7, size.height * 0.3),
        Offset(size.width * 0.8, size.height * 0.44),
        paint,
      );
    }

    if (wrongAttempts >= 5) {
      //ЛЕВАЯ НОГА
      paint.strokeWidth = 3;

      canvas.drawLine(
        Offset(size.width * 0.7, size.height * 0.52),
        Offset(size.width * 0.65, size.height * 0.8),
        paint,
      );
    }

    if (wrongAttempts >= 6) {
      //ПРАВАЯ НОГА
      canvas.drawLine(
        Offset(size.width * 0.7, size.height * 0.52),
        Offset(size.width * 0.75, size.height * 0.8),
        paint,
      );

      //красный крест при поражении
      if (wrongAttempts >= 6) {
        final crossPaint = Paint()
          ..color = Colors.red
          ..strokeWidth = 3
          ..style = PaintingStyle.stroke;

        //диагональный крест через человечка
        canvas.drawLine(
          Offset(size.width * 0.55, size.height * 0.15),
          Offset(size.width * 0.85, size.height * 0.75),
          crossPaint,
        );

        canvas.drawLine(
          Offset(size.width * 0.85, size.height * 0.15),
          Offset(size.width * 0.55, size.height * 0.75),
          crossPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}