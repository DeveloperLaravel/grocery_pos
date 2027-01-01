import 'dart:async';
import 'package:fpdart/fpdart.dart';

/// Never pass SQL, file locations or exception messages to the presentation layer.
String ledgerStorageError(Object error, StackTrace trace) =>
    'تعذرت عملية المحاسبة';

Stream<Either<String, List<T>>> watchLedger<M, T>(
  Stream<List<M>> Function() open,
  T Function(M) map,
) {
  try {
    return open()
        .map((rows) => List<T>.unmodifiable(rows.map(map)))
        .transform(
          StreamTransformer<List<T>, Either<String, List<T>>>.fromHandlers(
            handleData: (rows, sink) => sink.add(Either.right(rows)),
            handleError: (error, trace, sink) =>
                sink.add(Either.left(ledgerStorageError(error, trace))),
          ),
        );
  } catch (error, trace) {
    return Stream.value(Either.left(ledgerStorageError(error, trace)));
  }
}
