class UserModel {
  final String name;
  final String greeting;
  final String avatarAsset;
  final int notificationCount;

  const UserModel({
    required this.name,
    required this.greeting,
    required this.avatarAsset,
    this.notificationCount = 0,
  });
}
