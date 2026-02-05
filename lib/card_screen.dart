import 'package:flutter/material.dart';




class CardScreenApp extends StatelessWidget {
  const CardScreenApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Profile(),
    );
  }
}




class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title:Text("Profile Card Challenge", style: TextStyle(color:Colors.black,fontSize: 24 )),
          backgroundColor: Colors.blue,
          centerTitle: true,
        ),
        body: Center(
          child: Container(
            
            child: Column(
                 children: [
                  SizedBox(height: 25),
                  Stack(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Icon(Icons.person ,color:Colors.white , size: 60 ) ,
                        radius: 50,
                      ),
Positioned(
  child: Container(
  
    
    width: 18,
    height: 18,
    decoration: BoxDecoration(
      color: Colors.green,
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white, width: 2),
    ),
  ),
  bottom: 4,
  right: 4,
),

                    ],
                  ),
SizedBox(height: 20),
Text("Flutter Devloper ", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),),
Text("Writing Code & Building Apps", style: TextStyle(fontSize: 16, color: Colors.grey),),
SizedBox(height: 50),
Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    CircleAvatar(
      child: Icon(Icons.facebook, color: Colors.blue),
      backgroundColor: Colors.blue.shade50,
      ),
    CircleAvatar(child: Icon(Icons.call, color: Colors.green)
    , backgroundColor: Colors.green.shade50,),
     CircleAvatar(child: Icon(Icons.mail, color: Colors.red)
    , backgroundColor: Colors.red.shade50,
    ),
  ],
  
  )



                 ],


            ),
           height: 400,
           width: 300,
           margin: const EdgeInsets.all(12),
           padding: const EdgeInsets.all(16),
           decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.08),
                blurRadius: 14,
                spreadRadius: 2,
                offset: const Offset(0, 2)
              )
            ]
           ),

           
          )
        ),




    );

  }
}
