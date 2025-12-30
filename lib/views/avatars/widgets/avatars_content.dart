import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zeely_test_app/models/avatar_model.dart';

import '../notifier/avatars_notifier.dart';
import 'avatar_sliver_grid.dart';
import 'avatars_empty.dart';

class AvatarsContent extends StatelessWidget {
  const AvatarsContent({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.select<AvatarsState, List<AvatarModel>>(
      (state) => state.filteredAvatars,
    );

    if (state.isEmpty) {
      final isFiltered = context.select<AvatarsState, bool>(
        (state) => !state.filters.isEmpty,
      );
      final notifier = context.read<AvatarsNotifier>();
      return AvatarsEmpty(
        onResetFilters: isFiltered ? notifier.resetFilters : null,
      );
    }
    return AvatarSliverGrid(avatars: state);
  }
}
