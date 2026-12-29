import 'package:json_annotation/json_annotation.dart';

import 'platform.dart';

part 'parent_platform.g.dart';

@JsonSerializable(createToJson: false, fieldRename: .snake)
class ParentPlatform {
  final Platform? platform;

 const ParentPlatform({this.platform});

  factory ParentPlatform.fromJson(Map<String, dynamic> json) => _$ParentPlatformFromJson(json);
}
