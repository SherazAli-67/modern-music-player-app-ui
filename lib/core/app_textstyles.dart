import 'package:material_ui/material_ui.dart';
import 'package:modern_music_player_app_ui/constants/number_constant.dart';
import 'package:modern_music_player_app_ui/constants/string_const.dart';
import 'package:modern_music_player_app_ui/core/app_colors.dart';

class AppTextStyles {
  static const welcomeTitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: NumberConstant.welcomeTitleSize,
    color: AppColors.white,
  );

  static const welcomeSubtitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w400,
    fontSize: 13,
    color: AppColors.white,
  );

  static const ctaLabel = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 16,
    color: AppColors.white,
  );

  static const greeting = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w400,
    fontSize: 12,
    color: AppColors.mutedWhite,
    height: 16 / 12,
  );

  static const userName = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 18,
    color: AppColors.white,
    height: 18 / 18,
  );

  static const sectionTitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 16,
    color: AppColors.white,
    height: 18 / 16,
  );

  static const seeAll = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w400,
    fontSize: 14,
    color: AppColors.primary,
    height: 20 / 14,
  );

  static const chip = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 14,
    height: 20 / 14,
  );

  static const songTitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 16,
    color: AppColors.white,
    height: 18 / 16,
  );

  static const songSubtitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w400,
    fontSize: 14,
    color: AppColors.mutedWhite,
    height: 16 / 14,
  );

  static const playerTitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w400,
    fontSize: NumberConstant.playerTitleSize,
    color: AppColors.white,
  );

  static const playerArtist = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w400,
    fontSize: 13,
    color: AppColors.white,
  );

  static const timeBadge = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w400,
    fontSize: 8,
    color: AppColors.black,
  );

  static const badgeCount = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 6,
    color: AppColors.white,
    height: 8 / 6,
  );

  static const appBarTitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 16,
    color: AppColors.white,
  );
}
