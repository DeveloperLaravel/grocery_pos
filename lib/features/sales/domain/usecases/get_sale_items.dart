import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../entities/sale_item.dart';
import '../repositories/sales_repository.dart';

@injectable
class GetSaleItems {
  final SalesRepository repository;
  GetSaleItems(this.repository);

  Future<Either<Exception, List<SaleItem>>> call(int saleId) =>
      repository.getItemsBySaleId(saleId);
}
