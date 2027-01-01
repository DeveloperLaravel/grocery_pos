import 'package:grocery_pos/core/widgets/workspace_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../appearance.dart';
import '../app_settings_scope.dart';
import 'appearance_bloc.dart';

class AppearancePanel extends StatelessWidget {
  final AppearanceState state;
  final ScrollController? controller;
  const AppearancePanel(this.state, {super.key, this.controller});
  @override
  Widget build(BuildContext context) {
    final settings = AppSettingsScope.of(context);
    final a = state.draft;
    final ar = a.language == 'ar';
    final c = Theme.of(context).colorScheme;
    final bloc = context.read<AppearanceBloc>();
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 210);
    return LayoutBuilder(
      builder: (context, box) {
        final compact =
            box.maxWidth < 560 ||
            MediaQuery.textScalerOf(context).scale(16) > 22;
        final title = TextStyle(
          fontSize: compact ? 16 : 20,
          fontWeight: FontWeight.w800,
        );
        Widget section(List<Widget> children) => Container(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 12 : 20,
            vertical: compact ? 10 : 14,
          ),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: c.outlineVariant),
          ),
          child: Material(
            type: MaterialType.transparency,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        );
        final colors = Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final v in Accent.values)
              Expanded(
                child: Semantics(
                  button: true,
                  selected: v == a.accent,
                  label: ar ? v.ar : v.en,
                  child: Tooltip(
                    message: ar ? v.ar : v.en,
                    child: InkWell(
                      key: ValueKey('accent-${v.name}'),
                      borderRadius: BorderRadius.circular(30),
                      onTap: () => bloc.add(Preview(accent: v)),
                      child: Center(
                        child: AnimatedContainer(
                          duration: duration,
                          width: compact ? 44 : 52,
                          height: compact ? 44 : 52,
                          margin: const EdgeInsets.symmetric(vertical: 2),
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              width: 2,
                              color: v == a.accent
                                  ? v.color
                                  : Colors.transparent,
                            ),
                          ),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color.lerp(v.color, Colors.white, .18)!,
                                  v.color,
                                ],
                              ),
                            ),
                            child: v == a.accent
                                ? const Icon(
                                    Icons.check_rounded,
                                    color: Colors.white,
                                    size: 23,
                                  )
                                : null,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
        final languages = Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(11),
            border: Border.all(color: c.outlineVariant),
          ),
          child: Row(
            children: [
              Icon(Icons.language, color: c.primary),
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    key: const ValueKey('language'),
                    value: a.language,
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(value: 'ar', child: Text('العربية')),
                      DropdownMenuItem(value: 'en', child: Text('English')),
                    ],
                    onChanged: (value) => bloc.add(Preview(language: value)),
                  ),
                ),
              ),
            ],
          ),
        );
        return SingleChildScrollView(
          controller: controller,
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Banner(compact, ar, duration),
              const SizedBox(height: 12),
              section([
                Text(ar ? 'وضع العرض' : 'Display mode', style: title),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final m in [
                      ThemeMode.light,
                      ThemeMode.dark,
                      ThemeMode.system,
                    ])
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: compact ? 3 : 8,
                          ),
                          child: Semantics(
                            selected: a.mode == m,
                            button: true,
                            child: InkWell(
                              key: ValueKey('mode-${m.name}'),
                              borderRadius: BorderRadius.circular(12),
                              onTap: () => bloc.add(Preview(mode: m)),
                              child: Column(
                                children: [
                                  AnimatedContainer(
                                    duration: duration,
                                    padding: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(13),
                                      border: Border.all(
                                        width: 2,
                                        color: a.mode == m
                                            ? c.primary
                                            : c.outlineVariant,
                                      ),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(9),
                                      child: AspectRatio(
                                        aspectRatio: 1.45,
                                        child: CustomPaint(
                                          painter: _Dashboard(
                                            m,
                                            a.accent.color,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  Wrap(
                                    alignment: WrapAlignment.center,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    spacing: 5,
                                    children: [
                                      AnimatedSwitcher(
                                        duration: duration,
                                        child: Icon(
                                          a.mode == m
                                              ? Icons.check_circle
                                              : Icons.circle_outlined,
                                          key: ValueKey(a.mode == m),
                                          color: a.mode == m
                                              ? c.primary
                                              : c.onSurfaceVariant,
                                          size: compact ? 19 : 25,
                                        ),
                                      ),
                                      Text(
                                        switch (m) {
                                          ThemeMode.light =>
                                            ar ? 'فاتح' : 'Light',
                                          ThemeMode.dark =>
                                            ar ? 'داكن' : 'Dark',
                                          ThemeMode.system =>
                                            ar ? 'النظام' : 'System',
                                        },
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: compact ? 14 : 18,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const Divider(height: 24),
                if (compact) ...[
                  Text(ar ? 'اللون الرئيسي' : 'Primary color', style: title),
                  const SizedBox(height: 6),
                  colors,
                ] else
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          ar ? 'اللون الرئيسي' : 'Primary color',
                          style: title,
                        ),
                      ),
                      SizedBox(width: 338, child: colors),
                    ],
                  ),
                const Divider(height: 20),
                Row(
                  children: [
                    Icon(Icons.waves_rounded, color: Accent.violet.color),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        ar ? 'حركات الواجهة' : 'Interface animations',
                        style: title,
                      ),
                    ),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Switch(
                        key: const ValueKey('motion'),
                        value: a.motion,
                        onChanged: (v) => bloc.add(Preview(motion: v)),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Text(ar ? 'اللغة' : 'Language', style: title),
                    ),
                    Expanded(flex: 2, child: languages),
                  ],
                ),
                const SizedBox(height: 16),
              ]),
              const SizedBox(height: 12),
              section([
                Text(
                  ar ? 'النص وتوزيع العناصر' : 'Text and layout',
                  style: title,
                ),
                const SizedBox(height: 14),
                Text(ar ? 'حجم الخط' : 'Text size'),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    for (final percent in [90, 100, 110, 120])
                      ChoiceChip(
                        key: ValueKey('text-$percent'),
                        label: Text(
                          '$percent%',
                          textDirection: TextDirection.ltr,
                        ),
                        selected: settings.textPercent == percent,
                        onSelected: (yes) {
                          if (yes) {
                            bloc.add(
                              UpdateDisplay(
                                () => settings.setTextPercent(percent),
                              ),
                            );
                          }
                        },
                      ),
                  ],
                ),
                const Divider(height: 24),
                SwitchListTile.adaptive(
                  key: const ValueKey('bold-text'),
                  contentPadding: EdgeInsets.zero,
                  title: Text(ar ? 'خط عريض' : 'Bold text'),
                  value: settings.boldText,
                  onChanged: (v) =>
                      bloc.add(UpdateDisplay(() => settings.setBoldText(v))),
                ),
                SwitchListTile.adaptive(
                  key: const ValueKey('compact-mode'),
                  contentPadding: EdgeInsets.zero,
                  title: Text(ar ? 'العرض المضغوط' : 'Compact layout'),
                  subtitle: Text(
                    ar
                        ? 'تقليل المسافات في القوائم والأزرار'
                        : 'Use less space in menus and buttons',
                  ),
                  value: settings.compactMode,
                  onChanged: (v) =>
                      bloc.add(UpdateDisplay(() => settings.setCompactMode(v))),
                ),
                const Divider(height: 18),
                SwitchListTile.adaptive(
                  key: const ValueKey('counter-photos'),
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    ar
                        ? 'صور المنتجات في نقطة البيع'
                        : 'Product photos at checkout',
                  ),
                  value: settings.counterPhotos,
                  onChanged: (v) => bloc.add(
                    UpdateDisplay(() => settings.setCounterPhotos(v)),
                  ),
                ),
                const Divider(height: 24),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    Text(
                      state.busy
                          ? (ar ? 'جارٍ الحفظ…' : 'Saving…')
                          : state.dirty || state.status == SaveStatus.failed
                          ? (ar ? 'لم تُحفظ التغييرات' : 'Unsaved changes')
                          : (ar ? 'كل التغييرات محفوظة' : 'All changes saved'),
                    ),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.restore_rounded),
                      label: Text(
                        ar ? 'استعادة المظهر الافتراضي' : 'Reset appearance',
                      ),
                      onPressed: state.busy
                          ? null
                          : () async {
                              final ok = await showDialog<bool>(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: Text(
                                    ar
                                        ? 'استعادة المظهر الافتراضي؟'
                                        : 'Reset appearance?',
                                  ),
                                  content: Text(
                                    ar
                                        ? 'سيعود المظهر واللغة والخط وصور نقطة البيع إلى الإعدادات الأصلية.'
                                        : 'Restore the default theme, language, text and checkout photo settings.',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(ctx, false),
                                      child: Text(ar ? 'إلغاء' : 'Cancel'),
                                    ),
                                    FilledButton(
                                      onPressed: () => Navigator.pop(ctx, true),
                                      child: Text(ar ? 'استعادة' : 'Restore'),
                                    ),
                                  ],
                                ),
                              );
                              if (ok == true && !bloc.isClosed) {
                                bloc.add(UpdateDisplay(settings.resetDefaults));
                              }
                            },
                    ),
                  ],
                ),
              ]),
            ],
          ),
        );
      },
    );
  }
}

class _Banner extends StatelessWidget {
  final bool compact, ar;
  final Duration duration;
  const _Banner(this.compact, this.ar, this.duration);
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    final artwork = ExcludeSemantics(
      child: ShaderMask(
        shaderCallback: (r) => const LinearGradient(
          colors: [
            Colors.transparent,
            Colors.white,
            Colors.white,
            Colors.transparent,
          ],
          stops: [0, .1, .87, 1],
        ).createShader(r),
        blendMode: BlendMode.dstIn,
        child: FittedBox(
          fit: BoxFit.contain,
          child: SizedBox(
            width: 373,
            height: 136,
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                Positioned(
                  left: -51,
                  top: -207,
                  width: 1672,
                  height: 941,
                  child: Image.asset(
                    'assets/images/appearance_reference.webp',
                    fit: BoxFit.fill,
                    errorBuilder: (_, e, s) => const SizedBox.shrink(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    final caption = Text(
      ar
          ? 'تُحفظ اختياراتك تلقائيًا على هذا الجهاز'
          : 'Changes are saved automatically on this device',
      textAlign: compact ? TextAlign.center : TextAlign.start,
      style: TextStyle(
        fontSize: compact ? 15 : 18,
        fontWeight: FontWeight.w600,
      ),
    );
    return TweenAnimationBuilder<double>(
      duration: duration,
      curve: Curves.easeOutCubic,
      tween: Tween(begin: 0, end: 1),
      builder: (_, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(
          offset: Offset(0, 10 * (1 - v)),
          child: child,
        ),
      ),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: workspaceRadius,
          gradient: workspaceGradient(c, soft: true),
        ),
        child: compact
            ? Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(
                  children: [
                    SizedBox(height: 112, child: artwork),
                    caption,
                  ],
                ),
              )
            : Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ar ? 'المظهر' : 'Appearance',
                            style: TextStyle(
                              color: c.onPrimaryContainer,
                              fontWeight: FontWeight.w900,
                              fontSize: 30,
                            ),
                          ),
                          caption,
                        ],
                      ),
                    ),
                  ),
                  Expanded(child: SizedBox(height: 134, child: artwork)),
                ],
              ),
      ),
    );
  }
}

class _Dashboard extends CustomPainter {
  final ThemeMode mode;
  final Color accent;
  const _Dashboard(this.mode, this.accent);
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 210, size.height / 145);
    final brush = Paint();
    void box(
      double x,
      double y,
      double w,
      double h,
      Color color, [
      double r = 4,
    ]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(x, y, w, h), Radius.circular(r)),
        brush..color = color,
      );
    }

    void draw(bool dark) {
      final panel = dark ? const Color(0xff28333f) : const Color(0xfff0f4f7);
      final line = dark ? Colors.white30 : Colors.black26;
      box(0, 0, 210, 145, dark ? const Color(0xff141b24) : Colors.white, 0);
      box(179, 0, 31, 145, Color.lerp(accent, Colors.black, .52)!, 0);
      const icons = [
        Icons.shopping_basket_outlined,
        Icons.home_outlined,
        Icons.inventory_2_outlined,
        Icons.people_outline,
        Icons.receipt_long_outlined,
        Icons.settings_outlined,
      ];
      for (int i = 0; i < icons.length; i++) {
        final icon = icons[i];
        final text = TextPainter(
          text: TextSpan(
            text: String.fromCharCode(icon.codePoint),
            style: TextStyle(
              fontFamily: icon.fontFamily,
              fontSize: 15,
              color: Colors.white,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        text.paint(canvas, Offset(187, 7 + i * 23.0));
      }
      box(10, 10, 18, 4, line);
      box(128, 9, 40, 6, line);
      box(9, 25, 91, 64, panel);
      box(106, 25, 63, 64, panel);
      box(15, 31, 50, 5, line);
      box(112, 31, 34, 5, line);
      const bars = [10, 22, 18, 25, 21, 30, 36];
      for (int i = 0; i < bars.length; i++) {
        box(16 + i * 11.0, 82.0 - bars[i], 6, bars[i].toDouble(), accent, 1);
      }
      canvas.drawCircle(const Offset(137, 62), 18, brush..color = accent);
      canvas.drawCircle(const Offset(137, 62), 10, brush..color = panel);
      box(9, 96, 160, 42, panel);
      for (int i = 0; i < 3; i++) {
        for (final x in [16.0, 75.0, 130.0]) {
          box(x, 103 + i * 12.0, 28, 4, line);
        }
      }
    }

    draw(mode == ThemeMode.dark);
    if (mode == ThemeMode.system) {
      canvas.save();
      canvas.clipPath(
        Path()
          ..moveTo(124, 0)
          ..lineTo(210, 0)
          ..lineTo(210, 145)
          ..lineTo(66, 145)
          ..close(),
      );
      draw(true);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_Dashboard old) =>
      old.mode != mode || old.accent != accent;
}
