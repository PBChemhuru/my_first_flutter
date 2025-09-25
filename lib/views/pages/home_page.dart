import 'package:flutter/material.dart';
import 'package:my_first_flutter/data/constants.dart';
import 'package:my_first_flutter/views/pages/course_page.dart';
import 'package:my_first_flutter/views/widgets/container_widget.dart';
import 'package:my_first_flutter/views/widgets/hero_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context)
  {
    List<String> list = [
      KValue.kaizo,
      KValue.vale,
      KValue.soma,
      KValue.david,
    ];
    return SingleChildScrollView(child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          SizedBox(height:
            10.0,),
          HeroWidget(title: 'Home',nextPage: CoursePage(),),
          SizedBox(height: 5.0,),
          ...List.generate(list.length, (index) {
            return ContainerWidget(title: list.elementAt(index),description: 'Description');
          },)

        ],
      ),
    ),);
  }
}
