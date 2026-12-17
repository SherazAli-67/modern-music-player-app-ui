import 'package:modern_music_player_app_ui/core/asset_res.dart';
import 'package:modern_music_player_app_ui/core/models/best_song_model.dart';
import 'package:modern_music_player_app_ui/core/models/category_model.dart';
import 'package:modern_music_player_app_ui/core/models/song_model.dart';
import 'package:modern_music_player_app_ui/core/models/trending_item_model.dart';
import 'package:modern_music_player_app_ui/core/models/user_model.dart';

class AppData {
  static const currentUser = UserModel(
    name: 'Sheraz Ali',
    greeting: 'Good Morning!',
    avatarAsset: AssetRes.userAvatar,
    notificationCount: 2,
  );

  static const categories = [
    CategoryModel(name: 'All'),
    CategoryModel(name: 'Party'),
    CategoryModel(name: 'DJ'),
    CategoryModel(name: 'Sad'),
    CategoryModel(name: 'Hip Hop'),
    CategoryModel(name: 'Mashap'),
  ];

  static const bestSongs = [
    BestSongModel(id: 'bs1', coverAsset: AssetRes.bestSong1, title: 'Waqt Lage'),
    BestSongModel(id: 'bs2', coverAsset: AssetRes.bestSong2, title: 'Raataan Lambiyan'),
    BestSongModel(id: 'bs3', coverAsset: AssetRes.bestSong3, title: 'Best Song'),
  ];

  static const trendingItems = [
    TrendingItemModel(id: 't1', coverAsset: AssetRes.trending1, isLiked: true),
    TrendingItemModel(id: 't2', coverAsset: AssetRes.trending2),
  ];

  static const recentlyPlayed = [
    SongModel(id: 's1', title: 'Never', artist: 'Heart . VEVO', coverAsset: AssetRes.songNever),
    SongModel(id: 's2', title: 'Jack In The Box', artist: 'JHope . 2022', coverAsset: AssetRes.songJackInTheBox),
  ];

  static const nowPlaying = SongModel(
    id: 's3',
    title: 'Jack wick',
    artist: 'Hony john x anuv jav',
    coverAsset: AssetRes.playerCover,
  );
}
