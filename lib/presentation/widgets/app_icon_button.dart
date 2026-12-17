import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modern_music_player_app_ui/constants/number_constant.dart';
import 'package:modern_music_player_app_ui/core/app_colors.dart';

class AppIconButton extends StatelessWidget {
  final String iconPath;
  final VoidCallback? onTap;
  final Color backgroundColor;
  final Color? iconColor;
  final double padding;
  final Widget? badge;

  const AppIconButton({
    super.key,
    required this.iconPath,
    this.onTap,
    this.backgroundColor = AppColors.glass,
    this.iconColor,
    this.padding = NumberConstant.iconButtonPadding,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: .none,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(color: backgroundColor, shape: .circle),
            child: Padding(
              padding: .all(padding),
              child: SvgPicture.asset(
                iconPath,
                colorFilter: iconColor == null ? null : .mode(iconColor!, .srcIn),
              ),
            ),
          ),
          if (badge != null) Positioned(top: 4, right: 4, child: badge!),
        ],
      ),
    );
  }
}
