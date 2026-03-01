import 'package:flutter/material.dart';
import 'package:whatsapp_screen/message_model.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message});

  final MessageModel message;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: 300),

        margin: EdgeInsets.all(12),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(message.isMe ? 16 : 0),
            topRight: Radius.circular(message.isMe ? 0 : 16),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
          color: message.isMe ? Color(0xff232D36) : Color(0xff168C4B),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Text(
              message.message,
              style: TextStyle(
                fontSize: 16,
                color: Color(0xffFFFFFF),
                fontWeight: FontWeight.w500,
              ),
            ),
            if (message.imageUrl != null) Image.asset(message.imageUrl!),
          ],
        ),
      ),
    );
  }
}
