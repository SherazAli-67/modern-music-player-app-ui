import 'package:material_ui/material_ui.dart';
import 'package:modern_music_player_app_ui/constants/string_const.dart';
import 'package:modern_music_player_app_ui/core/app_textstyles.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;

  const SectionHeader({super.key, required this.title, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: AppTextStyles.sectionTitle)),
        GestureDetector(
          onTap: onSeeAll,
          child: Text(StringConst.seeAll, style: AppTextStyles.seeAll),
        ),
      ],
    );
  }
}
