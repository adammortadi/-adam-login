import 'package:flutter/material.dart';
import '../theme.dart';

class SocialButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const SocialButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  @override
  State<SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<SocialButton> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _isHovering ? AppColors.textPrimary : AppColors.bg2,
            border: Border.all(color: AppColors.textPrimary, width: 2),
          ),
          child: Center(
            child: Icon(
              widget.icon,
              color: _isHovering ? Colors.white : AppColors.textPrimary,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}
