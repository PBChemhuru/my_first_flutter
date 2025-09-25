import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/io_client.dart';
import 'package:my_first_flutter/data/classes/booklet_class.dart';
import 'package:my_first_flutter/views/widgets/container_widget.dart';
import 'package:my_first_flutter/views/widgets/hero_widget.dart';
import 'dart:convert' as convert;
import 'package:http/http.dart' as http;

import '../../data/constants.dart';

class CoursePage extends StatefulWidget {
  const CoursePage({super.key});

  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage> {
  List<Booklet> booklets = [];
  late Future<List<Booklet>> _bookletsFuture;

  @override
  void initState() {
    super.initState();
    _bookletsFuture = getData();
  }

  Future<List<Booklet>> getData() async {
    final ioc = HttpClient()
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
    final client = IOClient(ioc);
    try {
      var url = Uri.https('10.0.2.2:7209', '/getBooklets');
      var response = await client.get(url);
      if (response.statusCode == 200) {
        List jsonList = convert.jsonDecode(response.body);
        List<Booklet> booklets = jsonList
            .map((e) => Booklet.fromJson(e))
            .toList();
        print('Fetched ${booklets.length} booklets.');
        return booklets;
      } else {
        throw Exception('Request failed with status: ${response.statusCode}.');
      }
    } finally {
      client.close();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: FutureBuilder<List<Booklet>>(
          future: _bookletsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (snapshot.hasData) {
              final booklets = snapshot.data!;
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    HeroWidget(title: 'Course'),
                    for (var booklet in booklets)
                      Card(
                        child: Padding(
                          padding: EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                booklet.bookletTitle,
                                style: KTextStyle.titleTealText,
                              ),
                              Text(
                                booklet.bookletDescription,
                                style: KTextStyle.descriptionsTealText,
                              ),
                              Text(
                                booklet.bookletLink,
                                style: KTextStyle.descriptionsTealText,
                              ),
                              Text(
                                booklet.username,
                                style: KTextStyle.descriptionsTealText,
                              ),
                              Image.network(booklet.thumbnail),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              );
            } else {
              return Center(child: Text('No data available'));
            }
          },
        ),
      ),
    );
  }
}
