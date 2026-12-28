import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/catalog.dart';
import '../../../presentation/widgets/pack_editor.dart';
import '../bloc/product_units_bloc.dart';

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
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('تم حفظ الوحدات')));
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('وحدات ${widget.name}')),
    body: FutureBuilder<ProductOptions>(
      future: data,
      builder: (context, s) {
        if (s.hasError) {
          return Center(
            child: TextButton(
              onPressed: () => setState(() => data = bloc.options(widget.id)),
              child: const Text('تعذر التحميل • إعادة المحاولة'),
            ),
          );
        }
        if (!s.hasData) return const Center(child: CircularProgressIndicator());
        final o = s.requireData, packs = edited ?? o.units;
        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (o.untouched && packs.length > 1)
                      DropdownButtonFormField<int>(
                        initialValue: packs.indexWhere((u) => u.base),
                        decoration: const InputDecoration(
                          labelText: 'الوحدة الأساسية • معامل 1',
                        ),
                        items: [
                          for (final (i, u) in packs.indexed)
                            if (u.active && u.factor == 1)
                              DropdownMenuItem(value: i, child: Text(u.name)),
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
                      const Text(
                        'الوحدة الأساسية ومعاملات الوحدات السابقة محمية لوجود حركات.',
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
                    child: const Text('إلغاء'),
                  ),
                  FilledButton(
                    onPressed: saving || edited == null
                        ? null
                        : () => save(packs),
                    child: Text(saving ? 'جارٍ الحفظ' : 'حفظ الوحدات'),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    ),
  );
}
