
import 'package:fpdart/fpdart.dart';

import '../entities/price_list.dart';

abstract class PriceListRepository {
  Future<Either<String, List<PriceList>>> getAll();

  Stream<List<PriceList>> watchAll();

  Future<Either<String, List<PriceList>>> getActiveLists();

  Future<Either<String, PriceList?>> getById(int id);

  Future<Either<String, PriceList?>> getByCode(String code);

  Future<Either<String, PriceList?>> getDefault();

  Future<Either<String, List<PriceList>>> getByCustomer(
    int customerId,
  );

  Future<Either<String, List<PriceList>>> search(String query);

  Future<Either<String, int>> create(PriceList priceList);

  Future<Either<String, bool>> update(
    int id,
    PriceList priceList,
  );

  Future<Either<String, bool>> setDefault(int id);

  Future<Either<String, bool>> setActive(
    int id,
    bool active,
  );

  Future<Either<String, bool>> delete(int id);
}
