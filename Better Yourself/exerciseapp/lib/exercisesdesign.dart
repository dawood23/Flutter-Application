import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'dart:async';
import 'package:auto_height_grid_view/auto_height_grid_view.dart';
import 'indivex.dart';

// ignore: must_be_immutable
class MyApp2 extends StatefulWidget {
  final String s;
  MyApp2(this.s, this.themer);
  bool themer;
  @override
  State<MyApp2> createState() => _MyHomePageState2(s, 'idk', themer);
}

class _MyHomePageState2 extends State<MyApp2> {
  final String s;
  _MyHomePageState2(this.s, this.title, this.themer);
  List be = [];
  Future<void> readJson2(String s) async {
    final jsondata = await rootBundle.loadString('resources/$s');
    final data = await jsonDecode(jsondata);
    setState(() {
      be = data["be"];
      title = be[0]['bodyPart'];
      title = "${title[0].toUpperCase()}${title.substring(1)}";
    });
  }

  String title;

  @override
  void initState() {
    super.initState();
    // Initialization code here
    readJson2(s);
  }

  bool themer;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${title} Exercises',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: themer ? Colors.black : Colors.white),
        backgroundColor:
            themer ? Color.fromARGB(255, 84, 99, 182) : Colors.black,
      ),
      body: Container(
        decoration: themer
            ? BoxDecoration(
                color: Colors.white,
              )
            : BoxDecoration(
                color: Color(0xFF130F40), // Equivalent to #130f40 in Flutter
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  stops: [0, 0.74],
                  colors: [
                    Color(0xFF130F40), // Equivalent to #130f40 in Flutter
                    Color(0xFF000000), // Equivalent to #000000 in Flutter
                  ],
                ),
              ),
        child: AutoHeightGridView(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 2,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(12),
            itemCount: be.length,
            shrinkWrap: true,
            builder: (BuildContext context, int index) {
              return ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: 300.0,
                  minWidth: 150,
                ),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => indivex(index, s, themer)));
                  },
                  child: Card(
                    elevation: 30,
                    shadowColor: Color.fromARGB(255, 14, 13, 13),
                    color: themer
                        ? const Color.fromARGB(255, 84, 99, 182)
                        : Color(0xFF0F0F0F),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(12)),
                          child: SizedBox.fromSize(
                            size: const Size.fromRadius(110),
                            child: Image.asset(
                              '${be[index]['gifUrl']}',
                              fit: BoxFit.fitHeight,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 45,
                                child: Text(
                                  '${be[index]['name']}'[0].toUpperCase() +
                                      '${be[index]['name']}'.substring(1),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              Text(
                                '${be[index]['equipment']}'[0].toUpperCase() +
                                    '${be[index]['equipment']}'.substring(1),
                                style: const TextStyle(
                                  color: Color.fromARGB(255, 244, 244, 244),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                              Text(
                                '${be[index]['target']}'[0].toUpperCase() +
                                    '${be[index]['target']}'.substring(1),
                                style: TextStyle(
                                  color: themer
                                      ? Color.fromARGB(255, 24, 24, 24)
                                      : Colors.grey,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w200,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
      ),
    );
  }
}