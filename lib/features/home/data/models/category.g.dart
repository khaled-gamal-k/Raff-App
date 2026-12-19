// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
  categoryId: json['category_id'] as String?,
  categoryName: json['category_name'] as String?,
  categoryImage: json['category_image'] as String?,
  backlogCount: (json['backlog_count'] as num?)?.toInt(),
  inProgressCount: (json['in_progress_count'] as num?)?.toInt(),
  finishedCount: (json['finished_count'] as num?)?.toInt(),
  droppedCount: (json['dropped_count'] as num?)?.toInt(),
);

Map<String, dynamic> _$CategoryToJson(Category instance) => <String, dynamic>{
  'category_id': instance.categoryId,
  'category_name': instance.categoryName,
  'category_image': instance.categoryImage,
  'backlog_count': instance.backlogCount,
  'in_progress_count': instance.inProgressCount,
  'finished_count': instance.finishedCount,
  'dropped_count': instance.droppedCount,
};
