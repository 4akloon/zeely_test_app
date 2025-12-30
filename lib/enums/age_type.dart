import '../generated/i18n/strings.g.dart';
import '../models/age_range_model.dart';

enum AgeType {
  youngAdults(AgeRangeModel(min: 18, max: 24)),
  adults(AgeRangeModel(min: 25, max: 39)),
  middleAgedAdults(AgeRangeModel(min: 40, max: 64)),
  olderAdults(AgeRangeModel(min: 65));

  const AgeType(this.range);

  final AgeRangeModel range;

  bool contains(int age) => switch (range) {
    AgeRangeModel(:final min?, :final max?) => age >= min && age <= max,
    AgeRangeModel(:final max?) => age <= max,
    AgeRangeModel(:final min?) => age >= min,
    AgeRangeModel(min: null, max: null) => true,
  };

  String title(Translations t) => switch (this) {
    youngAdults => t.age.values.youngAdults,
    adults => t.age.values.adults,
    middleAgedAdults => t.age.values.middleAgedAdults,
    olderAdults => t.age.values.olderAdults,
  };
}
