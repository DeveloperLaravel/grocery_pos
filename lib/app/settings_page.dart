import '../core/widgets/store_sidebar.dart';
import 'navigation/sections.dart' show sections;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../core/settings/app_settings_scope.dart';
import '../core/settings/presentation/appearance_bloc.dart';
import '../core/settings/presentation/appearance_panel.dart';
import 'device_options_page.dart';
import 'theme/app_theme.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => AppearanceBloc(AppSettingsScope.read(context)),
    child: const _View(),
  );
}

class _View extends StatelessWidget {
  const _View();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppearanceBloc, AppearanceState>(
      listenWhen: (old, next) => old.status != next.status,
      listener: (context, s) {
        final ar = s.draft.language == 'ar';
        final message = switch (s.status) {
          SaveStatus.saved => ar ? 'تم حفظ التغييرات' : 'Changes saved',
          SaveStatus.failed =>
            ar ? 'تعذّر الحفظ، حاول مجددًا' : 'Could not save. Try again.',
          SaveStatus.conflict =>
            ar
                ? 'تغيّرت الإعدادات. راجعها قبل الحفظ مجددًا'
                : 'Settings changed. Review before saving again.',
          _ => null,
        };
        if (message != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(message)));
        }
      },
      builder: (context, s) {
        final a = s.draft;
        final ar = a.language == 'ar';
        final systemReduced = MediaQueryData.fromView(
          View.of(context),
        ).disableAnimations;
        final inheritedReduced =
            MediaQuery.disableAnimationsOf(context) &&
            AppSettingsScope.of(context).counterMotion;
        final disabled = !a.motion || systemReduced || inheritedReduced;
        final brightness = switch (a.mode) {
          ThemeMode.dark => Brightness.dark,
          ThemeMode.light => Brightness.light,
          ThemeMode.system => MediaQuery.platformBrightnessOf(context),
        };
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: disabled),
          child: Directionality(
            textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
            child: AnimatedTheme(
              data: AppTheme.tinted(a.accent.ink, brightness),
              duration: disabled
                  ? Duration.zero
                  : const Duration(milliseconds: 240),
              child: _Workspace(s),
            ),
          ),
        );
      },
    );
  }
}

class _Workspace extends StatelessWidget {
  final AppearanceState state;
  const _Workspace(this.state);
  bool get ar => state.draft.language == 'ar';
  String t(String a, String e) => ar ? a : e;
  Future<void> _leave(BuildContext context, [String? path]) async {
    final bloc = context.read<AppearanceBloc>();
    if (bloc.state.busy) return;
    if (bloc.state.dirty) {
      final discard = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(t('تجاهل التغييرات؟', 'Discard changes?')),
          content: Text(
            t('لم تُحفظ تعديلات المظهر.', 'Your changes have not been saved.'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(t('متابعة التعديل', 'Keep editing')),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(t('تجاهل', 'Discard')),
            ),
          ],
        ),
      );
      if (discard != true || !context.mounted) return;
      bloc.add(const DiscardAppearance());
      await WidgetsBinding.instance.endOfFrame;
    }
    if (!context.mounted) return;
    if (path != null) {
      context.go(path);
      return;
    }
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      context.go('/home');
    }
  }

  void _options(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const DeviceOptionsPage()));
  }

  Widget _menu(BuildContext context, {BuildContext? sheetContext}) {
    final c = Theme.of(context).colorScheme;
    final rows = [
      (
        Icons.storefront_outlined,
        t('بيانات المتجر', 'Stores'),
        c.primary,
        '/stores',
      ),
      (Icons.palette_outlined, t('المظهر', 'Appearance'), c.tertiary, ''),
      (Icons.print_outlined, t('الطباعة', 'Printing'), c.secondary, 'printing'),
      (Icons.people_outline, t('المستخدمون', 'Users'), c.tertiary, '/staff'),
      (
        Icons.backup_outlined,
        t('النسخ الاحتياطي', 'Backup'),
        c.primary,
        '/backup',
      ),
      (
        Icons.tune_rounded,
        t('الجهاز والمزامنة', 'Device and sync'),
        c.primary,
        'device',
      ),
    ];
    return Material(
      color: c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: c.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListView.separated(
        shrinkWrap: true,
        padding: const EdgeInsets.all(5),
        itemCount: rows.length,
        separatorBuilder: (_, i) =>
            const Divider(height: 4, indent: 10, endIndent: 10),
        itemBuilder: (_, i) {
          final (icon, label, color, path) = rows[i];
          return ListTile(
            minVerticalPadding: 14,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            tileColor: path.isEmpty ? c.primaryContainer : null,
            leading: Icon(icon, color: color, size: 29),
            trailing: Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: c.onSurfaceVariant,
            ),
            title: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 17,
                color: c.onSurface,
              ),
            ),
            subtitle: path == '/staff'
                ? Text(t('الحساب والأدوار والصلاحيات', 'Account and roles'))
                : path == 'printing'
                ? Text(
                    t(
                      'إعدادات الفاتورة والطباعة',
                      'Receipt and printing settings',
                    ),
                  )
                : null,
            onTap: () {
              if (sheetContext != null) {
                Navigator.of(sheetContext).pop();
              }
              if (path == 'printing') {
                context.push<void>('/pos/settings/printing');
                return;
              }
              if (path.isEmpty) return;
              if (path == 'device') {
                _options(context);
                return;
              }
              if (path == '/backup') {
                context.push('/backup');
                return;
              }
              _leave(context, path);
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return PopScope(
      canPop: !state.dirty && !state.busy,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !state.busy) _leave(context);
      },
      child: Scaffold(
        backgroundColor: c.surfaceContainerLowest,
        body: SafeArea(
          child: AbsorbPointer(
            absorbing: state.busy,
            child: LayoutBuilder(
              builder: (context, size) {
                final showSidebar = size.maxWidth >= 1080;
                final contentWidth =
                    size.maxWidth - (showSidebar ? StoreSidebar.width + 1 : 0);
                final wide = contentWidth >= 820;
                return Row(
                  children: [
                    if (showSidebar) ...[
                      SizedBox(
                        width: StoreSidebar.width,
                        child: StoreSidebar(
                          current: sections.firstWhere(
                            (section) =>
                                section.items.first.path == '/manage/settings',
                          ),
                          english: !ar,
                          onNavigate: (path) {
                            if (path != '/manage/settings') {
                              _leave(context, path);
                            }
                          },
                        ),
                      ),
                      const VerticalDivider(width: 1),
                    ],
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: wide ? 18 : 12,
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              height: wide ? 82 : 60,
                              child: Row(
                                children: [
                                  if (!wide)
                                    IconButton(
                                      icon: const Icon(Icons.menu_rounded),
                                      tooltip: t('الإعدادات', 'Settings'),
                                      onPressed: () =>
                                          showModalBottomSheet<void>(
                                            context: context,
                                            useSafeArea: true,
                                            builder: (sheetCtx) =>
                                                Directionality(
                                                  textDirection: ar
                                                      ? TextDirection.rtl
                                                      : TextDirection.ltr,
                                                  child: _menu(
                                                    context,
                                                    sheetContext: sheetCtx,
                                                  ),
                                                ),
                                          ),
                                    ),
                                  Expanded(
                                    child: Text(
                                      wide
                                          ? t('الإعدادات', 'Settings')
                                          : t('المظهر', 'Appearance'),
                                      textAlign: wide
                                          ? TextAlign.start
                                          : TextAlign.center,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w900,
                                        fontSize: wide ? 29 : 22,
                                      ),
                                    ),
                                  ),
                                  if (state.dirty)
                                    IconButton(
                                      key: const ValueKey('discard'),
                                      tooltip: t(
                                        'استعادة المحفوظ',
                                        'Reset changes',
                                      ),
                                      onPressed: () => context
                                          .read<AppearanceBloc>()
                                          .add(const DiscardAppearance()),
                                      icon: const Icon(Icons.undo_rounded),
                                    ),
                                  if (wide)
                                    IconButton(
                                      tooltip: t(
                                        'الجهاز والمزامنة',
                                        'Device and sync',
                                      ),
                                      onPressed: () => _options(context),
                                      icon: const Icon(Icons.sync_rounded),
                                    ),
                                  IconButton(
                                    tooltip: t('رجوع', 'Back'),
                                    onPressed: () => _leave(context),
                                    icon: const Icon(
                                      Icons.arrow_back_rounded,
                                      textDirection: TextDirection.ltr,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (wide) ...[
                                    SizedBox(
                                      width: (contentWidth * .235)
                                          .clamp(240.0, 300.0)
                                          .toDouble(),
                                      child: _menu(context),
                                    ),
                                    const SizedBox(width: 16),
                                  ],
                                  Expanded(
                                    child: Center(
                                      child: ConstrainedBox(
                                        constraints: const BoxConstraints(
                                          maxWidth: 940,
                                        ),
                                        child: SizedBox.expand(
                                          child: AppearancePanel(state),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
