import '../generated/i18n/strings.g.dart';

enum GenderType {
  man,
  woman
  ;

  String title(Translations t) => switch (this) {
    man => t.gender.values.man,
    woman => t.gender.values.woman,
  };
}
