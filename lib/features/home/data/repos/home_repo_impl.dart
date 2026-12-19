import 'package:dartz/dartz.dart';
import 'package:raff_app/core/network/supabase_service.dart';

import '../../../../core/network/api_error_handler.dart';
import '../models/category.dart';
import 'home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  HomeRepoImpl(this._supabase);
  final SupabaseService _supabase;

  @override
  Future<Either<ServerFailure, List<Category>>> getCategories() async {
    try {
      final categories = await _supabase.getCategories();
      return Right(categories?.map((c) => Category.fromJson(c)).toList() ?? []);
    } catch (e) {
      return Left(ServerFailure.from(e));
    }
  }

  @override
  Future<List<String>> getItemsByCategory(String category) {
    // Implementation for fetching items by category
    throw UnimplementedError();
  }
}
