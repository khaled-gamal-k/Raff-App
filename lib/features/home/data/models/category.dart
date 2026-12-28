import 'package:json_annotation/json_annotation.dart';

part 'category.g.dart';

@JsonSerializable(fieldRename: .snake)
class Category {
  final String? categoryId;
  final String? categoryName;
  final String? categoryImage;
  final int? backlogCount;
  final int? inProgressCount;
  final int? finishedCount;
  final int? droppedCount;

  const Category({
    this.categoryId,
    this.categoryName,
    this.categoryImage,
    this.backlogCount,
    this.inProgressCount,
    this.finishedCount,
    this.droppedCount,
  });

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}
