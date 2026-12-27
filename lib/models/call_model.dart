class CallModel {
  final String id;
  final String contactName;
  final String imageUrl;
  final String callType;      // 'voice' or 'video'
  final String callDirection; // 'incoming', 'outgoing', 'missed'
  final DateTime time;

  CallModel({
    required this.id,
    required this.contactName,
    required this.imageUrl,
    required this.callType,
    required this.callDirection,
    required this.time,
  });
}