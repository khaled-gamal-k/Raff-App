// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'items_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItemsModel _$ItemsModelFromJson(Map<String, dynamic> json) => ItemsModel(
  id: json['id'] as String?,
  userId: json['user_id'] as String?,
  categoryId: json['category_id'] as String?,
  title: json['title'] as String?,
  description: json['description'] as String?,
  coverUrl: json['cover_url'] as String?,
  status: json['status'] as String?,
  rating: (json['rating'] as num?)?.toInt(),
  note: json['note'] as String?,
  externalId: json['external_id'] as String?,
  externalSource: json['external_source'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  genres: (json['genres'] as List<dynamic>?)?.map((e) => e as String).toList(),
  releaseDate: json['release_date'] as String?,
  posterUrl: json['poster_url'] as String?,
);

Map<String, dynamic> _$ItemsModelToJson(ItemsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'category_id': instance.categoryId,
      'title': instance.title,
      'description': instance.description,
      'cover_url': instance.coverUrl,
      'poster_url': instance.posterUrl,
      'status': instance.status,
      'rating': instance.rating,
      'note': instance.note,
      'external_id': instance.externalId,
      'external_source': instance.externalSource,
      'release_date': instance.releaseDate,
      'created_at': instance.createdAt?.toIso8601String(),
      'genres': instance.genres,
    };
