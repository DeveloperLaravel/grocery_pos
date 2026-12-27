import 'package:flutter/material.dart';

class AppEntrance extends StatelessWidget {
  final Widget child;
  final int order;
  const AppEntrance({super.key, required this.child, this.order = 0});

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final delay = order.clamp(0, 5).toInt() * 45;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + delay),
      curve: Interval(delay / (300 + delay), 1, curve: Curves.easeOutCubic),
      child: child,
      builder: (_, t, body) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 12 * (1 - t)),
          child: body,
        ),
      ),
    );
  }
}
