class AgeRangeModel {
  const AgeRangeModel({
    this.min,
    this.max,
  }) : assert(min != null || max != null, 'Min or max must be provided');

  final int? min;
  final int? max;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AgeRangeModel &&
          runtimeType == other.runtimeType &&
          min == other.min &&
          max == other.max;

  @override
  int get hashCode => min.hashCode ^ max.hashCode;

  @override
  String toString() {
    final buffer = StringBuffer();

    if (min != null) {
      buffer.write(min);
    } else {
      buffer.write('<');
    }

    if (min != null && max != null) {
      buffer.write('-');
    }

    if (max != null) {
      buffer.write(max);
    } else {
      buffer.write('+');
    }

    return buffer.toString();
  }
}
