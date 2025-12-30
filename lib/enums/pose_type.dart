import '../generated/i18n/strings.g.dart';

enum PoseType {
  standing,
  sitting,
  selfie,
  carSelfie,
  walking
  ;

  String title(Translations t) => switch (this) {
    standing => t.pose.values.standing,
    sitting => t.pose.values.sitting,
    selfie => t.pose.values.selfie,
    carSelfie => t.pose.values.carSelfie,
    walking => t.pose.values.walking,
  };
}
