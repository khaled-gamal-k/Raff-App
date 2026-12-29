// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GameModel _$GameModelFromJson(Map<String, dynamic> json) => GameModel(
  id: (json['id'] as num?)?.toInt(),
  slug: json['slug'] as String?,
  name: json['name'] as String?,
  released: json['released'] as String?,
  backgroundImage: json['background_image'] as String?,
  rating: (json['rating'] as num?)?.toDouble(),
  parentPlatforms: (json['parent_platforms'] as List<dynamic>?)
      ?.map((e) => ParentPlatform.fromJson(e as Map<String, dynamic>))
      .toList(),
  genres: (json['genres'] as List<dynamic>?)
      ?.map((e) => Genre.fromJson(e as Map<String, dynamic>))
      .toList(),
);
