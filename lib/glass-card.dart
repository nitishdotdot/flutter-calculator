import 'package:flutter/material.dart';
import 'dart:ui';

class GlassCard extends StatefulWidget {
  final Widget child;
  const GlassCard({super.key, required this.child});

  @override
  State<GlassCard> createState() => _GlassCard();
}

class _GlassCard extends State<GlassCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      shadowColor: Colors.black.withAlpha(60),
      color: Colors.white.withAlpha(0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: Colors.white.withAlpha(120), width: 1.5),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Padding(
            padding: EdgeInsetsGeometry.all(20),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
