class StatusModel {
  final String id;
  final String userName;
  final String imageUrl;
  final String statusImage;
  final bool isViewed;
  final bool isOnline;

  StatusModel({
    required this.id,
    required this.userName,
    required this.imageUrl,
    required this.statusImage,
    required this.isViewed,
    this.isOnline = false,
  });
}