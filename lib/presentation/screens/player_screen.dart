import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modern_music_player_app_ui/constants/number_constant.dart';
import 'package:modern_music_player_app_ui/constants/string_const.dart';
import 'package:modern_music_player_app_ui/core/app_animations.dart';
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
              child: AmbientGlow(
                reverse: true,
                child: _buildGlowCluster(size: size.width * 0.9),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: .symmetric(horizontal: NumberConstant.horizontalPadding),
                child: Column(
                  children: [
                    FadeSlideIn(child: _buildAppBar(context)),
                    Expanded(
                      flex: 5,
                      child: FadeSlideIn(
                        delay: const Duration(milliseconds: 60),
                        beginOffset: const Offset(0, 0.04),
                        child: Consumer<PlayerProvider>(
                          builder: (context, provider, _) {
                            return _PlayerCover(
                              song: song,
                              isPlaying: provider.isPlaying,
                            );
                          },
                        ),
                      ),
                    ),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 140),
                      child: _buildTrackInfo(),
                    ),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 200),
                      child: Consumer<PlayerProvider>(
                        builder: (context, provider, _) {
                          return _PlayerWaveform(
                            heights: _waveformHeights,
                            isPlaying: provider.isPlaying,
                            progress: provider.progress,
                            timeLabel: provider.currentTimeLabel,
                            onProgressChanged: provider.updateProgress,
                          );
                        },
                      ),
                    ),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 260),
                      curve: AppAnimations.ctaCurve,
                      beginOffset: const Offset(0, 0.1),
                      child: _buildControls(),
                    ),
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
            child: Text(
              StringConst.yourMusic,
              style: AppTextStyles.appBarTitle,
              textAlign: .center,
            ),
          ),
          Consumer<PlayerProvider>(
            builder: (context, provider, _) {
              return AnimatedScale(
                scale: provider.isLiked ? 1.12 : 1,
                duration: AppAnimations.micro,
                curve: AppAnimations.ctaCurve,
                child: AppIconButton(
                  iconPath: AssetRes.icHeart,
                  iconColor:
                      provider.isLiked ? AppColors.primary : AppColors.white,
                  onTap: provider.toggleLike,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTrackInfo() {
    return Padding(
      padding: .only(
        top: NumberConstant.contentGap,
        bottom: NumberConstant.sectionGap,
      ),
      child: Column(
        spacing: 4,
        children: [
          Text(
            song.title,
            style: AppTextStyles.playerTitle,
            textAlign: .center,
          ),
          Text(
            song.artist,
            style: AppTextStyles.playerArtist,
            textAlign: .center,
          ),
        ],
      ),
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
              _ToggleIcon(
                asset: AssetRes.icShuffle,
                active: provider.isShuffle,
                onTap: provider.toggleShuffle,
              ),
              Row(
                spacing: NumberConstant.playerControlInnerGap,
                children: [
                  SvgPicture.asset(
                    AssetRes.icPrevious,
                    colorFilter: .mode(AppColors.white, .srcIn),
                  ),
                  PressScale(
                    onTap: provider.togglePlay,
                    pressedScale: 0.9,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: .circle,
                        border: .all(color: AppColors.white66),
                      ),
                      child: Padding(
                        padding: .all(NumberConstant.playButtonPadding),
                        child: AnimatedSwitcher(
                          duration: AppAnimations.micro,
                          switchInCurve: AppAnimations.ctaCurve,
                          switchOutCurve: Curves.easeIn,
                          transitionBuilder: (child, animation) {
                            return ScaleTransition(
                              scale: animation,
                              child: child,
                            );
                          },
                          child: provider.isPlaying
                              ? SvgPicture.asset(
                                  AssetRes.icPause,
                                  key: const ValueKey('pause'),
                                  colorFilter: .mode(AppColors.black, .srcIn),
                                )
                              : const Icon(
                                  Icons.play_arrow_rounded,
                                  key: ValueKey('play'),
                                  size: 26,
                                  color: AppColors.black,
                                ),
                        ),
                      ),
                    ),
                  ),
                  SvgPicture.asset(
                    AssetRes.icNext,
                    colorFilter: .mode(AppColors.white, .srcIn),
                  ),
                ],
              ),
              _ToggleIcon(
                asset: AssetRes.icRepeat,
                active: provider.isRepeat,
                onTap: provider.toggleRepeat,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ToggleIcon extends StatelessWidget {
  final String asset;
  final bool active;
  final VoidCallback onTap;

  const _ToggleIcon({
    required this.asset,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: AnimatedScale(
        scale: active ? 1.1 : 1,
        duration: AppAnimations.micro,
        curve: AppAnimations.ctaCurve,
        child: SvgPicture.asset(
          asset,
          colorFilter: .mode(
            active ? AppColors.primary : AppColors.white,
            .srcIn,
          ),
        ),
      ),
    );
  }
}

class _PlayerCover extends StatefulWidget {
  final SongModel song;
  final bool isPlaying;

  const _PlayerCover({required this.song, required this.isPlaying});

  @override
  State<_PlayerCover> createState() => _PlayerCoverState();
}

class _PlayerCoverState extends State<_PlayerCover>
    with SingleTickerProviderStateMixin {
  static const _baseAngle =
      NumberConstant.playerRingRotationDeg * math.pi / 180;
  static const _pulseDuration = Duration(milliseconds: 500);
  static const _pulseMinScale = 1;
  static const _pulseMaxScale = 1.06;
  static const _pulseMinOpacity = 0.72;

  late final AnimationController _pulseController;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: _pulseDuration,
    );
    _pulse = CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncPulse());
  }

  @override
  void didUpdateWidget(covariant _PlayerCover oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isPlaying != widget.isPlaying) {
      _syncPulse();
    }
  }

  void _syncPulse() {
    if (widget.isPlaying) {
      if (!_pulseController.isAnimating) {
        _pulseController.repeat(reverse: true);
      }
    } else if (_pulseController.isAnimating) {
      _pulseController.stop();
      _pulseController.animateTo(
        0,
        duration: AppAnimations.micro,
        curve: Curves.easeOut,
      );
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
            AnimatedBuilder(
              animation: _pulse,
              builder: (context, child) {
                final t = _pulse.value;
                final scale = _pulseMinScale + (_pulseMaxScale - _pulseMinScale) * t;
                final opacity = _pulseMinOpacity + (1 - _pulseMinOpacity) * t;
                return Opacity(
                  opacity: opacity,
                  child: Transform.rotate(
                    angle: _baseAngle,
                    child: Transform.scale(scale: scale, child: child),
                  ),
                );
              },
              child: SizedBox(
                width: ringSize * 0.8,
                height: ringSize * 0.84,
                child: SvgPicture.asset(
                  AssetRes.playerWaveformRing,
                  fit: .contain,
                ),
              ),
            ),
            Positioned(
              left: 60,
              bottom: 80,
              child: Hero(
                tag: 'song-cover-${widget.song.id}',
                child: Material(
                  type: .transparency,
                  child: ClipOval(
                    child: Image.asset(
                      widget.song.coverAsset,
                      width: coverSize,
                      height: coverSize,
                      fit: .cover,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlayerWaveform extends StatefulWidget {
  final List<double> heights;
  final bool isPlaying;
  final double progress;
  final String timeLabel;
  final ValueChanged<double> onProgressChanged;

  const _PlayerWaveform({
    required this.heights,
    required this.isPlaying,
    required this.progress,
    required this.timeLabel,
    required this.onProgressChanged,
  });

  @override
  State<_PlayerWaveform> createState() => _PlayerWaveformState();
}

class _PlayerWaveformState extends State<_PlayerWaveform>
    with SingleTickerProviderStateMixin {
  static const _pulseDuration = Duration(milliseconds: 1400);

  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: _pulseDuration,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncPulse());
  }

  @override
  void didUpdateWidget(covariant _PlayerWaveform oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isPlaying != widget.isPlaying) {
      _syncPulse();
    }
  }

  void _syncPulse() {
    if (widget.isPlaying) {
      if (!_pulseController.isAnimating) {
        _pulseController.repeat();
      }
    } else if (_pulseController.isAnimating) {
      _pulseController.stop();
      _pulseController.value = 0;
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _setProgressFromDx({
    required double localDx,
    required double inset,
    required double contentWidth,
  }) {
    final relative = ((localDx - inset) / contentWidth).clamp(0.0, 1.0);
    widget.onProgressChanged(relative);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final barCount = widget.heights.length;
        final totalGap = NumberConstant.waveformBarGap * (barCount - 1);
        final barWidth = ((constraints.maxWidth - totalGap) / barCount)
            .clamp(2.0, NumberConstant.waveformBarWidth);
        final contentWidth = barWidth * barCount + totalGap;
        final horizontalInset =
            ((constraints.maxWidth - contentWidth) / 2).clamp(0.0, double.infinity);
        final progressIndex =
            (widget.progress * barCount).floor().clamp(0, barCount - 1);
        final thumbLeft =
            horizontalInset + contentWidth * widget.progress - 16;

        return GestureDetector(
          onTapDown: (details) => _setProgressFromDx(
            localDx: details.localPosition.dx,
            inset: horizontalInset,
            contentWidth: contentWidth,
          ),
          onHorizontalDragUpdate: (details) => _setProgressFromDx(
            localDx: details.localPosition.dx,
            inset: horizontalInset,
            contentWidth: contentWidth,
          ),
          child: SizedBox(
            height: 90,
            width: constraints.maxWidth,
            child: Stack(
              clipBehavior: .none,
              alignment: .center,
              children: [
                Positioned(
                  left: horizontalInset,
                  bottom: 0,
                  height: 65,
                  width: contentWidth,
                  child: AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, _) {
                      return Row(
                        mainAxisAlignment: .center,
                        crossAxisAlignment: .end,
                        spacing: NumberConstant.waveformBarGap,
                        children: List.generate(barCount, (index) {
                          final base = widget.heights[index];
                          final pulse = widget.isPlaying
                              ? 1 +
                                  0.14 *
                                      math.sin(
                                        _pulseController.value *
                                                2 *
                                                math.pi +
                                            index * 0.45,
                                      )
                              : 1.0;
                          final played = index <= progressIndex;
                          return Container(
                            width: barWidth,
                            height: (65 * base * pulse).clamp(4.0, 65.0),
                            decoration: BoxDecoration(
                              color: played
                                  ? AppColors.primary
                                  : AppColors.white,
                              borderRadius: .circular(17),
                            ),
                          );
                        }),
                      );
                    },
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
                          child: Text(
                            widget.timeLabel,
                            style: AppTextStyles.timeBadge,
                          ),
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 33,
                        color: AppColors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
