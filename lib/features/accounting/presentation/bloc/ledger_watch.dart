import 'dart:async';
import 'package:fpdart/fpdart.dart';

/// Only the latest request may attach a listener, even if cancellation is slow.
final class LedgerWatch<T> {
  StreamSubscription<Either<String, List<T>>>? _active;
  int _generation = 0;
  bool _closed = false;

  Future<void> start({
    required Stream<Either<String, List<T>>> Function() open,
    required void Function(List<T>) onRows,
    required void Function() onFailure,
  }) async {
    if (_closed) return;
    final token = ++_generation;
    bool current() => !_closed && token == _generation;
    final previous = _active;
    _active = null;
    try {
      await previous?.cancel();
      if (!current()) return;
      _active = open().listen(
        (result) {
          if (current()) result.fold((_) => onFailure(), onRows);
        },
        onError: (Object _) {
          if (current()) onFailure();
        },
      );
    } catch (_) {
      if (current()) onFailure();
    }
  }

  Future<void> close() async {
    _closed = true;
    await _active?.cancel();
    _active = null;
  }
}
