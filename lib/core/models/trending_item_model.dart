class TrendingItemModel {
  final String id;
  final String coverAsset;
  final bool isLiked;

  const TrendingItemModel({
    required this.id,
    required this.coverAsset,
    this.isLiked = false,
  });
}
