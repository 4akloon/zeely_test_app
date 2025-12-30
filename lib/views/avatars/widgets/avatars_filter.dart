import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zeely_test_app/enums/age_type.dart';
import 'package:zeely_test_app/enums/gender_type.dart';
import 'package:zeely_test_app/enums/pose_type.dart';
import 'package:zeely_test_app/generated/i18n/strings.g.dart';
import 'package:zeely_test_app/themes/app_colors.dart';
import 'package:zeely_test_app/widgets/bottom_sheet/select_value_bottom_sheet.dart';

import '../notifier/avatars_notifier.dart';
import 'filter_button.dart';
import 'reset_filter_button.dart';

class AvatarsFilter extends StatelessWidget {
  const AvatarsFilter({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final t = context.t;

    final filters = context.select<AvatarsState, AvatarsFilters>(
      (state) => state.filters,
    );
    final notifier = context.read<AvatarsNotifier>();

    return PinnedHeaderSliver(
      child: ColoredBox(
        color: colors.background,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 8,
            children: [
              if (!filters.isEmpty)
                ResetFilterButton(onTap: notifier.resetFilters),
              FilterButton(
                title: t.gender.title,
                count: filters.genders.length,
                onTap:
                    () => _selectGender(
                      context,
                      selectedGenders: filters.genders,
                      onSelected: (genders) => notifier.genders = genders,
                    ),
              ),
              FilterButton(
                title: t.age.title,
                count: filters.ages.length,
                onTap:
                    () => _selectAge(
                      context,
                      selectedAges: filters.ages,
                      onSelected: (ages) => notifier.ages = ages,
                    ),
              ),
              FilterButton(
                title: t.pose.title,
                count: filters.poses.length,
                onTap:
                    () => _selectPose(
                      context,
                      selectedPoses: filters.poses,
                      onSelected: (poses) => notifier.poses = poses,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> _selectGender(
  BuildContext context, {
  Set<GenderType>? selectedGenders,
  required void Function(Set<GenderType> genders) onSelected,
}) => showSelectValueBottomSheet(
  context,
  values: GenderType.values,
  title: (context) => t.gender.title,
  itemTitle: (context, value) => Text(value.title(context.t)),
  selectedValues: selectedGenders,
  onSelected: onSelected,
);

Future<void> _selectAge(
  BuildContext context, {
  Set<AgeType>? selectedAges,
  required void Function(Set<AgeType> ages) onSelected,
}) => showSelectValueBottomSheet(
  context,
  values: AgeType.values,
  title: (context) => t.age.title,
  itemTitle: (context, value) => Text(value.title(context.t)),
  itemSubtitle: (context, value) => Text(value.range.toString()),
  selectedValues: selectedAges,
  onSelected: onSelected,
);

Future<void> _selectPose(
  BuildContext context, {
  Set<PoseType>? selectedPoses,
  required void Function(Set<PoseType> poses) onSelected,
}) => showSelectValueBottomSheet(
  context,
  values: PoseType.values,
  title: (context) => t.pose.title,
  itemTitle: (context, value) => Text(value.title(context.t)),
  selectedValues: selectedPoses,
  onSelected: onSelected,
);
