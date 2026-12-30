import 'package:grocery_pos/features/master_data/products/presentation/widgets/unit_text.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/repack.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/catalog.dart';
import '../../../presentation/widgets/pack_editor.dart';
import '../bloc/product_units_bloc.dart';

part 'convert_dialog.dart';

class ProductUnitsPage extends StatelessWidget {
  final int productId;
  final String productName;
  final ProductUnitsBloc bloc;
  const ProductUnitsPage({
    super.key,
    required this.productId,
    required this.bloc,
    this.productName = '',
  });
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => bloc,
    child: _Workspace(productId, productName),
  );
}

class _Workspace extends StatefulWidget {
  final int id;
  final String name;
  const _Workspace(this.id, this.name);
  @override
  State<_Workspace> createState() => _WorkspaceState();
}

class _WorkspaceState extends State<_Workspace> {
  late final bloc = context.read<ProductUnitsBloc>();
  late Future<ProductOptions> data = bloc.options(widget.id);
  List<PackDraft>? edited;
  bool saving = false;
  Future<void> save(List<PackDraft> packs) async {
    if (saving) return;
    setState(() => saving = true);
    try {
      await bloc.savePacks(widget.id, packs);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(trUnit(context, 'تم حفظ الوحدات', 'Units saved')),
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(unitFailure(context, e))));
      }
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        trUnit(context, 'وحدات ${widget.name}', 'Units • ${widget.name}'),
      ),
    ),
    body: FutureBuilder<ProductOptions>(
      future: data,
      builder: (context, s) {
        if (s.hasError) {
          return Center(
            child: TextButton(
              onPressed: () => setState(() => data = bloc.options(widget.id)),
              child: Text(
                trUnit(
                  context,
                  'تعذر التحميل • إعادة المحاولة',
                  'Loading failed • Retry',
                ),
              ),
            ),
          );
        }
        if (!s.hasData) return const Center(child: CircularProgressIndicator());
        final o = s.requireData, packs = edited ?? o.units;
        return PopScope(
          canPop: !saving,
          child: AbsorbPointer(
            absorbing: saving,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (bloc.manager)
                          OutlinedButton.icon(
                            icon: const Icon(Icons.swap_horiz),
                            onPressed: saving || edited != null
                                ? null
                                : () async {
                                    final result = await showDialog<Repack>(
                                      context: context,
                                      builder: (_) => _Convert(
                                        bloc,
                                        widget.id,
                                        o,
                                        widget.name,
                                      ),
                                    );
                                    if (!mounted || result == null || saving) {
                                      return;
                                    }
                                    setState(() => saving = true);
                                    try {
                                      final id = await bloc.convert(result);
                                      if (!mounted) return;
                                      ScaffoldMessenger.of(
                                        // ignore: use_build_context_synchronously
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            trUnit(
                                              // ignore: use_build_context_synchronously
                                              context,
                                              'تم التحويل إلى المنتج رقم $id',
                                              'Converted to product #$id',
                                            ),
                                          ),
                                        ),
                                      );
                                      // ignore: use_build_context_synchronously
                                      Navigator.pop(context, id);
                                    } catch (e) {
                                      if (mounted) {
                                        ScaffoldMessenger.of(
                                          // ignore: use_build_context_synchronously
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              // ignore: use_build_context_synchronously
                                              unitFailure(context, e),
                                            ),
                                          ),
                                        );
                                      }
                                    } finally {
                                      if (mounted) {
                                        setState(() => saving = false);
                                      }
                                    }
                                  },
                            label: Text(
                              trUnit(
                                context,
                                'تحويل الوحدة الأساسية',
                                'Convert base unit',
                              ),
                            ),
                          ),
                        if (edited != null)
                          Text(
                            trUnit(
                              context,
                              'احفظ الوحدات قبل التحويل',
                              'Save units before conversion',
                            ),
                          ),
                        if (bloc.manager && o.untouched && packs.length > 1)
                          DropdownButtonFormField<int>(
                            initialValue: packs.indexWhere((u) => u.base),
                            decoration: InputDecoration(
                              labelText: trUnit(
                                context,
                                'الوحدة الأساسية • معامل 1',
                                'Base unit • Factor 1',
                              ),
                            ),
                            items: [
                              for (final (i, u) in packs.indexed)
                                if (u.active && u.factor == 1)
                                  DropdownMenuItem(
                                    value: i,
                                    child: Text(u.name),
                                  ),
                            ],
                            onChanged: (index) {
                              if (index != null) {
                                setState(
                                  () => edited = [
                                    for (final (i, u) in packs.indexed)
                                      u.asBase(i == index),
                                  ],
                                );
                              }
                            },
                          ),
                        if (!o.untouched)
                          Text(
                            trUnit(
                              context,
                              'الوحدة الأساسية ومعاملات الوحدات السابقة محمية لوجود حركات.',
                              'Existing movements lock the base unit and saved conversion factors.',
                            ),
                          ),
                        PackEditor(
                          packs: packs,
                          type: o.type,
                          decimal: o.decimal,
                          locked: !o.untouched,
                          balance: o.balances.values.fold<double>(
                            0,
                            (a, b) => a + b,
                          ),
                          changed: (v) => setState(() => edited = v),
                        ),
                      ],
                    ),
                  ),
                ),
                SafeArea(
                  child: OverflowBar(
                    children: [
                      TextButton(
                        onPressed: saving ? null : () => Navigator.pop(context),
                        child: Text(trUnit(context, 'إلغاء', 'Cancel')),
                      ),
                      FilledButton(
                        onPressed: saving || edited == null
                            ? null
                            : () => save(packs),
                        child: Text(
                          saving
                              ? trUnit(context, 'جارٍ الحفظ', 'Saving…')
                              : trUnit(context, 'حفظ الوحدات', 'Save units'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
