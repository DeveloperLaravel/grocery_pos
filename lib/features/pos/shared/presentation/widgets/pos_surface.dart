import 'package:grocery_pos/core/settings/app_settings_scope.dart';
import 'package:flutter/material.dart';

class PosEntrance extends StatelessWidget {
  final Widget child;
  final int order;
  const PosEntrance({super.key, required this.child, this.order = 0});

  @override
  Widget build(BuildContext context) {
    final settings = context.dependOnInheritedWidgetOfExactType<AppSettingsScope>();
    if (MediaQuery.disableAnimationsOf(context) ||
        settings?.notifier?.counterMotion == false) {
      return child;
    }
    final delay = order.clamp(0, 5).toInt() * 45;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + delay),
      curve: Interval(delay / (300 + delay), 1, curve: Curves.easeOutCubic),
      child: child,
      builder: (_, t, body) => Opacity(
        opacity: t,
        child: Transform.translate(offset: Offset(0, 12 * (1 - t)), child: body),
      ),
    );
  }
}

class PosBanner extends StatelessWidget {
  final String title, subtitle;
  final IconData icon;
  final Widget? action;
  const PosBanner({
    super.key, required this.title, required this.subtitle,
    required this.icon, this.action,
  });

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return PosEntrance(child: Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topRight, end: Alignment.bottomLeft,
          colors: [c.primary, Color.alphaBlend(c.onSurface.withAlpha(35), c.primary)],
        ),
      ),
      child: LayoutBuilder(builder: (context, box) {
        final label = Row(children: [
          CircleAvatar(radius: 23, backgroundColor: c.onPrimary.withAlpha(32),
            child: Icon(icon, color: c.onPrimary)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: TextStyle(color: c.onPrimary,
              fontWeight: FontWeight.w800, fontSize: 19)),
            Text(subtitle, style: TextStyle(color: c.onPrimary, fontSize: 13)),
          ])),
        ]);
        if (action == null) return label;
        if (box.maxWidth < 590 || MediaQuery.textScalerOf(context).scale(14) > 20) {
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            label, const SizedBox(height: 14), action!,
          ]);
        }
        return Row(children: [Expanded(child: label), const SizedBox(width: 16), action!]);
      }),
    ));
  }
}

typedef PosMetric = ({String title, int value, IconData icon, Color color});

class PosMetrics extends StatelessWidget {
  final List<PosMetric> items;
  const PosMetrics(this.items, {super.key});

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return LayoutBuilder(builder: (context, box) {
      final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
      final columns = (box.maxWidth / (142 * scale.clamp(1, 2))).floor()
          .clamp(1, items.length).toInt();
      final count = items.length == 4 && columns == 3 ? 2 : columns;
      final width = (box.maxWidth - 10 * (count - 1)) / count;
      return Wrap(spacing: 10, runSpacing: 10, children: [
        for (var i = 0; i < items.length; i++)
          PosEntrance(order: i + 1, child: Container(
            width: width,
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: c.surface, borderRadius: BorderRadius.circular(17),
              border: Border.all(color: c.outlineVariant.withAlpha(140)),
              boxShadow: [BoxShadow(color: c.shadow.withAlpha(10),
                blurRadius: 12, offset: const Offset(0, 4))],
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                CircleAvatar(radius: 16, backgroundColor: items[i].color.withAlpha(24),
                  child: Icon(items[i].icon, size: 18, color: items[i].color)),
                const SizedBox(width: 8),
                Expanded(child: TweenAnimationBuilder<double>(
                  duration: MediaQuery.disableAnimationsOf(context)
                      ? Duration.zero : const Duration(milliseconds: 520),
                  tween: Tween(begin: 0.0, end: items[i].value.toDouble()),
                  curve: Curves.easeOutCubic,
                  builder: (_, value, child) => FittedBox(fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(value.round().toString(), style: TextStyle(
                      fontSize: 23, color: c.onSurface, fontWeight: FontWeight.w800))),
                )),
              ]),
              const SizedBox(height: 6),
              Text(items[i].title, style: TextStyle(color: c.onSurface, fontSize: 13)),
            ]),
          )),
      ]);
    });
  }
}
