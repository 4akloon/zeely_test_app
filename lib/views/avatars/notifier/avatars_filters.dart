part of 'avatars_notifier.dart';

class AvatarsFilters {
  const AvatarsFilters({
    this.genders = const {},
    this.ages = const {},
    this.poses = const {},
  });

  final Set<GenderType> genders;
  final Set<AgeType> ages;
  final Set<PoseType> poses;

  bool get isEmpty => genders.isEmpty && ages.isEmpty && poses.isEmpty;

  bool apply(AvatarModel avatar) {
    if (genders.isNotEmpty && !genders.contains(avatar.gender)) {
      return false;
    }
    if (ages.isNotEmpty && !ages.any((age) => age.contains(avatar.age))) {
      return false;
    }
    if (poses.isNotEmpty && !poses.contains(avatar.pose)) {
      return false;
    }
    return true;
  }

  AvatarsFilters copyWith({
    Set<GenderType>? genders,
    Set<AgeType>? ages,
    Set<PoseType>? poses,
  }) => AvatarsFilters(
    genders: genders ?? this.genders,
    ages: ages ?? this.ages,
    poses: poses ?? this.poses,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AvatarsFilters &&
          runtimeType == other.runtimeType &&
          genders == other.genders &&
          ages == other.ages &&
          poses == other.poses;

  @override
  int get hashCode => genders.hashCode ^ ages.hashCode ^ poses.hashCode;

  @override
  String toString() =>
      'AvatarsFilters(genders: $genders, ages: $ages, poses: $poses)';
}
