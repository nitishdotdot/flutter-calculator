import 'package:flutter/material.dart';
import 'dart:ui';

class GlassCard extends StatefulWidget {
  final Widget child;
  final Color? color;
  final Clip? clip;
  final EdgeInsetsGeometry? padding, margin;
  final double? radius;
  // final EdgeInsetsGeometry? margin;
  const GlassCard({
    super.key,
    required this.child,
    this.color,
    this.radius,
    this.margin,
    this.clip,
    this.padding,
  });
  @override
  State<GlassCard> createState() => _GlassCard();
}

class _GlassCard extends State<GlassCard> {
  @override
  Widget build(BuildContext context) {
    final glassColor = (widget.color == null)
        ? Colors.white.withAlpha(10)
        : widget.color!.withAlpha(60);
    final padding1 = (widget.padding == null)
        ? EdgeInsets.all(20)
        : widget.padding;
    final radius = (widget.radius == null) ? 20.0 : widget.radius;
    return Card(
      clipBehavior: widget.clip,
      margin: widget.margin,
      elevation: 10,
      shadowColor: Colors.black.withAlpha(60),
      color: glassColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius!.toDouble()),
        side: BorderSide(color: Colors.white.withAlpha(120), width: 1.5),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Padding(padding: padding1!, child: widget.child),
        ),
      ),
    );
  }
}
