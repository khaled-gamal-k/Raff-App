// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
  id: json['id'] as String?,
  userId: json['userId'] as String?,
  categoryName: json['categoryName'] as String?,
  categoryImg: json['categoryImg'] as String?,
  createdAt: json['createdAt'] as String?,
  backlogCount: (json['backlogCount'] as num?)?.toInt(),
  inProgressCount: (json['inProgressCount'] as num?)?.toInt(),
  finishedCount: (json['finishedCount'] as num?)?.toInt(),
  droppedCount: (json['droppedCount'] as num?)?.toInt(),
);

Map<String, dynamic> _$CategoryToJson(Category instance) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'categoryName': instance.categoryName,
  'categoryImg': instance.categoryImg,
  'createdAt': instance.createdAt,
  'backlogCount': instance.backlogCount,
  'inProgressCount': instance.inProgressCount,
  'finishedCount': instance.finishedCount,
  'droppedCount': instance.droppedCount,
};
