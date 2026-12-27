import 'package:flutter/material.dart';
import 'catalog.dart';

class CartFlight extends StatefulWidget {
  final Offset from, to;
  final String? path;
  final VoidCallback done;
  const CartFlight({super.key, required this.from, required this.to,
    required this.path, required this.done});
  @override
  State<CartFlight> createState() => _CartFlightState();
}

class _CartFlightState extends State<CartFlight> {
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 480),
      curve: Curves.easeInOutCubic,
      onEnd: widget.done,
      builder: (context, t, child) {
        final p = Offset.lerp(widget.from, widget.to, t)!;
        final r = 29 - 19 * t;
        return Positioned(left: p.dx - r, top: p.dy - r - 240 * t * (1 - t),
          child: IgnorePointer(child: Opacity(opacity: (1 - t * t),
            child: Material(elevation: 6, shape: const CircleBorder(), clipBehavior: Clip.antiAlias,
              child: SizedBox.square(dimension: r * 2, child: child)))));
      },
      child: ProductPhoto(widget.path),
    );
  }
}
