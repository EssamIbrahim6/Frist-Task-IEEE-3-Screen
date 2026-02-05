import 'package:flutter/material.dart';



class WhatsAppScreenApp extends StatelessWidget {
  const WhatsAppScreenApp ({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const WhatsAppScreen(),
    );
  }
}




class WhatsAppScreen extends StatelessWidget {
  const WhatsAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("WhatsApp"),
      backgroundColor: Colors.green ,
      ),
      body: Column(
        children:  [
        SizedBox(
          height: 70,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              ChatCategoriesBar(title: "All"),
              ChatCategoriesBar(title: "Unread"),
              ChatCategoriesBar(title: "Groups"),
              ChatCategoriesBar(title: "Friends"),
              ChatCategoriesBar(title: "Collage"),
              ChatCategoriesBar(title: "Family"),
              ChatCategoriesBar(title: "Community"),
              ChatCategoriesBar(title: "Work"),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(   
          child: ListView(
            children: [
              Message(
                sender: "Mohamed",
                text: "سلام عليكم يا هندسه",
                time: DateTime.now().subtract(Duration(minutes: 5)),
                avatar: AssetImage("assets/images/photowhathsapp.jpg"),
              ),
              Message(
                sender: "Mohamed",
                text: " هنايلا ياض من هنا مش عايزين عيال",
                time: DateTime.now().subtract(Duration(hours: 1, minutes: 15)),
                avatar: AssetImage("assets/images/photowhathsapp.jpg"),
              ),
              
              Message(
                sender: "Mohamed",
                text: "هنا Flutter يلا ياض من هنا مش عايز  ",
                time: DateTime.now().subtract(Duration(days: 1, hours: 2)),
                avatar: AssetImage("assets/images/photowhathsapp.jpg"),
              ),
              Message(
                sender: "Mohamed",
                text: "هنا Flutter يلا ياض من هنا مش عايز  ",
                time: DateTime.now().subtract(Duration(days: 1, hours: 2)),
                avatar: AssetImage("assets/images/photowhathsapp.jpg"),
              ),
              Message(
                sender: "Mohamed",
               text: "هنا Flutter يلا ياض من هنا مش عايز  ",
                time: DateTime.now().subtract(Duration(days: 1, hours: 2)),
                avatar: AssetImage("assets/images/photowhathsapp.jpg"),
    
              ),
              Message(
                sender: "Mohamed",
               text: "هنا Flutter يلا ياض من هنا مش عايز  ",
                time: DateTime.now().subtract(Duration(days: 1, hours: 2)),
                avatar: AssetImage("assets/images/photowhathsapp.jpg"),
              ),
            Message(
                sender: "Mohamed",
               text: "هنا Flutter يلا ياض من هنا مش عايز  ",
                time: DateTime.now().subtract(Duration(days: 1, hours: 2)),
                avatar: AssetImage("assets/images/photowhathsapp.jpg"),
    
              ),
            Message(
                sender: "Mohamed",
               text: "هنا Flutter يلا ياض من هنا مش عايز  ",
                time: DateTime.now().subtract(Duration(days: 1, hours: 2)),
                avatar: AssetImage("assets/images/photowhathsapp.jpg"),
    
              ),
                Message(
                sender: "Mohamed",
               text: "هنا Flutter يلا ياض من هنا مش عايز  ",
                time: DateTime.now().subtract(Duration(days: 1, hours: 2)),
                avatar: AssetImage("assets/images/photowhathsapp.jpg"),
    
              ),
                Message(
                sender: "Mohamed",
               text: "هنا Flutter يلا ياض من هنا مش عايز  ",
                time: DateTime.now().subtract(Duration(days: 1, hours: 2)),
                avatar: AssetImage("assets/images/photowhathsapp.jpg"),
    
              ),
                Message(
                sender: "Mohamed",
               text: "هنا Flutter يلا ياض من هنا مش عايز  ",
                time: DateTime.now().subtract(Duration(days: 1, hours: 2)),
                avatar: AssetImage("assets/images/photowhathsapp.jpg"),
    
              ),
              
            ],
          ),
        ),




        ],
      ),
    );
  }
}

class ChatCategoriesBar extends StatelessWidget {
  final String title;
  const ChatCategoriesBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 90,
      child: Center(
        child: Text(
          title,
          style: const TextStyle(color: Colors.black, fontSize: 20),
        ),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}



class Message extends StatelessWidget {
  final String sender;
  final String text;
  final DateTime time;
  final ImageProvider? avatar;
  const Message({
    super.key,
    required this.sender,
    required this.text,
    required this.time,
    this.avatar,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 28,
  backgroundImage: avatar,
  child: avatar == null ? const Icon(Icons.person) : null,
  
      ),
      title: Text(sender),
      subtitle: Text(text),
      trailing: Text(
        "${time.hour}:${time.minute.toString().padLeft(2, '0')}",
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
    );
  }
}