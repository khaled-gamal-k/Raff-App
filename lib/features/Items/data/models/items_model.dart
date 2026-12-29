import 'package:json_annotation/json_annotation.dart';

part 'items_model.g.dart';

@JsonSerializable(fieldRename: .snake)
class ItemsModel {
  final String? id;
  final String? userId;
  final String? categoryId;
  final String? title;
  final String? description;
  final String? coverUrl;
  final String? posterUrl;
  final String? status;
  final int? rating;
  final String? note;
  final String? externalId;
  final String? externalSource;
  final String? releaseDate;
  final DateTime? createdAt;
  final List<String>? genres;

  const ItemsModel({
    this.id,
    this.userId,
    this.categoryId,
    this.title,
    this.description,
    this.coverUrl,
    this.status,
    this.rating,
    this.note,
    this.externalId,
    this.externalSource,
    this.createdAt,
    this.genres,
    this.releaseDate,
    this.posterUrl,
  });

  factory ItemsModel.fromJson(Map<String, dynamic> json) => _$ItemsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ItemsModelToJson(this);
}

enum ItemType { movies, anime, games, books }
