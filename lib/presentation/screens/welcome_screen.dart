import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modern_music_player_app_ui/constants/number_constant.dart';
import 'package:modern_music_player_app_ui/constants/string_const.dart';
import 'package:modern_music_player_app_ui/core/app_colors.dart';
import 'package:modern_music_player_app_ui/core/app_textstyles.dart';
import 'package:modern_music_player_app_ui/core/asset_res.dart';
import 'package:modern_music_player_app_ui/presentation/widgets/app_icon_button.dart';
import 'package:modern_music_player_app_ui/routing/router.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          Positioned(
            top: -40,
            left: -40,
            child: SvgPicture.asset(AssetRes.glowTop),
          ),
          Positioned(
            bottom: -80,
            right: -40,
            child: SvgPicture.asset(AssetRes.glowBottom),
          ),
          SafeArea(
            child: Padding(
              padding: .symmetric(horizontal: NumberConstant.horizontalPadding),
              child: Column(
                spacing: NumberConstant.sectionGap,
                children: [
                  Expanded(
                    child: Center(
                      child: Image.asset(AssetRes.welcomeHeadphones, fit: .contain),
                    ),
                  ),
                  Column(
                    spacing: 4,
                    crossAxisAlignment: .start,
                    children: [
                      Text(StringConst.welcomeTitle, style: AppTextStyles.welcomeTitle),
                      Text(StringConst.welcomeSubtitle, style: AppTextStyles.welcomeSubtitle),
                    ],
                  ),
                  GestureDetector(
                    onTap: () => context.go(NamedRoutes.home.routeName),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.glass,
                        borderRadius: .circular(NumberConstant.pillRadius),
                        border: .all(color: AppColors.white66, width: 0.5),
                      ),
                      child: Padding(
                        padding: .all(6),
                        child: Row(
                          spacing: 16,
                          children: [
                            AppIconButton(
                              iconPath: AssetRes.icArrowRight,
                              backgroundColor: AppColors.primary,
                              iconColor: AppColors.black,
                              onTap: () => context.go(NamedRoutes.home.routeName),
                            ),
                            Expanded(
                              child: Text(
                                StringConst.turnOnMusic,
                                style: AppTextStyles.ctaLabel,
                                textAlign: .center,
                              ),
                            ),
                            const Opacity(opacity: 0, child: SizedBox.square(dimension: 40)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
