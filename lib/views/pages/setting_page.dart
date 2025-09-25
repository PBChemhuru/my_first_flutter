import 'package:flutter/material.dart';
import 'package:my_first_flutter/views/pages/expanded_flexible_page.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key,required this.title});

  final String title;
  @override
  State<SettingPage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<SettingPage> {
  TextEditingController controller = TextEditingController();
  bool? ischecked = false;
  bool isSwithced = false;
  double sliderValue = 0.0;
  String? menuItem = 'e1';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title),leading: BackButton(onPressed: () {
        Navigator.pop(context);
      },),),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(

                      duration: Duration(seconds: 5),behavior:SnackBarBehavior.floating,content: Text('Snackbar')));
                },
                child: Text('Snackbar'),
              ),
              Divider(color: Colors.teal,thickness: 2.0, endIndent: 200,),
              ElevatedButton(
                onPressed: () {
                  showDialog(context: context, builder: (context) {
                    return AlertDialog(title: Text('AlertTitle'),actions: [FilledButton(onPressed: () {
                      Navigator.pop(context);
                    }, child: Text('Close'))],content: Text('AlertCONENT'),);
                  },);
                },
                child: Text('Dialogue'),
              ),
              DropdownButton(
                value: menuItem,
                items: [
                  DropdownMenuItem(value: 'e1', child: Text('data1')),
                  DropdownMenuItem(value: 'e2', child: Text('data2')),
                  DropdownMenuItem(value: 'e3', child: Text('data3')),
                ],
                onChanged: (String? value) {
                  setState(() {
                    menuItem = value;
                  });
                },
              ),
              TextField(
                controller: controller,
                onEditingComplete: () {
                  setState(() {});
                },
                decoration: InputDecoration(border: OutlineInputBorder()),
              ),
              Text(controller.text),
              Checkbox(
                tristate: true,
                value: ischecked,
                onChanged: (bool? value) {
                  setState(() {
                    ischecked = value;
                  });
                },
              ),
              CheckboxListTile(
                title: Text('Do you agree?'),
                tristate: true,
                value: ischecked,
                onChanged: (bool? value) {
                  setState(() {
                    ischecked = value;
                  });
                },
              ),
              Switch(
                value: isSwithced,
                onChanged: (bool value) {
                  setState(() {
                    isSwithced = value;
                  });
                },
              ),
              SwitchListTile.adaptive(
                title: Text('Do you agree?'),
                value: isSwithced,
                onChanged: (value) {
                  setState(() {
                    isSwithced = value;
                  });
                },
              ),

              FilledButton(onPressed: () {}, child: Text('Join')),
              TextButton(onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return ExpandedFlexiblePage();
                },));
              }, child: Text('Show flexible and Expanded')),
              ElevatedButton(onPressed: () {}, child: Text('Join')),
              OutlinedButton(onPressed: () {}, child: Text('Join')),
              CloseButton(),
              BackButton(),
              Slider(
                max: 10.0,
                divisions: 10,
                value: sliderValue,
                onChanged: (double value) {
                  setState(() {
                    sliderValue = value;
                  });
                  print(sliderValue);
                },
              ),
              InkWell(
                splashColor: Colors.teal,
                onTap: () {
                  print('kaizo');
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  color: Colors.white12,
                ),
              ),
              GestureDetector(
                onTap: () {
                  print('objec');
                },
                child: Image.asset('assets/images/this.jpeg', height: 50.0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
