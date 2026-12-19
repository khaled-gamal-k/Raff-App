import 'package:dartz/dartz.dart';
import 'package:raff_app/core/network/api_error_handler.dart';

import '../models/category.dart';

abstract class HomeRepo {
  Future<Either<ServerFailure, List<Category>>> getCategories();
  Future<List<String>> getItemsByCategory(String category);
}
