import 'package:json_annotation/json_annotation.dart';

part 'category.g.dart';

@JsonSerializable()
class Category {
  final String? id;
  final String? userId;
  final String? categoryName;
  final String? categoryImg;
  final String? createdAt;
  final int? backlogCount;
  final int? inProgressCount;
  final int? finishedCount;
  final int? droppedCount;

  const Category({
    this.id,
    this.userId,
    this.categoryName,
    this.categoryImg,
    this.createdAt,
    this.backlogCount,
    this.inProgressCount,
    this.finishedCount,
    this.droppedCount,
  });

  factory Category.fromJson(json) => _$CategoryFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}
