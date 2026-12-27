import 'package:grocery_pos/core/widgets/workspace_banner.dart';
import 'package:flutter/material.dart';
import 'package:grocery_pos/core/widgets/app_entrance.dart';

typedef PosEntrance = AppEntrance;

typedef PosBanner = WorkspaceBanner;

typedef PosMetric = ({String title, int value, IconData icon, Color color});

class PosMetrics extends StatelessWidget {
  final List<PosMetric> items;
  const PosMetrics(this.items, {super.key});

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, box) {
        final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
        final columns = (box.maxWidth / (142 * scale.clamp(1, 2)))
            .floor()
            .clamp(1, items.length)
            .toInt();
        final count = items.length == 4 && columns == 3 ? 2 : columns;
        final width = (box.maxWidth - 10 * (count - 1)) / count;
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (var i = 0; i < items.length; i++)
              PosEntrance(
                order: i + 1,
                child: Container(
                  width: width,
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: c.surface,
                    borderRadius: BorderRadius.circular(17),
                    border: Border.all(color: c.outlineVariant.withAlpha(140)),
                    boxShadow: [
                      BoxShadow(
                        color: c.shadow.withAlpha(10),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: items[i].color.withAlpha(24),
                            child: Icon(
                              items[i].icon,
                              size: 18,
                              color: items[i].color,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TweenAnimationBuilder<double>(
                              duration: MediaQuery.disableAnimationsOf(context)
                                  ? Duration.zero
                                  : const Duration(milliseconds: 520),
                              tween: Tween(
                                begin: 0.0,
                                end: items[i].value.toDouble(),
                              ),
                              curve: Curves.easeOutCubic,
                              builder: (_, value, child) => FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  value.round().toString(),
                                  style: TextStyle(
                                    fontSize: 23,
                                    color: c.onSurface,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        items[i].title,
                        style: TextStyle(color: c.onSurface, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
