import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_first_flutter/views/widget_tree.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key,required this.title});
final String title;
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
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
    double widthScreen = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: LayoutBuilder(builder: (context, BoxConstraints constraints) {
            return FractionallySizedBox(widthFactor: widthScreen >500?0.5:1.0,child: Column(
              children: [
                Lottie.asset('assets/lotties/Home 3d illustration.json'),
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
                    onLoginPressed();
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: Size(double.infinity, 40.0),
                  ),
                  child: Text('Login'),
                ),
              ],
            ),);
          },)
        ),
      ),)
    );
  }

  void onLoginPressed() {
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
