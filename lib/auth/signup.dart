import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:auth/screens/welcome.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmpassword = TextEditingController();

  Future<void> submit() async {
    try {
      if (_password.text == _confirmpassword.text) {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _email.text,
          password: _password.text,
        );
        print("user created successfully");
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => WelcomeScreen()),
        );
      } else {
        print("password and confirm password not matched");
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("appBar")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              controller: _email,
              decoration: InputDecoration(
                label: Text("Email"),
                hint: Text("Enter your email"),
              ),
            ),
            TextField(
              controller: _password,
              decoration: InputDecoration(
                label: Text("Password"),
                hint: Text("Enter your password"),
              ),
            ),
            TextField(
              controller: _confirmpassword,
              decoration: InputDecoration(
                label: Text("Confirm Password"),
                hint: Text("Enter your confirm password"),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                submit();
              },
              child: Text("signup"),
            ),
          ],
        ),
      ),
    );
  }
}
