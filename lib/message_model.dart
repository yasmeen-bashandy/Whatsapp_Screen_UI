class MessageModel {
  String message;
  bool isMe;
  String? imageUrl;

  MessageModel({required this.message, required this.isMe, this.imageUrl});
}
