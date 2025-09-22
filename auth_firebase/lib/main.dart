import 'package:auth_firebase/Auth_view/wrapper.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';//for kIsWeb
// kIsWeb ek Flutter ka built-in constant hai jo batata hai ki app web pe chal raha hai.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if(kIsWeb){
    await Firebase.initializeApp(
    options: FirebaseOptions(
        apiKey: "AIzaSyCrwGinJNmE5m6fYh98tQCOH-WmsuwCLhg",
        authDomain: "my-firebase-e0fbc.firebaseapp.com",
        projectId: "my-firebase-e0fbc",
        storageBucket: "my-firebase-e0fbc.firebasestorage.app",
        messagingSenderId: "675501442670",
        appId: "1:675501442670:web:7d62a49a62717f2affc87f",
        measurementId: "G-CDEZ7FXJ9F"
    ),
  );
  }
  else{
    await Firebase.initializeApp();
  }
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Wrapper(),
    );
  }
}
