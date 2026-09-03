import 'package:flutter/material.dart';

class GlassButton extends StatefulWidget {
  final VoidCallback onPressed;
  final Color? color;
  final Widget child;
  const GlassButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.color,
  });

  @override
  State<GlassButton> createState() => _GlassButtonState();
}

class _GlassButtonState extends State<GlassButton> {
  @override
  Widget build(BuildContext context) {
    final color = (widget.color != null)
        ? widget.color!.withAlpha(30)
        : Colors.white.withAlpha(30);
    return SizedBox.expand(
      child: ElevatedButton(
        onPressed: widget.onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shadowColor: Colors.black.withAlpha(30),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: widget.child,
      ),
    );
  }
}
