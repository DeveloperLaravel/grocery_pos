import 'navigation/menu_editor.dart';
import 'navigation/menu_order.dart';
import 'di/injection.dart' show getIt;
import '../features/store_launch/domain/usecases/store_actions.dart';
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
import '../features/system/data_management/data_management.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) =>
        AppearanceBloc(AppSettingsScope.read(context), autoSave: true),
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
              data: AppSettingsScope.of(
                context,
              ).applyDensity(AppTheme.tinted(a.accent.ink, brightness)),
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

class _Workspace extends StatefulWidget {
  final AppearanceState state;
  const _Workspace(this.state);
  @override
  State<_Workspace> createState() => _WorkspaceState();
}

class _WorkspaceState extends State<_Workspace> {
  bool _leaving = false;
  AppearanceState get state => widget.state;
  bool get ar => state.draft.language == 'ar';
  String t(String a, String e) => ar ? a : e;
  bool get _manager =>
      getIt.isRegistered<StoreActions>() && getIt<StoreActions>().isManager;

  Future<void> _leave(BuildContext context, [String? path]) async {
    if (_leaving) return;
    final bloc = context.read<AppearanceBloc>();
    final router = GoRouter.of(context);
    final initialPath = GoRouterState.of(context).uri.path;
    final originalUri = router.routeInformationProvider.value.uri;
    setState(() => _leaving = true);
    try {
      final ok = await bloc.flush();
      if (!mounted ||
          !context.mounted ||
          bloc.isClosed ||
          router.routeInformationProvider.value.uri != originalUri) {
        return;
      }
      if (!ok) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                t(
                  'تعذّر حفظ المظهر. أعد المحاولة قبل المغادرة.',
                  'Could not save appearance. Retry before leaving.',
                ),
              ),
            ),
          );
        return;
      }
      if (path == 'pos-settings') {
        router.push<void>('/pos/settings/choose');
      } else if (path == 'registers') {
        router.push<void>('/pos/settings/drawers');
      } else if (path == 'terminals') {
        router.push<void>('/pos');
      } else if (path == '/pos') {
        router.push<void>('/pos/start');
      } else if (path == 'manage-data') {
        await showDataManagement(context);
      } else if (path == 'printing') {
        router.push<void>('/pos/settings/printing');
      } else if (path == 'device') {
        _options(context);
      } else if (path == 'arrange') {
        final buttons = _buttons(context);
        await editMenus(context, {
          for (final item in buttons) item.$4: (item.$1, item.$2),
        });
      } else if (path != null) {
        if (path != initialPath) router.go(path);
      } else if (initialPath == '/settings' && router.canPop()) {
        router.pop();
      } else {
        router.go('/home');
      }
    } finally {
      if (mounted) setState(() => _leaving = false);
    }
  }

  void _options(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const DeviceOptionsPage()));
  }

  List<(IconData, String, Color, String)> _buttons(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return [
      (
        Icons.storefront_outlined,
        t('المتجر والمخازن', 'Store and inventory sites'),
        c.primary,
        '/stores',
      ),
      if (_manager)
        (Icons.devices, t('أجهزة البيع', 'Terminals'), c.primary, 'terminals'),
      if (_manager)
        (
          Icons.payments_outlined,
          t('الصناديق', 'Cash drawers'),
          c.primary,
          'registers',
        ),
      if (_manager)
        (
          Icons.point_of_sale,
          t('إعدادات نقطة البيع', 'Point of sale settings'),
          c.primary,
          'pos-settings',
        ),
      (Icons.print_outlined, t('الطباعة', 'Printing'), c.secondary, 'printing'),
      (Icons.people_outline, t('المستخدمون', 'Users'), c.tertiary, '/staff'),
      (
        Icons.swap_vert_rounded,
        t('ترتيب القوائم', 'Arrange menus'),
        c.primary,
        'arrange',
      ),
      if (_manager)
        (
          Icons.admin_panel_settings_outlined,
          t('إدارة البيانات', 'Data management'),
          c.error,
          'manage-data',
        ),
      (
        Icons.tune_rounded,
        t('الجهاز والمزامنة', 'Device and sync'),
        c.primary,
        'device',
      ),
    ];
  }

  Widget _menu(BuildContext context, {BuildContext? sheetContext}) {
    final c = Theme.of(context).colorScheme;
    final rows = _buttons(context);
    final order = currentMenu.shortcuts;
    rows.sort((a, b) => order.indexOf(a.$4).compareTo(order.indexOf(b.$4)));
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
            subtitle: path == 'arrange'
                ? Text(t('السحب والإفلات', 'Drag and drop'))
                : path == '/staff'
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
      canPop:
          !state.dirty &&
          !state.busy &&
          !_leaving &&
          state.status != SaveStatus.failed,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !_leaving) _leave(context);
      },
      child: Scaffold(
        backgroundColor: c.surfaceContainerLowest,
        body: SafeArea(
          child: AbsorbPointer(
            absorbing: _leaving,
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
                                      onPressed: () {
                                        showModalBottomSheet<void>(
                                          context: context,
                                          useSafeArea: true,
                                          builder: (sheetCtx) => Directionality(
                                            textDirection: ar
                                                ? TextDirection.rtl
                                                : TextDirection.ltr,
                                            child: _menu(
                                              context,
                                              sheetContext: sheetCtx,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  Expanded(
                                    child: Text(
                                      t('الإعدادات', 'Settings'),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: wide
                                          ? TextAlign.start
                                          : TextAlign.center,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w900,
                                        fontSize: wide ? 29 : 22,
                                      ),
                                    ),
                                  ),
                                  if (state.busy)
                                    const SizedBox.square(
                                      dimension: 19,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  else if (state.status == SaveStatus.failed ||
                                      state.status == SaveStatus.conflict)
                                    IconButton(
                                      tooltip: t('إعادة الحفظ', 'Retry save'),
                                      onPressed: () => context
                                          .read<AppearanceBloc>()
                                          .add(const SaveAppearance()),
                                      icon: Icon(
                                        Icons.cloud_off_outlined,
                                        color: c.error,
                                      ),
                                    )
                                  else
                                    Tooltip(
                                      message: t(
                                        'الحفظ التلقائي مفعّل',
                                        'Autosave enabled',
                                      ),
                                      child: Icon(
                                        Icons.check_circle_outline,
                                        color: c.primary,
                                      ),
                                    ),
                                  if (wide)
                                    IconButton(
                                      tooltip: t(
                                        'الجهاز والمزامنة',
                                        'Device and sync',
                                      ),
                                      onPressed: () =>
                                          _leave(context, 'device'),
                                      icon: const Icon(Icons.sync_rounded),
                                    ),
                                  IconButton(
                                    tooltip: t('رجوع', 'Back'),
                                    onPressed: () => _leave(context),
                                    icon: const Icon(Icons.arrow_back_rounded),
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
                                          child: AbsorbPointer(
                                            absorbing:
                                                state.status ==
                                                    SaveStatus.failed ||
                                                state.status ==
                                                    SaveStatus.conflict,
                                            child: AppearancePanel(state),
                                          ),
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
