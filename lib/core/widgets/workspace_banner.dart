import 'package:flutter/material.dart';

import 'app_entrance.dart';

const workspaceRadius = BorderRadius.all(Radius.circular(18));
LinearGradient workspaceGradient(ColorScheme c, {bool soft = false}) =>
    LinearGradient(
      begin: Alignment.topRight,
      end: Alignment.bottomLeft,
      colors: soft
          ? [
              c.primaryContainer.withAlpha(95),
              c.primaryContainer.withAlpha(155),
            ]
          : [c.primary, Color.alphaBlend(c.onPrimary.withAlpha(22), c.primary)],
    );

class WorkspaceBanner extends StatelessWidget {
  final String title, subtitle;
  final IconData icon;
  final Widget? action;
  const WorkspaceBanner({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return AppEntrance(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: workspaceRadius,
          gradient: workspaceGradient(c),
        ),
        child: LayoutBuilder(
          builder: (context, box) {
            final label = Row(
              children: [
                CircleAvatar(
                  radius: 23,
                  backgroundColor: c.onPrimary.withAlpha(32),
                  child: Icon(icon, color: c.onPrimary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: c.onPrimary,
                          fontWeight: FontWeight.w800,
                          fontSize: 19,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(color: c.onPrimary, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            );
            if (action == null) return label;
            if (box.maxWidth < 590 ||
                MediaQuery.textScalerOf(context).scale(14) > 20) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [label, const SizedBox(height: 14), action!],
              );
            }
            return Row(
              children: [
                Expanded(child: label),
                const SizedBox(width: 16),
                action!,
              ],
            );
          },
        ),
      ),
    );
  }
}
