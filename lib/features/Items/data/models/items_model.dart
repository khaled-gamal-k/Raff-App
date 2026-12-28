import 'package:json_annotation/json_annotation.dart';

part 'items_model.g.dart';

@JsonSerializable(fieldRename: .snake)
class ItemsModel {
  String? id;
  String? userId;
  String? categoryId;
  String? title;
  String? description;
  String? coverUrl;
  String? status;
  int? rating;
  String? note;
  String? externalId;
  String? externalSource;
  DateTime? createdAt;
  List<String>? genres;

  ItemsModel({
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
  });

  factory ItemsModel.fromJson(Map<String, dynamic> json) => _$ItemsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ItemsModelToJson(this);
}

enum ItemType { movies, anime, games, books }
