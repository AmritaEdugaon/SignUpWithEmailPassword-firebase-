import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final formKey=GlobalKey<FormState>();
  var emailController=TextEditingController();
  var passwordController=TextEditingController();

  signIn() async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.toString(),
        password: passwordController.text.toString()
    );
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body:  Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsetsGeometry.all(5),
          children: [
            SizedBox(height: 10,),
            Center(child: Text("Welcome To SignUp"),),
            SizedBox(height: 10,),

            TextFormField(
              controller:emailController ,
              decoration: InputDecoration(hintText: "Enter Your Email",border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
              validator: (value){
                if(value!.isEmpty){
                  return "Enter Your Email";
                }
              },
            ),
            SizedBox(height: 10,),
            TextFormField(
              controller: passwordController,
              decoration: InputDecoration(hintText: "Enter You Password",border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
              validator: (value){
                if(value!.isEmpty){
                  return "Enter Your Password";
                }
              },
            ),
            SizedBox(height: 10,),

            ElevatedButton(onPressed: () {
              if(formKey.currentState!.validate()){
                signIn();
                emailController.clear();
                passwordController.clear();
              }
            }, child: Text("SignIn Now")),
          ],
        ),
      ),
    ));
  }
}
