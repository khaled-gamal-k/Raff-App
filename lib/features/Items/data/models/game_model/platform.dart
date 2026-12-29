import 'package:json_annotation/json_annotation.dart';

part 'platform.g.dart';

@JsonSerializable(createToJson: false, fieldRename: .snake)
class Platform {
  final int? id;
  final String? name;
  final String? slug;

  const Platform({this.id, this.name, this.slug});

  factory Platform.fromJson(Map<String, dynamic> json) => _$PlatformFromJson(json);
}
