import 'package:zeely_test_app/enums/gender_type.dart';

import '../enums/pose_type.dart';

class AvatarModel {
  const AvatarModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.gender,
    required this.age,
    required this.pose,
  });

  final String id;
  final String name;
  final String imageUrl;
  final GenderType gender;
  final int age;
  final PoseType pose;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AvatarModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          imageUrl == other.imageUrl &&
          gender == other.gender &&
          age == other.age &&
          pose == other.pose;

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      imageUrl.hashCode ^
      gender.hashCode ^
      age.hashCode ^
      pose.hashCode;

  @override
  String toString() =>
      'AvatarModel(id: $id, name: $name, imageUrl: $imageUrl, gender: $gender, age: $age, pose: $pose)';
}
