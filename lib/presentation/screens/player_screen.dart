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
    return ChangeNotifierProvider(
      create: (_) => PlayerProvider(),
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: Stack(
          fit: .expand,
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: MediaQuery.sizeOf(context).height * 0.5,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 12.5, sigmaY: 12.5),
                child: Image.asset(AssetRes.playerBg, fit: .cover),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: MediaQuery.sizeOf(context).height * 0.5,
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
              bottom: -60,
              right: -40,
              child: SvgPicture.asset(AssetRes.glowPlayer),
            ),
            SafeArea(
              child: Padding(
                padding: .symmetric(horizontal: NumberConstant.horizontalPadding),
                child: Column(
                  children: [
                    _buildAppBar(context),
                    Expanded(child: _buildCover(context)),
                    _buildTrackInfo(),
                    _buildWaveform(context),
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
    final size = MediaQuery.sizeOf(context).width * NumberConstant.playerCoverFraction;
    return Center(
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: .center,
          children: [
            SvgPicture.asset(AssetRes.playerWaveformRing, fit: .contain),
            ClipOval(
              child: Image.asset(
                song.coverAsset,
                width: size * 0.83,
                height: size * 0.83,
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
      padding: .symmetric(vertical: NumberConstant.contentGap),
      child: Column(
        spacing: 4,
        children: [
          Text(song.title, style: AppTextStyles.playerTitle, textAlign: .center),
          Text(song.artist, style: AppTextStyles.playerArtist, textAlign: .center),
        ],
      ),
    );
  }

  Widget _buildWaveform(BuildContext context) {
    return Consumer<PlayerProvider>(
      builder: (context, provider, _) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final barCount = _waveformHeights.length;
            final totalGap = NumberConstant.waveformBarGap * (barCount - 1);
            final barWidth = (constraints.maxWidth - totalGap) / barCount;
            final progressIndex = (provider.progress * barCount).floor();
            return GestureDetector(
              onTapDown: (details) => provider.updateProgress(details.localPosition.dx / constraints.maxWidth),
              onHorizontalDragUpdate: (details) => provider.updateProgress(details.localPosition.dx / constraints.maxWidth),
              child: SizedBox(
                height: 80,
                width: constraints.maxWidth,
                child: Stack(
                  alignment: .bottomCenter,
                  children: [
                    Row(
                      crossAxisAlignment: .end,
                      spacing: NumberConstant.waveformBarGap,
                      children: List.generate(barCount, (index) {
                        final heightFactor = _waveformHeights[index];
                        final played = index <= progressIndex;
                        return Container(
                          width: barWidth.clamp(2.0, NumberConstant.waveformBarWidth),
                          height: 65 * heightFactor,
                          decoration: BoxDecoration(
                            color: played ? AppColors.primary : AppColors.white,
                            borderRadius: .circular(17),
                          ),
                        );
                      }),
                    ),
                    Positioned(
                      left: (constraints.maxWidth * provider.progress) - 16,
                      top: 0,
                      child: Column(
                        spacing: 2,
                        children: [
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: .circular(3),
                              border: .all(color: AppColors.primary),
                            ),
                            child: Padding(
                              padding: .symmetric(horizontal: 4, vertical: 1),
                              child: Text(provider.currentTimeLabel, style: AppTextStyles.timeBadge),
                            ),
                          ),
                          Container(width: 1, height: 28, color: AppColors.white),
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
            mainAxisAlignment: .spaceEvenly,
            children: [
              GestureDetector(
                onTap: provider.toggleShuffle,
                child: SvgPicture.asset(
                  AssetRes.icShuffle,
                  colorFilter: .mode(provider.isShuffle ? AppColors.primary : AppColors.white, .srcIn),
                ),
              ),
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
