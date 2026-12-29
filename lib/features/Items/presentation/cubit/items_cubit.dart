import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/items_model.dart';
import '../../domain/repos/items_repo.dart';

part 'items_state.dart';
part 'items_cubit.freezed.dart';

class ItemsCubit extends Cubit<ItemsState> {
  ItemsCubit(this._items) : super(const ItemsState.initial());
  final ItemsRepo _items;

  Future<void> fetchMyItems(String categoryID) async {
    emit(const ItemsState.loading());
    final result = await _items.getMyItems(categoryID);
    if (isClosed) return;
    result.fold(
      (failure) => emit(ItemsState.error(failure.message)),
      (items) => emit(ItemsState.loadedMyItems(items)),
    );
  }
}
