import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_first_flutter/views/widget_tree.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key,required this.title});
  final String title;
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  TextEditingController Emailcontroller = TextEditingController();
  TextEditingController Passwordcontroller = TextEditingController();
  String confirmedEmail = '123';
  String confirmedPassword = '456';
  @override
  void dispose() {
    Emailcontroller.dispose();
    Passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: Center(child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: Column(
              children: [
                Lottie.asset('assets/lotties/Sign up.json'),
                SizedBox(height: 20),
                TextField(
                  controller: Emailcontroller,
                  onEditingComplete: () {
                    setState(() {});
                  },
                  decoration: InputDecoration(
                    hintText: 'Email',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: Passwordcontroller,
                  onEditingComplete: () {
                    setState(() {});
                  },
                  decoration: InputDecoration(
                    hintText: 'Password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                ),
                SizedBox(height: 20.0),
                FilledButton(
                  onPressed: () {
                    onRegisterPressed();
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: Size(double.infinity, 40.0),
                  ),
                  child: Text('Register'),
                ),
              ],
            ),
          ),
        ),)
    );
  }

  void onRegisterPressed() {
    if (confirmedEmail == Emailcontroller.text &&
        confirmedPassword == Passwordcontroller.text) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) {
            return widgetTree();
          },
        ),(route) => false,
      );
    }
    ;
  }
}
