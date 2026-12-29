import 'package:json_annotation/json_annotation.dart';

import '../genre.dart';
import 'parent_platform.dart';

part 'game_model.g.dart';

@JsonSerializable(createToJson: false, fieldRename: .snake)
class GameModel {
  final int? id;
  final String? slug;
  final String? name;
  final String? released;
  final String? backgroundImage;
  final double? rating;
  final List<ParentPlatform>? parentPlatforms;
  final List<Genre>? genres;

  const GameModel({
    this.id,
    this.slug,
    this.name,
    this.released,
    this.backgroundImage,
    this.rating,
    this.parentPlatforms,
    this.genres,
  });

  factory GameModel.fromJson(Map<String, dynamic> json) => _$GameModelFromJson(json);
}
