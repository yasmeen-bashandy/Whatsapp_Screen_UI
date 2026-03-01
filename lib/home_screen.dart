import 'package:flutter/material.dart';
import 'package:whatsapp_screen/message_bubble.dart';
import 'package:whatsapp_screen/message_model.dart';

class HomaScreen extends StatelessWidget {
  const HomaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // color: Color(0xff181818),\
        image: DecorationImage(
          image: AssetImage("assets/images/background_body.png"),
          fit: BoxFit.cover,
          // opacity: 0.08,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        // ================= AppBar =================
        appBar: AppBar(
          // titleTextStyle: TextStyle(color: Color(0xffffffff)),
          // iconTheme: IconThemeData(color: Color(0xffffffff)),
          leading: Icon(Icons.arrow_back_ios_new),
          backgroundColor: Color(0xff168C4B),
          title: Row(
            children: [
              CircleAvatar(
                radius: 18,
                // backgroundColor: Colors.amber,
                backgroundImage: AssetImage("assets/images/photo.jpeg"),
              ),
              SizedBox(width: 10),
              Flexible(child: Text("Yasmeen Ahmed")),
            ],
          ),
          actions: [
            Icon(Icons.call),
            SizedBox(width: 15),
            Icon(Icons.videocam),
            SizedBox(width: 15),
            Icon(Icons.more_vert),
            SizedBox(width: 15),
          ],
        ),

        // ================= BODY =================
        body: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  MessageBubble(
                    message: MessageModel(message: "Hello !", isMe: false),
                  ),
                  MessageBubble(
                    message: MessageModel(message: "Hello !", isMe: true),
                  ),
                  MessageBubble(
                    message: MessageModel(
                      message:
                          "Hey! Have you ever thought about how random moments can sometimes turn into the best memories? ",
                      isMe: false,
                    ),
                  ),
                  MessageBubble(
                    message: MessageModel(
                      message: "Hello!",
                      isMe: false,
                      imageUrl: 'assets/images/route.jpg',
                    ),
                  ),

                  MessageBubble(
                    message: MessageModel(
                      message: "what a Great Content Tp learn Flutter",
                      isMe: true,
                    ),
                  ),
                ],
              ),
            ),

            //=============Input Bar=============
            Container(
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    // ================= TextField ==============
                    child: TextField(
                      style: TextStyle(fontSize: 12),
                      cursorColor: Colors.green,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.camera_alt),
                        suffixIcon: Icon(Icons.send),
                        hintText: "Type a Message ...",
                        hintStyle: TextStyle(color: Colors.grey),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(39),
                          borderSide: BorderSide(color: Colors.green),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(39),
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 5),
                  // ================= CircleAvatar ==============
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff16BC4B),
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(16),
                    ),
                    child: Icon(Icons.mic, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ],
        ),

        // ================= Body =================
      ),
    );
  }
}
