import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/history_cubit.dart';
import 'motion.dart';

class SalesPlot extends StatefulWidget {
  final HistoryState? data;
  const SalesPlot(this.data, {super.key});
  @override
  State<SalesPlot> createState() => _SalesPlotState();
}

class _SalesPlotState extends State<SalesPlot> {
  int days = 7;
  int? focus;

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final colors = Theme.of(context).colorScheme;
    if (data == null) {
      return const Panel(SizedBox(height: 188, child: Center(child: CircularProgressIndicator())));
    }
    if (data.failed || data.values.length < days * 2) {
      return Panel(TextButton.icon(
        onPressed: () => context.read<HistoryCubit>().refresh(),
        icon: const Icon(Icons.refresh),
        label: const Text('تعذّر تحميل المبيعات، أعد المحاولة'),
      ));
    }
    final values = data.values;
    final current = values.sublist(values.length - days);
    final previous = values.sublist(values.length - 2 * days, values.length - days);
    final selected = focus ?? days - 1;
    final total = current.fold<double>(0, (a, b) => a + b);
    final comparison = previous.fold<double>(0, (a, b) => a + b);
    String date(int index) {
      final d = DateTime(data.day.year, data.day.month, data.day.day - days + 1 + index);
      return '${d.day}/${d.month}';
    }

    return Panel(Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8, children: [
          Text('حركة المبيعات', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          SegmentedButton<int>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: 7, label: Text('أسبوع')),
              ButtonSegment(value: 30, label: Text('30 يوم')),
            ],
            selected: {days},
            onSelectionChanged: (v) => setState(() { days = v.first; focus = null; }),
          ),
        ]),
      const SizedBox(height: 8),
      Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        runSpacing: 6,
        children: [
          Text('إجمالي الفترة   ${total.toStringAsFixed(2)} د.ل',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            )),
          DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: colors.primaryContainer,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
              child: Text('${date(selected)}   •   ${current[selected].toStringAsFixed(2)} د.ل',
                style: TextStyle(color: colors.onPrimaryContainer, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      LayoutBuilder(builder: (context, size) {
        void point(Offset offset) {
          if (size.maxWidth <= 0) return;
          final index = (offset.dx / size.maxWidth * (days - 1)).round().clamp(0, days - 1).toInt();
          if (index != focus) setState(() => focus = index);
        }
        return MouseRegion(
          onHover: (event) => point(event.localPosition),
          onExit: (_) => setState(() => focus = null),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: (event) => point(event.localPosition),
            onHorizontalDragUpdate: (event) => point(event.localPosition),
            child: TweenAnimationBuilder<double>(
              key: ValueKey(days),
              tween: Tween(begin: 0.0, end: 1.0),
              duration: motionTime(context, 1450),
              curve: Curves.easeInOutCubic,
              builder: (_, v, child) => CustomPaint(
                size: Size(size.maxWidth, 136),
                painter: _PlotPainter(current, previous, selected, v, colors),
              ),
            ),
          ),
        );
      }),
      Row(textDirection: TextDirection.ltr, mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [for (final index in [0, days ~/ 2, days - 1]) Flexible(child: FittedBox(fit: BoxFit.scaleDown, child: Text(date(index), textDirection: TextDirection.ltr)))]),
      const SizedBox(height: 8),
      Wrap(alignment: WrapAlignment.center, spacing: 12, children: [
        Text('━ الفترة الحالية', style: TextStyle(color: colors.primary)),
        Text('┄ السابقة  ${comparison.toStringAsFixed(2)} د.ل', style: TextStyle(color: colors.onSurfaceVariant)),
      ]),
    ]));
  }
}

class _PlotPainter extends CustomPainter {
  final List<double> current, previous;
  final int selected;
  final double progress;
  final ColorScheme colors;
  _PlotPainter(this.current, this.previous, this.selected, this.progress, this.colors);

  @override
  void paint(Canvas canvas, Size size) {
    final all = [0.0, ...current, ...previous];
    final low = all.reduce(math.min);
    final span = math.max(0.01, all.reduce(math.max) - low);
    final w = size.width, h = size.height;
    final step = w / (current.length - 1);
    Offset at(int i, double value) => Offset(i * step, h - 9 - (h - 18) * (value - low) / span);
    for (var i = 0; i <= 4; i++) {
      final y = 9 + i * (h - 18) / 4;
      canvas.drawLine(Offset(0, y), Offset(w, y), Paint()..color = colors.outlineVariant.withAlpha(120));
    }
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(-7, 0, (w + 7) * progress, h));
    for (final list in [previous, current]) {
      final active = identical(list, current);
      final line = Path()..moveTo(0, at(0, list.first).dy);
      for (var i = 1; i < list.length; i++) {
        final a = at(i - 1, list[i - 1]), b = at(i, list[i]);
        final mid = (a.dx + b.dx) / 2;
        line.cubicTo(mid, a.dy, mid, b.dy, b.dx, b.dy);
      }
      final pen = Paint()..style = PaintingStyle.stroke..strokeWidth = active ? 3 : 1.6
        ..color = active ? colors.primary : colors.onSurfaceVariant.withAlpha(165);
      if (!active) {
        for (final metric in line.computeMetrics()) {
          for (double d = 0; d < metric.length; d += 9) {
            canvas.drawPath(metric.extractPath(d, d + 5), pen);
          }
        }
        continue;
      }
      final fill = Path.from(line)..lineTo(w, h)..lineTo(0, h)..close();
      canvas.drawPath(fill, Paint()..shader = LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [colors.primary.withAlpha(82), colors.primary.withAlpha(0)],
      ).createShader(Offset.zero & size));
      canvas.drawPath(line, pen);
      for (var i = 0; i < list.length; i++) {
        if (list.length > 7 && i != selected) continue;
        final pos = at(i, list[i]);
        if (i == selected) canvas.drawCircle(pos, 9, Paint()..color = colors.primary.withAlpha(45));
        canvas.drawCircle(pos, 4.5, Paint()..color = colors.primary);
        canvas.drawCircle(pos, 2.2, Paint()..color = colors.surface);
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_PlotPainter old) => old.progress != progress ||
      old.current != current || old.selected != selected || old.colors != colors;
}
