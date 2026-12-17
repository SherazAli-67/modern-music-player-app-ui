import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modern_music_player_app_ui/constants/number_constant.dart';
import 'package:modern_music_player_app_ui/constants/string_const.dart';
import 'package:modern_music_player_app_ui/core/app_colors.dart';
import 'package:modern_music_player_app_ui/core/app_textstyles.dart';
import 'package:modern_music_player_app_ui/core/asset_res.dart';
import 'package:modern_music_player_app_ui/core/models/song_model.dart';
import 'package:modern_music_player_app_ui/presentation/providers/player_provider.dart';
import 'package:modern_music_player_app_ui/presentation/widgets/app_icon_button.dart';
import 'package:provider/provider.dart';

class PlayerScreen extends StatelessWidget {
  final SongModel song;

  const PlayerScreen({super.key, required this.song});

  static const _waveformHeights = [
    0.51, 0.87, 0.74, 0.38, 0.51, 0.41, 0.18, 0.51, 0.64, 0.44,
    0.18, 0.64, 0.87, 0.44, 0.51, 0.28, 0.41, 0.64, 1.0, 0.51,
    0.94, 0.44, 0.64, 0.74, 0.38, 0.64, 0.87, 0.44, 0.28, 0.64,
    0.51, 0.87, 0.74, 0.31, 0.51, 0.51, 0.11, 0.64, 0.44, 0.31,
    0.64, 0.44, 0.51, 0.44, 0.31, 0.64, 0.51, 0.44, 0.94, 0.64,
    0.51, 0.44, 0.64,
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return ChangeNotifierProvider(
      create: (_) => PlayerProvider(),
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: Stack(
          clipBehavior: .hardEdge,
          fit: .expand,
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: size.height * NumberConstant.playerBgHeightFraction,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 12.5, sigmaY: 12.5),
                child: Image.asset(AssetRes.playerBg, fit: .cover),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: size.height * NumberConstant.playerBgHeightFraction,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: .topCenter,
                    end: .bottomCenter,
                    colors: [AppColors.overlayBlack, AppColors.bg],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -size.height * 0.06,
              right: -size.width * 0.1,
              child: _buildGlowCluster(size: size.width * 0.9),
            ),
            SafeArea(
              child: Padding(
                padding: .symmetric(horizontal: NumberConstant.horizontalPadding),
                child: Column(
                  children: [
                    _buildAppBar(context),
                    Expanded(flex: 5, child: _buildCover(context)),
                    _buildTrackInfo(),
                    _buildWaveform(),
                    _buildControls(),
                  ],
                ),
              ),
            ),
          ],
        ),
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

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: .symmetric(vertical: NumberConstant.headerVerticalPadding),
      child: Row(
        children: [
          AppIconButton(
            iconPath: AssetRes.icBack,
            iconColor: AppColors.white,
            onTap: () => context.pop(),
          ),
          Expanded(
            child: Text(StringConst.yourMusic, style: AppTextStyles.appBarTitle, textAlign: .center),
          ),
          Consumer<PlayerProvider>(
            builder: (context, provider, _) => AppIconButton(
              iconPath: AssetRes.icHeart,
              iconColor: provider.isLiked ? AppColors.primary : AppColors.white,
              onTap: provider.toggleLike,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCover(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final coverSize = width * NumberConstant.playerCoverFraction;
    final ringSize = width * NumberConstant.playerRingFraction;

    return Center(
      child: SizedBox(
        width: ringSize,
        height: ringSize,
        child: Stack(
          alignment: .center,
          children: [
            Transform.rotate(
              angle: NumberConstant.playerRingRotationDeg * math.pi / 180,
              child: SizedBox(
                width: ringSize * 0.78,
                height: ringSize * 0.84,
                child: SvgPicture.asset(AssetRes.playerWaveformRing, fit: .contain),
              ),
            ),
            ClipOval(
              child: Image.asset(
                AssetRes.playerCover,
                width: coverSize,
                height: coverSize,
                fit: .cover,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackInfo() {
    return Padding(
      padding: .only(top: NumberConstant.contentGap, bottom: NumberConstant.sectionGap),
      child: Column(
        spacing: 4,
        children: [
          Text(song.title, style: AppTextStyles.playerTitle, textAlign: .center),
          Text(song.artist, style: AppTextStyles.playerArtist, textAlign: .center),
        ],
      ),
    );
  }

  Widget _buildWaveform() {
    return Consumer<PlayerProvider>(
      builder: (context, provider, _) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final barCount = _waveformHeights.length;
            final totalGap = NumberConstant.waveformBarGap * (barCount - 1);
            final barWidth = ((constraints.maxWidth - totalGap) / barCount).clamp(2.0, NumberConstant.waveformBarWidth);
            final progressIndex = (provider.progress * barCount).floor().clamp(0, barCount - 1);
            final thumbLeft = (constraints.maxWidth * provider.progress) - 16;

            return GestureDetector(
              onTapDown: (details) => provider.updateProgress(details.localPosition.dx / constraints.maxWidth),
              onHorizontalDragUpdate: (details) => provider.updateProgress(details.localPosition.dx / constraints.maxWidth),
              child: SizedBox(
                height: 90,
                width: constraints.maxWidth,
                child: Stack(
                  clipBehavior: .none,
                  alignment: .center,
                  children: [
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      height: 65,
                      child: Row(
                        crossAxisAlignment: .end,
                        spacing: NumberConstant.waveformBarGap,
                        children: List.generate(barCount, (index) {
                          final heightFactor = _waveformHeights[index];
                          final played = index <= progressIndex;
                          return Container(
                            width: barWidth,
                            height: 65 * heightFactor,
                            decoration: BoxDecoration(
                              color: played ? AppColors.primary : AppColors.white,
                              borderRadius: .circular(17),
                            ),
                          );
                        }),
                      ),
                    ),
                    Positioned(
                      left: thumbLeft.clamp(0, constraints.maxWidth - 32),
                      top: 0,
                      child: Column(
                        spacing: 0,
                        children: [
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: .circular(3),
                              border: .all(color: AppColors.primary),
                            ),
                            child: Padding(
                              padding: .symmetric(horizontal: 7, vertical: 1),
                              child: Text(provider.currentTimeLabel, style: AppTextStyles.timeBadge),
                            ),
                          ),
                          Container(width: 1, height: 33, color: AppColors.white),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildControls() {
    return Consumer<PlayerProvider>(
      builder: (context, provider, _) {
        return Padding(
          padding: .symmetric(vertical: NumberConstant.sectionGap),
          child: Row(
            mainAxisAlignment: .center,
            spacing: NumberConstant.playerControlOuterGap,
            children: [
              GestureDetector(
                onTap: provider.toggleShuffle,
                child: SvgPicture.asset(
                  AssetRes.icShuffle,
                  colorFilter: .mode(provider.isShuffle ? AppColors.primary : AppColors.white, .srcIn),
                ),
              ),
              Row(
                spacing: NumberConstant.playerControlInnerGap,
                children: [
                  SvgPicture.asset(AssetRes.icPrevious, colorFilter: .mode(AppColors.white, .srcIn)),
                  GestureDetector(
                    onTap: provider.togglePlay,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: .circle,
                        border: .all(color: AppColors.white66),
                      ),
                      child: Padding(
                        padding: .all(NumberConstant.playButtonPadding),
                        child: SvgPicture.asset(
                          AssetRes.icPause,
                          colorFilter: .mode(AppColors.black, .srcIn),
                        ),
                      ),
                    ),
                  ),
                  SvgPicture.asset(AssetRes.icNext, colorFilter: .mode(AppColors.white, .srcIn)),
                ],
              ),
              GestureDetector(
                onTap: provider.toggleRepeat,
                child: SvgPicture.asset(
                  AssetRes.icRepeat,
                  colorFilter: .mode(provider.isRepeat ? AppColors.primary : AppColors.white, .srcIn),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
