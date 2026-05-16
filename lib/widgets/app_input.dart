import 'package:flutter/material.dart';
import '../theme.dart';

class AppInput extends StatefulWidget {
  final String? label;
  final String? placeholder;
  final bool isPassword;
  final Widget? icon;

  const AppInput({
    super.key,
    this.label,
    this.placeholder,
    this.isPassword = false,
    this.icon,
  });

  @override
  State<AppInput> createState() => _AppInputState();
}

class _AppInputState extends State<AppInput> {
  Offset _mousePosition = Offset.zero;
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
          ),
          const SizedBox(height: 8),
        ],
        MouseRegion(
          onEnter: (_) => setState(() => _isHovering = true),
          onExit: (_) => setState(() => _isHovering = false),
          onHover: (event) => setState(() => _mousePosition = event.localPosition),
          child: Stack(
            children: [
              TextField(
                obscureText: widget.isPassword,
                decoration: InputDecoration(
                  hintText: widget.placeholder,
                  suffixIcon: widget.icon,
                  hintStyle: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
              if (_isHovering)
                Positioned.fill(
                  child: IgnorePointer(
                    child: CustomPaint(
                      painter: BorderGradientPainter(
                        mousePosition: _mousePosition,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class BorderGradientPainter extends CustomPainter {
  final Offset mousePosition;
  final Color color;

  BorderGradientPainter({required this.mousePosition, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = RadialGradient(
        center: Alignment(
          (mousePosition.dx / size.width) * 2 - 1,
          (mousePosition.dy / size.height) * 2 - 1,
        ),
        radius: 0.2, // Adjust for 30px effect
        colors: [color.withOpacity(0.5), Colors.transparent],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    // Draw top border highlight
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, 2),
      paint,
    );

    // Draw bottom border highlight
    canvas.drawRect(
      Rect.fromLTWH(0, size.height - 2, size.width, 2),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant BorderGradientPainter oldDelegate) {
    return oldDelegate.mousePosition != mousePosition;
  }
}
