import 'package:json_annotation/json_annotation.dart';

part 'genre.g.dart';

@JsonSerializable(createToJson: false, fieldRename: .snake)
class Genre {
  final int? id;
  final String? name;
  final String? slug;

 const Genre({this.id, this.name, this.slug});

  factory Genre.fromJson(Map<String, dynamic> json) => _$GenreFromJson(json);
}
