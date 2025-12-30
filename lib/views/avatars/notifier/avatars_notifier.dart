import 'package:flutter/widgets.dart';
import 'package:zeely_test_app/enums/age_type.dart';
import 'package:zeely_test_app/enums/gender_type.dart';
import 'package:zeely_test_app/enums/pose_type.dart';
import 'package:zeely_test_app/models/avatar_model.dart';

part 'avatars_state.dart';
part 'avatars_filters.dart';

class AvatarsNotifier extends ValueNotifier<AvatarsState> {
  AvatarsNotifier() : super(const AvatarsState(avatars: avatars));

  set genders(Set<GenderType> genders) =>
      value = value.copyWith(filters: value.filters.copyWith(genders: genders));

  set ages(Set<AgeType> ages) =>
      value = value.copyWith(filters: value.filters.copyWith(ages: ages));

  set poses(Set<PoseType> poses) =>
      value = value.copyWith(filters: value.filters.copyWith(poses: poses));

  void resetFilters() =>
      value = value.copyWith(filters: const AvatarsFilters());
}

const List<AvatarModel> avatars = [
  AvatarModel(
    id: '1',
    name: 'Alice Smith',
    imageUrl: 'https://randomuser.me/api/portraits/women/1.jpg',
    gender: GenderType.woman,
    age: 22,
    pose: PoseType.standing,
  ),
  AvatarModel(
    id: '2',
    name: 'Bob Johnson',
    imageUrl: 'https://randomuser.me/api/portraits/men/2.jpg',
    gender: GenderType.man,
    age: 27,
    pose: PoseType.sitting,
  ),
  AvatarModel(
    id: '3',
    name: 'Carla Gomez',
    imageUrl: 'https://randomuser.me/api/portraits/women/3.jpg',
    gender: GenderType.woman,
    age: 34,
    pose: PoseType.sitting,
  ),
  AvatarModel(
    id: '4',
    name: 'Daniel Wang',
    imageUrl: 'https://randomuser.me/api/portraits/men/4.jpg',
    gender: GenderType.man,
    age: 41,
    pose: PoseType.standing,
  ),
  AvatarModel(
    id: '5',
    name: 'Eva Müller',
    imageUrl: 'https://randomuser.me/api/portraits/women/5.jpg',
    gender: GenderType.woman,
    age: 68,
    pose: PoseType.sitting,
  ),
  AvatarModel(
    id: '6',
    name: 'Frank Lee',
    imageUrl: 'https://randomuser.me/api/portraits/men/6.jpg',
    gender: GenderType.man,
    age: 52,
    pose: PoseType.selfie,
  ),
  AvatarModel(
    id: '7',
    name: 'Grace Kim',
    imageUrl: 'https://randomuser.me/api/portraits/women/7.jpg',
    gender: GenderType.woman,
    age: 25,
    pose: PoseType.standing,
  ),
  AvatarModel(
    id: '8',
    name: 'Hiro Tanaka',
    imageUrl: 'https://randomuser.me/api/portraits/men/8.jpg',
    gender: GenderType.man,
    age: 65,
    pose: PoseType.sitting,
  ),
  AvatarModel(
    id: '9',
    name: 'Isabel Rossi',
    imageUrl: 'https://randomuser.me/api/portraits/women/9.jpg',
    gender: GenderType.woman,
    age: 39,
    pose: PoseType.selfie,
  ),
  AvatarModel(
    id: '10',
    name: 'Jack Brown',
    imageUrl: 'https://randomuser.me/api/portraits/men/10.jpg',
    gender: GenderType.man,
    age: 21,
    pose: PoseType.standing,
  ),
  AvatarModel(
    id: '11',
    name: 'Kathy Nguyen',
    imageUrl: 'https://randomuser.me/api/portraits/women/11.jpg',
    gender: GenderType.woman,
    age: 31,
    pose: PoseType.sitting,
  ),
  AvatarModel(
    id: '12',
    name: 'Liam O\'Connor',
    imageUrl: 'https://randomuser.me/api/portraits/men/12.jpg',
    gender: GenderType.man,
    age: 50,
    pose: PoseType.selfie,
  ),
  AvatarModel(
    id: '13',
    name: 'Maria Garcia',
    imageUrl: 'https://randomuser.me/api/portraits/women/13.jpg',
    gender: GenderType.woman,
    age: 23,
    pose: PoseType.standing,
  ),
  AvatarModel(
    id: '14',
    name: 'Noah Cohen',
    imageUrl: 'https://randomuser.me/api/portraits/men/14.jpg',
    gender: GenderType.man,
    age: 26,
    pose: PoseType.sitting,
  ),
  AvatarModel(
    id: '15',
    name: 'Olivia Dubois',
    imageUrl: 'https://randomuser.me/api/portraits/women/15.jpg',
    gender: GenderType.woman,
    age: 60,
    pose: PoseType.selfie,
  ),
  AvatarModel(
    id: '16',
    name: 'Paul White',
    imageUrl: 'https://randomuser.me/api/portraits/men/16.jpg',
    gender: GenderType.man,
    age: 44,
    pose: PoseType.standing,
  ),
  AvatarModel(
    id: '17',
    name: 'Qiuyue Li',
    imageUrl: 'https://randomuser.me/api/portraits/women/17.jpg',
    gender: GenderType.woman,
    age: 35,
    pose: PoseType.sitting,
  ),
  AvatarModel(
    id: '18',
    name: 'Ravi Patel',
    imageUrl: 'https://randomuser.me/api/portraits/men/18.jpg',
    gender: GenderType.man,
    age: 71,
    pose: PoseType.selfie,
  ),
  AvatarModel(
    id: '19',
    name: 'Sara Svensson',
    imageUrl: 'https://randomuser.me/api/portraits/women/19.jpg',
    gender: GenderType.woman,
    age: 55,
    pose: PoseType.standing,
  ),
  AvatarModel(
    id: '20',
    name: 'Tomáš Novák',
    imageUrl: 'https://randomuser.me/api/portraits/men/20.jpg',
    gender: GenderType.man,
    age: 58,
    pose: PoseType.sitting,
  ),
  AvatarModel(
    id: '21',
    name: 'Ursula Schmidt',
    imageUrl: 'https://randomuser.me/api/portraits/women/21.jpg',
    gender: GenderType.woman,
    age: 43,
    pose: PoseType.selfie,
  ),
  AvatarModel(
    id: '22',
    name: 'Victor Garcia',
    imageUrl: 'https://randomuser.me/api/portraits/men/22.jpg',
    gender: GenderType.man,
    age: 36,
    pose: PoseType.standing,
  ),
  AvatarModel(
    id: '23',
    name: 'Wendy Adams',
    imageUrl: 'https://randomuser.me/api/portraits/women/23.jpg',
    gender: GenderType.woman,
    age: 29,
    pose: PoseType.sitting,
  ),
  AvatarModel(
    id: '24',
    name: 'Xavier Martin',
    imageUrl: 'https://randomuser.me/api/portraits/men/24.jpg',
    gender: GenderType.man,
    age: 47,
    pose: PoseType.selfie,
  ),
  AvatarModel(
    id: '25',
    name: 'Yasmine Hassan',
    imageUrl: 'https://randomuser.me/api/portraits/women/25.jpg',
    gender: GenderType.woman,
    age: 66,
    pose: PoseType.standing,
  ),
];
