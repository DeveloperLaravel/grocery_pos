import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_bloc.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_event.dart';
import 'package:grocery_pos/features/master_data/brands/presentation/bloc/brand_bloc.dart';
import 'package:grocery_pos/features/master_data/categories/presentation/bloc/category_bloc.dart';
import 'package:grocery_pos/features/master_data/products/presentation/pages/product_form_page.dart';
import 'package:grocery_pos/features/master_data/products/product_units/presentation/pages/product_units_pages.dart';
import 'package:grocery_pos/features/master_data/products/product_units/presentation/bloc/product_units_bloc.dart';
import 'package:grocery_pos/features/master_data/products/product_images/presentation/pages/product_images_page.dart';
import 'package:grocery_pos/features/master_data/products/product_images/presentation/bloc/product_images_bloc.dart';
import 'package:grocery_pos/features/master_data/barcodes/presentation/pages/product_barcodes_page.dart';
import 'package:grocery_pos/features/master_data/barcodes/presentation/bloc/product_barcodes_bloc.dart';

Future<T?> panel<T>(
  BuildContext context,
  Widget child, {
  double width = 800,
  bool side = false,
  double? editorHeight,
}) => showDialog<T>(
  context: context,
  barrierDismissible: side,
  builder: (dialogContext) {
    if (editorHeight != null && MediaQuery.sizeOf(dialogContext).width < 600) {
      return Dialog.fullscreen(child: child);
    }
    return Dialog(
    alignment: side ? AlignmentDirectional.centerEnd : Alignment.center,
    clipBehavior: Clip.antiAlias,
    insetPadding: EdgeInsets.all(side ? 0 : 20),
    child: SizedBox(width: width, height: editorHeight, child: child),
    );
  },
);
Future<void> productEditor(BuildContext context, [int? id]) =>
    _showEditor(context, id, false);

Future<void> advancedEditor(BuildContext context) =>
    _showEditor(context, null, true);

Future<void> _showEditor(BuildContext context, int? id, bool advanced) => panel<void>(
  context,
  width: advanced || id != null ? 1040 : 820,
  editorHeight: advanced || id != null ? 660 : 580,
  MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (_) {
          final bloc = getIt<ProductsBloc>();
          if (id != null) bloc.add(ProductsEvent.getById(id: id));
          return bloc;
        },
      ),
      BlocProvider(create: (_) => getIt<CategoryBloc>()),
      BlocProvider(create: (_) => getIt<BrandBloc>()),
    ],
    child: advanced ? const AdvancedProductFormPage() : ProductFormPage(productId: id),
  ),
);
Future<void> unitEditor(BuildContext context, int id, String name) async {
  await editUnitsResult(context, id, name);
}

Future<int?> editUnitsResult(BuildContext context, int id, String name) =>
    panel<int>(
      context,
      ProductUnitsPage(
        productId: id,
        productName: name,
        bloc: getIt<ProductUnitsBloc>(),
      ),
      width: 1050,
    );
Future<void> imageEditor(BuildContext context, int id) => panel<void>(
  context,
  ProductImagesPage(productId: id, bloc: getIt<ProductImagesBloc>()),
  width: 1000,
);
Future<void> barcodeEditor(BuildContext context, int id, String name) =>
    panel<void>(
      context,
      BlocProvider(
        create: (_) => getIt<ProductBarcodesBloc>(),
        child: ProductBarcodesPage(productId: id, productName: name),
      ),
      width: 1000,
    );
