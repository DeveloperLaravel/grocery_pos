import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/product_image.dart';
import '../../domain/usecases/delete_product_image.dart';
import '../../domain/usecases/get_product_images.dart';
import '../../domain/usecases/insert_product_image.dart';
import '../../domain/usecases/set_primary_product_image.dart';
import '../../domain/usecases/update_product_image.dart';
import '../../domain/usecases/watch_product_images.dart';
import 'product_images_event.dart';
import 'product_images_state.dart';

@injectable
class ProductImagesBloc extends Bloc<ProductImagesEvent, ProductImagesState> {
  final GetProductImages _getProductImages;
  final WatchProductImages _watchProductImages;
  final InsertProductImage _insertProductImage;
  final UpdateProductImage _updateProductImage;
  final SetPrimaryProductImage _setPrimaryProductImage;
  final DeleteProductImage _deleteProductImage;

  StreamSubscription<List<ProductImage>>? _subscription;

  int? _currentProductId;
  int _requestGeneration = 0;

  ProductImagesBloc(
    this._getProductImages,
    this._watchProductImages,
    this._insertProductImage,
    this._updateProductImage,
    this._setPrimaryProductImage,
    this._deleteProductImage,
  ) : super(const ProductImagesState.initial()) {
    on<ProductImagesEvent>(
      _onEvent,
      transformer: (events, mapper) => events.asyncExpand(mapper),
    );
  }

  Future<void> _onEvent(
    ProductImagesEvent event,
    Emitter<ProductImagesState> emit,
  ) async {
    switch (event) {
      case LoadProductImages():
        await _onLoad(event, emit);
      case WatchProductImagesEvent():
        await _onWatch(event, emit);
      case ProductImagesUpdated():
        _onImagesUpdated(event, emit);
      case InsertProductImageEvent():
        await _onInsert(event, emit);
      case UpdateProductImageEvent():
        await _onUpdate(event, emit);
      case SetPrimaryProductImageEvent():
        await _onSetPrimary(event, emit);
      case DeleteProductImageEvent():
        await _onDelete(event, emit);
      case StopWatchingProductImages():
        await _onStopWatching(emit);
    }
  }

  List<ProductImage> _imagesForProduct(int productId) {
    return state.maybeWhen(
      loaded: (id, images, _, __) => id == productId ? images : const [],
      processing: (id, images, _) => id == productId ? images : const [],
      error: (_, images, id) => id == productId ? images : const [],
      orElse: () => const [],
    );
  }

  int? get _stateProductId {
    return state.maybeWhen(
      loaded: (id, _, __, ___) => id,
      processing: (id, _, __) => id,
      loading: (id) => id,
      error: (_, __, id) => id,
      orElse: () => _currentProductId,
    );
  }

  void _emitLoaded({
    required Emitter<ProductImagesState> emit,
    required int productId,
    required List<ProductImage> images,
    bool isWatching = false,
    bool isProcessing = false,
  }) {
    _currentProductId = productId;
    emit(ProductImagesState.loaded(
      productId: productId,
      images: images,
      isWatching: isWatching,
      isProcessing: isProcessing,
    ));
  }

  void _emitError(
    Emitter<ProductImagesState> emit,
    String message, {
    int? productId,
    List<ProductImage>? images,
  }) {
    final id = productId ?? _stateProductId;
    emit(ProductImagesState.error(
      message: message,
      images: images ?? (id == null ? const [] : _imagesForProduct(id)),
      productId: id,
    ));
  }

  Future<void> _onLoad(
    LoadProductImages event,
    Emitter<ProductImagesState> emit,
  ) async {
    final requestGeneration = ++_requestGeneration;
    final previousImages = _imagesForProduct(event.productId);
    final isWatching =
        _subscription != null && _currentProductId == event.productId;
    if (!isWatching) {
      await _subscription?.cancel();
      _subscription = null;
    }

    _currentProductId = event.productId;

    emit(ProductImagesState.loading(
      productId: event.productId,
    ));

    final result = await _getProductImages(event.productId);

    if (isClosed || requestGeneration != _requestGeneration) return;

    result.match(
      (failure) => _emitError(
        emit,
        failure,
        productId: event.productId,
        images: previousImages,
      ),
      (images) => _emitLoaded(
        emit: emit,
        productId: event.productId,
        images: images,
        isWatching: isWatching,
      ),
    );
  }

  Future<void> _onWatch(
    WatchProductImagesEvent event,
    Emitter<ProductImagesState> emit,
  ) async {
    final requestGeneration = ++_requestGeneration;
    await _subscription?.cancel();
    _subscription = null;

    if (isClosed || requestGeneration != _requestGeneration) return;

    _currentProductId = event.productId;

    final result = _watchProductImages(event.productId);

    if (result.isLeft()) {
      result.match(
        (failure) => _emitError(
          emit,
          failure,
          productId: event.productId,
        ),
        (_) {},
      );
      return;
    }

    final stream = result.getRight().toNullable();

    if (stream == null) {
      _emitError(
        emit,
        'تعذر إنشاء مراقبة الصور',
        productId: event.productId,
      );
      return;
    }

    final currentImages = _imagesForProduct(event.productId);

    _emitLoaded(
      emit: emit,
      productId: event.productId,
      images: currentImages,
      isWatching: true,
    );

    _subscription = stream.listen(
      (images) {
        if (!isClosed && _currentProductId == event.productId) {
          add(ProductImagesEvent.imagesUpdated(
            images: images,
          ));
        }
      },
      onError: (Object error, StackTrace stackTrace) {
        if (!isClosed) {
          addError(error, stackTrace);
        }
      },
    );
  }

  void _onImagesUpdated(
    ProductImagesUpdated event,
    Emitter<ProductImagesState> emit,
  ) {
    final productId = _currentProductId;
    if (productId == null) return;

    _emitLoaded(
      emit: emit,
      productId: productId,
      images: event.images,
      isWatching: true,
    );
  }

  Future<void> _onInsert(
    InsertProductImageEvent event,
    Emitter<ProductImagesState> emit,
  ) async {
    final productId = event.image.productId;
    final previousImages = _imagesForProduct(productId);

    emit(ProductImagesState.processing(
      productId: productId,
      images: previousImages,
      operation: 'insert',
    ));

    final result = await _insertProductImage(event.image);

    if (isClosed) return;

    result.match(
      (failure) => _emitError(
        emit,
        failure,
        productId: productId,
      ),
      (_) {
        _emitLoaded(
          emit: emit,
          productId: productId,
          images: _imagesForProduct(productId),
          isWatching: _subscription != null,
        );
      },
    );

    if (_subscription == null && result.isRight()) {
      add(ProductImagesEvent.load(productId: productId));
    }
  }

  Future<void> _onUpdate(
    UpdateProductImageEvent event,
    Emitter<ProductImagesState> emit,
  ) async {
    final productId = event.image.productId;
    final previousImages = _imagesForProduct(productId);

    emit(ProductImagesState.processing(
      productId: productId,
      images: previousImages,
      operation: 'update',
    ));

    final result = await _updateProductImage(event.image);

    if (isClosed) return;

    result.match(
      (failure) => _emitError(
        emit,
        failure,
        productId: productId,
      ),
      (success) {
        if (!success) {
          _emitError(
            emit,
            'لم يتم العثور على الصورة لتحديثها',
            productId: productId,
          );
          return;
        }

        _emitLoaded(
          emit: emit,
          productId: productId,
          images: _imagesForProduct(productId),
          isWatching: _subscription != null,
        );

        if (_subscription == null) {
          add(ProductImagesEvent.load(productId: productId));
        }
      },
    );
  }

  Future<void> _onSetPrimary(
    SetPrimaryProductImageEvent event,
    Emitter<ProductImagesState> emit,
  ) async {
    final previousImages = _imagesForProduct(event.productId);

    emit(ProductImagesState.processing(
      productId: event.productId,
      images: previousImages,
      operation: 'setPrimary',
    ));

    final result = await _setPrimaryProductImage(
      productId: event.productId,
      imageId: event.imageId,
    );

    if (isClosed) return;

    result.match(
      (failure) => _emitError(
        emit,
        failure,
        productId: event.productId,
      ),
      (_) {
        _emitLoaded(
          emit: emit,
          productId: event.productId,
          images: _imagesForProduct(event.productId),
          isWatching: _subscription != null,
        );

        if (_subscription == null) {
          add(ProductImagesEvent.load(
            productId: event.productId,
          ));
        }
      },
    );
  }

  Future<void> _onDelete(
    DeleteProductImageEvent event,
    Emitter<ProductImagesState> emit,
  ) async {
    final productId = _stateProductId;

    if (productId == null) {
      _emitError(emit, 'لم يتم تحديد المنتج');
      return;
    }

    final previousImages = _imagesForProduct(productId);

    emit(ProductImagesState.processing(
      productId: productId,
      images: previousImages,
      operation: 'delete',
    ));

    final result = await _deleteProductImage(event.id);

    if (isClosed) return;

    result.match(
      (failure) => _emitError(
        emit,
        failure,
        productId: productId,
      ),
      (success) {
        if (!success) {
          _emitError(
            emit,
            'لم يتم العثور على الصورة لحذفها',
            productId: productId,
          );
          return;
        }

        _emitLoaded(
          emit: emit,
          productId: productId,
          images: _imagesForProduct(productId),
          isWatching: _subscription != null,
        );

        if (_subscription == null) {
          add(ProductImagesEvent.load(
            productId: productId,
          ));
        }
      },
    );
  }

  Future<void> _onStopWatching(
    Emitter<ProductImagesState> emit,
  ) async {
    ++_requestGeneration;
    await _subscription?.cancel();
    _subscription = null;

    final productId = _stateProductId;

    if (productId != null) {
      _emitLoaded(
        emit: emit,
        productId: productId,
        images: _imagesForProduct(productId),
        isWatching: false,
      );
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
