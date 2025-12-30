part of 'avatars_notifier.dart';

class AvatarsState {
  const AvatarsState({
    required this.avatars,
    this.filters = const AvatarsFilters(),
  });

  final List<AvatarModel> avatars;
  final AvatarsFilters filters;

  List<AvatarModel> get filteredAvatars =>
      avatars.where(filters.apply).toList();

  AvatarsState copyWith({
    List<AvatarModel>? avatars,
    AvatarsFilters? filters,
  }) => AvatarsState(
    avatars: avatars ?? this.avatars,
    filters: filters ?? this.filters,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AvatarsState &&
          runtimeType == other.runtimeType &&
          avatars == other.avatars &&
          filters == other.filters;

  @override
  int get hashCode => avatars.hashCode ^ filters.hashCode;

  @override
  String toString() => 'AvatarsState(avatars: $avatars, filters: $filters)';
}
