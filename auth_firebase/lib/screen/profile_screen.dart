import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final user=FirebaseAuth.instance.currentUser!;

  signOut() async {
    await FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        title: Text("Your Profile"),
        actions: [
          IconButton(onPressed: () {
            showDialog(context: context, builder: (context) {
              return AlertDialog(
                title: Text("Really do You want to SignOut"),
                actions: [
                  TextButton(onPressed: () {
                    signOut();
                  }, child: Text("Yes")),
                  TextButton(onPressed: () {
                    Navigator.pop(context);
                  }, child: Text("No"))
                ],
              );
            },);
          }, icon: Icon(Icons.logout,color: Colors.black,))
        ],
      ),
      body: Column(
        spacing: 5,
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person,color: Colors.black,),
          ),
          Text("Name : ${user.displayName}"),
          Text("Name : ${user.email}"),
        ],
      ),

    ));
  }
}
