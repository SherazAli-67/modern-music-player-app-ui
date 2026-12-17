import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modern_music_player_app_ui/constants/number_constant.dart';
import 'package:modern_music_player_app_ui/constants/string_const.dart';
import 'package:modern_music_player_app_ui/core/app_animations.dart';
import 'package:modern_music_player_app_ui/core/app_colors.dart';
import 'package:modern_music_player_app_ui/core/app_data.dart';
import 'package:modern_music_player_app_ui/core/app_textstyles.dart';
import 'package:modern_music_player_app_ui/core/asset_res.dart';
import 'package:modern_music_player_app_ui/core/models/best_song_model.dart';
import 'package:modern_music_player_app_ui/core/models/song_model.dart';
import 'package:modern_music_player_app_ui/core/models/trending_item_model.dart';
import 'package:modern_music_player_app_ui/presentation/providers/home_provider.dart';
import 'package:modern_music_player_app_ui/presentation/widgets/app_icon_button.dart';
import 'package:modern_music_player_app_ui/presentation/widgets/section_header.dart';
import 'package:modern_music_player_app_ui/routing/router.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _staggerStep = Duration(milliseconds: 50);

  SongModel _songFromBest(BestSongModel song) {
    return SongModel(
      id: song.id,
      title: song.title,
      artist: 'Featured',
      coverAsset: song.coverAsset,
    );
  }

  void _openPlayer(BuildContext context, SongModel song) {
    context.push(NamedRoutes.player.routeName, extra: song);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeProvider(),
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: SafeArea(
          child: Padding(
            padding: .symmetric(horizontal: NumberConstant.horizontalPadding),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Padding(
                  padding: .symmetric(vertical: NumberConstant.headerVerticalPadding),
                  child: FadeSlideIn(child: _buildHeader()),
                ),
                Expanded(
                  child: ListView(
                    padding: .only(bottom: NumberConstant.sectionGap),
                    children: [
                      Padding(
                        padding: .only(top: NumberConstant.homeHeaderToCategories),
                        child: FadeSlideIn(
                          delay: _staggerStep,
                          child: Text(
                            StringConst.selectCategories,
                            style: AppTextStyles.sectionTitle,
                          ),
                        ),
                      ),
                      Padding(
                        padding: .only(
                          top: NumberConstant.titleToChips,
                          bottom: NumberConstant.chipsBottomPadding,
                        ),
                        child: FadeSlideIn(
                          delay: _staggerStep * 2,
                          child: _buildCategories(),
                        ),
                      ),
                      Padding(
                        padding: .symmetric(
                          vertical: NumberConstant.sectionHeaderVerticalPadding,
                        ),
                        child: FadeSlideIn(
                          delay: _staggerStep * 3,
                          child: SectionHeader(title: StringConst.bestSong),
                        ),
                      ),
                      _buildBestSongs(context),
                      Padding(
                        padding: .symmetric(
                          vertical: NumberConstant.sectionHeaderVerticalPadding,
                        ),
                        child: FadeSlideIn(
                          delay: _staggerStep * (3 + AppData.bestSongs.length),
                          child: SectionHeader(title: StringConst.todayTrending),
                        ),
                      ),
                      _buildTrending(),
                      Padding(
                        padding: .only(top: NumberConstant.afterTrendingGap),
                        child: Padding(
                          padding: .symmetric(
                            vertical: NumberConstant.sectionHeaderVerticalPadding,
                          ),
                          child: FadeSlideIn(
                            delay: _staggerStep *
                                (4 +
                                    AppData.bestSongs.length +
                                    AppData.trendingItems.length),
                            child: SectionHeader(title: StringConst.recentlyPlayed),
                          ),
                        ),
                      ),
                      ...AppData.recentlyPlayed.asMap().entries.map((entry) {
                        final base = 5 +
                            AppData.bestSongs.length +
                            AppData.trendingItems.length;
                        return FadeSlideIn(
                          delay: _staggerStep * (base + entry.key),
                          child: _buildSongRow(context, entry.value),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final user = AppData.currentUser;
    return Row(
      spacing: 11,
      children: [
        ClipOval(
          child: Image.asset(
            user.avatarAsset,
            width: 40,
            height: 40,
            fit: .cover,
          ),
        ),
        Expanded(
          child: Column(
            spacing: 4,
            crossAxisAlignment: .start,
            children: [
              Text(user.greeting, style: AppTextStyles.greeting),
              Text(user.name, style: AppTextStyles.userName),
            ],
          ),
        ),
        AppIconButton(
          iconPath: AssetRes.icNotification,
          iconColor: AppColors.white,
          badge: user.notificationCount > 0
              ? DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.badge,
                    shape: .circle,
                  ),
                  child: Padding(
                    padding: .symmetric(horizontal: 3, vertical: 1),
                    child: Text(
                      '${user.notificationCount}',
                      style: AppTextStyles.badgeCount,
                      textAlign: .center,
                    ),
                  ),
                )
              : null,
        ),
      ],
    );
  }

  Widget _buildCategories() {
    return Consumer<HomeProvider>(
      builder: (context, provider, _) {
        return SingleChildScrollView(
          scrollDirection: .horizontal,
          child: Row(
            spacing: NumberConstant.chipGap,
            children: List.generate(AppData.categories.length, (index) {
              final selected = provider.selectedCategoryIndex == index;
              final category = AppData.categories[index].name;
              return GestureDetector(
                onTap: () => provider.selectCategory(index),
                child: AnimatedContainer(
                  duration: AppAnimations.micro,
                  curve: AppAnimations.enterCurve,
                  decoration: BoxDecoration(
                    color: selected ? AppColors.primary : AppColors.chipInactive,
                    borderRadius: .circular(
                      selected
                          ? NumberConstant.chipRadius
                          : NumberConstant.pillRadius,
                    ),
                    border: selected
                        ? null
                        : .all(
                            color: AppColors.chipBorder,
                            width: NumberConstant.chipBorderWidth,
                          ),
                  ),
                  padding: .symmetric(
                    horizontal: NumberConstant.chipHorizontalPadding,
                    vertical: NumberConstant.chipVerticalPadding,
                  ),
                  child: AnimatedDefaultTextStyle(
                    duration: AppAnimations.micro,
                    curve: AppAnimations.enterCurve,
                    style: AppTextStyles.chip.copyWith(
                      color: selected ? AppColors.black : AppColors.white,
                    ),
                    child: Text(category),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }

  Widget _buildBestSongs(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: .horizontal,
      clipBehavior: .none,
      child: Row(
        spacing: NumberConstant.cardGap,
        children: AppData.bestSongs.asMap().entries.map((entry) {
          return FadeSlideIn(
            delay: _staggerStep * (4 + entry.key),
            beginOffset: const Offset(0.04, 0),
            child: _buildBestSongCard(context, entry.value),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildBestSongCard(BuildContext context, BestSongModel song) {
    final playerSong = _songFromBest(song);
    return PressScale(
      onTap: () => _openPlayer(context, playerSong),
      child: ClipRRect(
        borderRadius: .circular(NumberConstant.cardRadius),
        child: SizedBox(
          width: NumberConstant.bestSongCardWidth,
          child: AspectRatio(
            aspectRatio: NumberConstant.bestSongCardAspectRatio,
            child: Hero(
              tag: 'song-cover-${song.id}',
              child: Material(
                type: .transparency,
                child: Image.asset(song.coverAsset, fit: .cover),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTrending() {
    final baseDelay = 4 + AppData.bestSongs.length;
    return SingleChildScrollView(
      scrollDirection: .horizontal,
      clipBehavior: .none,
      child: Row(
        spacing: NumberConstant.trendingCardGap,
        children: AppData.trendingItems.asMap().entries.map((entry) {
          return FadeSlideIn(
            delay: _staggerStep * (baseDelay + entry.key),
            beginOffset: const Offset(0.04, 0),
            child: PressScale(
              child: _buildTrendingCard(entry.value, entry.key == 0),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTrendingCard(TrendingItemModel item, bool isActive) {
    return ClipRRect(
      borderRadius: .circular(NumberConstant.cardRadius),
      child: SizedBox(
        width: NumberConstant.trendingCardWidth,
        child: AspectRatio(
          aspectRatio: NumberConstant.trendingCardAspectRatio,
          child: Stack(
            fit: .expand,
            children: [
              Image.asset(item.coverAsset, fit: .cover),
              if (isActive)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 12,
                  child: Row(
                    spacing: 4,
                    mainAxisAlignment: .center,
                    children: [
                      Container(
                        width: 16,
                        height: 3,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: .circular(100),
                        ),
                      ),
                      Container(
                        width: 3,
                        height: 3,
                        decoration: BoxDecoration(
                          color: AppColors.white66,
                          shape: .circle,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSongRow(BuildContext context, SongModel song) {
    return Padding(
      padding: .symmetric(vertical: NumberConstant.headerVerticalPadding),
      child: PressScale(
        onTap: () => _openPlayer(context, song),
        child: Row(
          spacing: 11,
          children: [
            Hero(
              tag: 'song-cover-${song.id}',
              child: Material(
                type: .transparency,
                child: ClipRRect(
                  borderRadius: .circular(NumberConstant.songThumbRadius),
                  child: Image.asset(
                    song.coverAsset,
                    width: 60,
                    height: 60,
                    fit: .cover,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Column(
                spacing: 4,
                crossAxisAlignment: .start,
                children: [
                  Text(song.title, style: AppTextStyles.songTitle),
                  Text(song.artist, style: AppTextStyles.songSubtitle),
                ],
              ),
            ),
            SvgPicture.asset(
              AssetRes.icMore,
              colorFilter: .mode(AppColors.white, .srcIn),
            ),
          ],
        ),
      ),
    );
  }
}
