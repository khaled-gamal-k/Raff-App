import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/category.dart';
import '../../data/repos/home_repo.dart';

part 'category_state.dart';
part 'category_cubit.freezed.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit(this._homeRepo) : super(const CategoryState.initial());
  final HomeRepo _homeRepo;

  Future<void> fetchCategories() async {
    emit(const CategoryState.loading());
    final result = await _homeRepo.getCategories();
    result.fold(
      (failure) => emit(CategoryState.error(failure.message)),
      (categories) => emit(CategoryState.loaded(categories)),
    );
  }
}
