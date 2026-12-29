import 'package:dartz/dartz.dart';
import 'package:raff_app/core/network/api_error_handler.dart';
import 'package:raff_app/features/Items/data/models/items_model.dart';

abstract class ItemsRepo {
  Future<Either<ApiErrorHandler, List<ItemsModel>>> getMyItems(String categoryID);
}
