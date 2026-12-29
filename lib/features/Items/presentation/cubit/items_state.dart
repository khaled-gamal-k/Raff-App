part of 'items_cubit.dart';

@freezed
class ItemsState with _$ItemsState {
  const factory ItemsState.initial() = _Initial;
  const factory ItemsState.loading() = _Loading;
  const factory ItemsState.loadedMyItems(List<ItemsModel> items) = _LoadedMyItems;
  const factory ItemsState.error(String message) = _Error;
}
