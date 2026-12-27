import 'package:grocery_pos/core/widgets/workspace_banner.dart';
import 'package:grocery_pos/core/widgets/app_entrance.dart';
import 'package:flutter/material.dart';

Duration motionTime(BuildContext context, int ms) =>
    MediaQuery.disableAnimationsOf(context)
    ? Duration.zero
    : Duration(milliseconds: ms);

class Enter extends StatelessWidget {
  final int order;
  final Widget child;
  const Enter(this.order, this.child, {super.key});

  @override
  Widget build(BuildContext context) => AppEntrance(order: order, child: child);
}

class Panel extends StatelessWidget {
  final Widget child;
  final bool hero;
  const Panel(this.child, {super.key, this.hero = false});

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: c.surface,
        gradient: hero ? workspaceGradient(c) : null,
        borderRadius: workspaceRadius,
        border: Border.all(color: c.outlineVariant.withAlpha(96)),
        boxShadow: [
          BoxShadow(
            color: c.shadow.withAlpha(14),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }
}

class Metric extends StatelessWidget {
  final String title;
  final num amount;
  final IconData icon;
  final bool money;
  final String? change;
  final List<double> trend;

  const Metric(
    this.title,
    this.amount,
    this.icon, {
    super.key,
    this.money = false,
    this.change,
    this.trend = const [],
  });

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    final ink = money ? c.onPrimary : c.primary;
    final accent = money ? ink : c.secondary;
    return Panel(
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: money ? ink : c.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: accent.withAlpha(30),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(7),
                  child: Icon(icon, color: accent, size: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TweenAnimationBuilder<double>(
            duration: motionTime(context, 850),
            curve: Curves.easeOutCubic,
            tween: Tween(begin: 0.0, end: amount.toDouble()),
            builder: (_, value, child) => FittedBox(
              alignment: Alignment.centerRight,
              fit: BoxFit.scaleDown,
              child: Text(
                money ? '${value.toStringAsFixed(2)} د.ل' : '${value.round()}',
                style: TextStyle(
                  color: ink,
                  fontSize: money ? 32 : 29,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          if (change != null || trend.length >= 2) ...[
            const SizedBox(height: 6),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: [
                if (change != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: ink.withAlpha(32),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      change!,
                      style: TextStyle(
                        color: ink,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                if (trend.length >= 2)
                  RepaintBoundary(
                    child: TweenAnimationBuilder<double>(
                      duration: motionTime(context, 1100),
                      tween: Tween(begin: 0.0, end: 1.0),
                      curve: Curves.easeOutCubic,
                      builder: (context, value, _) => CustomPaint(
                        size: const Size(76, 26),
                        painter: _Trend(trend, ink, value),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
      hero: money,
    );
  }
}

class _Trend extends CustomPainter {
  final List<double> values;
  final Color color;
  final double progress;
  const _Trend(this.values, this.color, this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final min = values.reduce((a, b) => a < b ? a : b);
    final max = values.reduce((a, b) => a > b ? a : b);
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = i * size.width / (values.length - 1);
      final ratio = max == min ? .5 : (values[i] - min) / (max - min);
      final y = 3 + (1 - ratio) * (size.height - 6);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width * progress, size.height));
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..strokeWidth = 2.4
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_Trend old) =>
      old.values != values || old.color != color || old.progress != progress;
}

class SaleAction extends StatefulWidget {
  final Widget child;
  const SaleAction(this.child, {super.key});
  @override
  State<SaleAction> createState() => _SaleActionState();
}

class _SaleActionState extends State<SaleAction> {
  bool hover = false, down = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: Listener(
        onPointerDown: (_) => setState(() => down = true),
        onPointerUp: (_) => setState(() => down = false),
        onPointerCancel: (_) => setState(() => down = false),
        child: AnimatedScale(
          duration: motionTime(context, 140),
          curve: Curves.easeOut,
          scale: down
              ? 0.97
              : hover
              ? 1.02
              : 1.0,
          child: widget.child,
        ),
      ),
    );
  }
}
