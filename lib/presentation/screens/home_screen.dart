import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modern_music_player_app_ui/constants/number_constant.dart';
import 'package:modern_music_player_app_ui/constants/string_const.dart';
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

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeProvider(),
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: SafeArea(
          child: Padding(
            padding: .fromLTRB(NumberConstant.horizontalPadding, NumberConstant.headerVerticalPadding, NumberConstant.horizontalPadding, 0),
            child: Column(
              spacing: NumberConstant.contentGap,
              crossAxisAlignment: .start,
              children: [
                _buildHeader(),
                Expanded(
                  child: ListView(
                    padding: .only(bottom: NumberConstant.sectionGap),
                    children: [
                      Column(
                        spacing: NumberConstant.contentGap,
                        crossAxisAlignment: .start,
                        children: [
                          Text(StringConst.selectCategories, style: AppTextStyles.sectionTitle),
                          _buildCategories(),
                          SectionHeader(title: StringConst.bestSong),
                          _buildBestSongs(context),
                          SectionHeader(title: StringConst.todayTrending),
                          _buildTrending(),
                          SectionHeader(title: StringConst.recentlyPlayed),
                          Column(
                            children: AppData.recentlyPlayed.map((song) => _buildSongRow(context, song)).toList(),
                          ),
                        ],
                      ),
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
          child: Image.asset(user.avatarAsset, width: 40, height: 40, fit: .cover),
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
                  decoration: BoxDecoration(color: AppColors.badge, shape: .circle),
                  child: Padding(
                    padding: .all(2),
                    child: Text('${user.notificationCount}', style: AppTextStyles.badgeCount, textAlign: .center),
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
              return GestureDetector(
                onTap: () => provider.selectCategory(index),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: selected ? AppColors.primary : AppColors.chipInactive,
                    borderRadius: .circular(NumberConstant.chipRadius),
                  ),
                  child: Padding(
                    padding: .symmetric(
                      horizontal: NumberConstant.chipHorizontalPadding,
                      vertical: NumberConstant.chipVerticalPadding,
                    ),
                    child: Text(
                      AppData.categories[index].name,
                      style: AppTextStyles.chip.copyWith(color: selected ? AppColors.black : AppColors.white),
                    ),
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
      child: Row(
        spacing: NumberConstant.cardGap,
        children: AppData.bestSongs.map((song) => _buildBestSongCard(context, song)).toList(),
      ),
    );
  }

  Widget _buildBestSongCard(BuildContext context, BestSongModel song) {
    return GestureDetector(
      onTap: () => context.push(NamedRoutes.player.routeName, extra: AppData.nowPlaying),
      child: ClipRRect(
        borderRadius: .circular(NumberConstant.cardRadius),
        child: SizedBox(
          width: NumberConstant.bestSongCardWidth,
          child: AspectRatio(
            aspectRatio: NumberConstant.bestSongCardAspectRatio,
            child: Image.asset(song.coverAsset, fit: .cover),
          ),
        ),
      ),
    );
  }

  Widget _buildTrending() {
    return SingleChildScrollView(
      scrollDirection: .horizontal,
      child: Row(
        spacing: NumberConstant.cardGap,
        children: AppData.trendingItems.map(_buildTrendingCard).toList(),
      ),
    );
  }

  Widget _buildTrendingCard(TrendingItemModel item) {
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
              if (item.isLiked)
                Positioned(
                  top: 12,
                  right: 12,
                  child: SvgPicture.asset(AssetRes.icHeart, colorFilter: .mode(AppColors.white, .srcIn)),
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
      child: GestureDetector(
        onTap: () => context.push(NamedRoutes.player.routeName, extra: song),
        child: Row(
          spacing: 11,
          children: [
            ClipRRect(
              borderRadius: .circular(NumberConstant.songThumbRadius),
              child: Image.asset(song.coverAsset, width: 60, height: 60, fit: .cover),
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
            SvgPicture.asset(AssetRes.icMore, colorFilter: .mode(AppColors.white, .srcIn)),
          ],
        ),
      ),
    );
  }
}
