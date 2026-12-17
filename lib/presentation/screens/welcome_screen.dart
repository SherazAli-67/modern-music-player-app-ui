import 'dart:ui';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modern_music_player_app_ui/constants/number_constant.dart';
import 'package:modern_music_player_app_ui/constants/string_const.dart';
import 'package:modern_music_player_app_ui/core/app_animations.dart';
import 'package:modern_music_player_app_ui/core/app_colors.dart';
import 'package:modern_music_player_app_ui/core/app_textstyles.dart';
import 'package:modern_music_player_app_ui/core/asset_res.dart';
import 'package:modern_music_player_app_ui/presentation/widgets/app_icon_button.dart';
import 'package:modern_music_player_app_ui/routing/router.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _goHome(BuildContext context) {
    context.go(NamedRoutes.home.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final headphonesSize = size.width * 1.13;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        clipBehavior: .hardEdge,
        children: [
          Positioned(
            top: size.height * 0.02,
            left: -size.width * 0.05,
            child: AmbientGlow(
              child: _buildGlowCluster(size: size.width * 0.95),
            ),
          ),
          Positioned(
            bottom: -size.height * 0.08,
            right: -size.width * 0.08,
            child: AmbientGlow(
              reverse: true,
              duration: const Duration(milliseconds: 7500),
              child: _buildGlowCluster(size: size.width * 0.98),
            ),
          ),
          Positioned(
            top: size.height * 0.08,
            left: -size.width * 0.06,
            child: FadeSlideIn(
              beginOffset: const Offset(0, 0.04),
              child: SizedBox(
                width: headphonesSize,
                height: headphonesSize,
                child: Stack(
                  fit: .expand,
                  children: [
                    Image.asset(AssetRes.welcomeHeadphones, fit: .cover),
                    Image.asset(AssetRes.welcomeHeadphonesOverlay, fit: .cover),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: .fromLTRB(
                NumberConstant.horizontalPadding,
                0,
                NumberConstant.horizontalPadding,
                NumberConstant.contentGap,
              ),
              child: Column(
                children: [
                  const Spacer(flex: 3),
                  Column(
                    spacing: NumberConstant.sectionGap,
                    crossAxisAlignment: .stretch,
                    children: [
                      Column(
                        spacing: 4,
                        crossAxisAlignment: .start,
                        children: [
                          FadeSlideIn(
                            delay: const Duration(milliseconds: 80),
                            child: Text(
                              StringConst.welcomeTitle,
                              style: AppTextStyles.welcomeTitle,
                            ),
                          ),
                          FadeSlideIn(
                            delay: const Duration(milliseconds: 140),
                            child: Text(
                              StringConst.welcomeSubtitle,
                              style: AppTextStyles.welcomeSubtitle,
                            ),
                          ),
                        ],
                      ),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 220),
                        curve: AppAnimations.ctaCurve,
                        beginOffset: const Offset(0, 0.1),
                        child: PressScale(
                          onTap: () => _goHome(context),
                          child: _buildCta(context),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlowCluster({required double size}) {
    final blobSize = size * 0.55;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          Positioned(
            right: size * 0.08,
            top: size * 0.12,
            child: _buildGlowBlob(color: AppColors.glowPrimary, size: blobSize),
          ),
          Positioned(
            right: 0,
            top: 0,
            child: _buildGlowBlob(color: AppColors.glowBrown, size: blobSize),
          ),
          Positioned(
            left: size * 0.05,
            bottom: size * 0.08,
            child: _buildGlowBlob(color: AppColors.glowPrimary, size: blobSize),
          ),
        ],
      ),
    );
  }

  Widget _buildGlowBlob({required Color color, required double size}) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 48, sigmaY: 48),
      child: DecoratedBox(
        decoration: BoxDecoration(color: color, shape: .circle),
        child: SizedBox.square(dimension: size * 0.45),
      ),
    );
  }

  Widget _buildCta(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.glass,
        borderRadius: .circular(NumberConstant.pillRadius),
        border: .all(color: AppColors.white66, width: 0.5),
      ),
      child: Padding(
        padding: .all(6),
        child: Row(
          children: [
            const AppIconButton(
              iconPath: AssetRes.icArrowRight,
              backgroundColor: AppColors.primary,
              iconColor: AppColors.black,
            ),
            Expanded(
              child: Text(
                StringConst.turnOnMusic,
                style: AppTextStyles.ctaLabel,
                textAlign: .center,
              ),
            ),
            const Opacity(
              opacity: 0,
              child: AppIconButton(
                iconPath: AssetRes.icArrowRight,
                backgroundColor: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
