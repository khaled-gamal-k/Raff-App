import 'package:dartz/dartz.dart';

import 'package:raff_app/core/network/api_error_handler.dart';

import 'package:raff_app/features/Items/data/models/items_model.dart';

import '../../../../core/network/supabase_service.dart';
import '../../domain/repos/items_repo.dart';

class ItemsRepoImpl implements ItemsRepo {
  final SupabaseService _supabase;

  new(this._supabase);

  @override
  Future<Either<ApiErrorHandler, List<ItemsModel>>> getMyItems(String categoryID) async {
    try {
      final items = await _supabase.getMyItems(categoryID);
      return Right(items?.map((c) => ItemsModel.fromJson(c)).toList() ?? []);
    } catch (e) {
      return Left(ServerFailure.from(e));
    }
  }
}
