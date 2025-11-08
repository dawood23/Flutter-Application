import 'package:exerciseapp/landingpage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'stats.dart';
import 'exercisesdesign.dart';


class ThemeManager {
  late SharedPreferences prefs;

  static final ThemeManager _instance = ThemeManager._internal();

  factory ThemeManager() {
    return _instance;
  }

  ThemeManager._internal();

  Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  ThemeData getCurrentTheme(bool isDarkMode) {
    return ThemeData(
      brightness: isDarkMode ? Brightness.dark : Brightness.light,
    );
  }

  Future<void> saveThemePreference(bool isDarkMode) async {
    await prefs.setBool('themePreference', isDarkMode);
  }

  bool loadThemePreference() {
    return prefs.getBool('themePreference') ?? false;
  }
}


class ExercisesTypeList extends StatefulWidget {
  const ExercisesTypeList({super.key});

  @override
  State<ExercisesTypeList> createState() => _ExercisesTypeListState();
}

class _ExercisesTypeListState extends State<ExercisesTypeList> {
  bool themer=true;
  late ThemeManager themeManager;
  final auth = FirebaseAuth.instance;
  int _currentIndex = 0;

  List<String> extype = [
    "back.json",
    "chest.json",
    "lowerarm.json",
    "lowerleg.json",
    "shoulder.json"
  ];

  @override
  void initState() {
    super.initState();
    themeManager = ThemeManager();
    themeManager.init().then((_) {
      setState(() {
        themer = themeManager.loadThemePreference();
      });
    });
  }

  void _onIconTapped(int index) {
    if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Stats()),
      );
    } else if (index == 2) {
      auth.signOut().then((value) => {
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) => const LandingPage()))
          });
    }

    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: themeManager.getCurrentTheme(themer),
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: themer ? Colors.white : Colors.black,
          title: themer
              ? Text(
                  'Choose Exercise',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                )
              : Text(
                  'Choose Exercise',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
          actions: [
            IconButton(
              icon: themer
                  ? Image.asset(
                      'img/light.png',
                    )
                  : Image.asset(
                      'img/night-mode.png',
                      color: Colors.white,
                    ),
              onPressed: () {
                setState(() {
                  themer = !themer;
                  themeManager.saveThemePreference(themer);
                });
              },
            ),
          ],
        ),
        body: Container(
          decoration: themer
              ? BoxDecoration(color: Colors.white)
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
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Container(
              width: media.width,
              child: Column(
                children: [
                  GestureDetector(
                      onTap: () {
                        setState(() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    MyApp2(extype[0], themer)),
                          );
                        });
                      },
                      child: Column(
                        children: [
                          SizedBox(height: media.height * 0.025),
                          Headers(
                              'img/chest.jpg', 'Back Exercises', context, 0.3),
                        ],
                      )),
                  GestureDetector(
                      onTap: () {
                        setState(() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    MyApp2(extype[1], themer)),
                          );
                        });
                      },
                      child: Column(
                        children: [
                          SizedBox(height: media.height * 0.02),
                          Headers('img/Bicep.jpeg', 'Chest Exercises', context,
                              0.3),
                        ],
                      )),
                  GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => MyApp2(extype[2], themer)),
                        );
                      },
                      child: Column(
                        children: [
                          SizedBox(height: media.height * 0.02),
                          Headers('img/Tricep.jpg', 'Lower Arm Exercises',
                              context, 0.3),
                        ],
                      )),
                  GestureDetector(
                      onTap: () {
                        setState(() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    MyApp2(extype[3], themer)),
                          );
                        });
                      },
                      child: Column(
                        children: [
                          SizedBox(height: media.height * 0.02),
                          Headers('img/LowerLeg.jpg', 'Lower Leg Exercises',
                              context, 0.5),
                        ],
                      )),
                  GestureDetector(
                      onTap: () {
                        setState(() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    MyApp2(extype[4], themer)),
                          );
                        });
                      },
                      child: Column(
                        children: [
                          SizedBox(height: media.height * 0.02),
                          Headers('img/shoulder.jpg', 'Shoulder Exercises',
                              context, 0.5),
                        ],
                      )),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: themer ? Colors.white : Colors.black,
          selectedItemColor: themer ? Colors.black : Colors.white,
          unselectedItemColor: Colors.grey,
          currentIndex: _currentIndex,
          onTap: _onIconTapped,
          unselectedLabelStyle: const TextStyle(color: Colors.black),
          selectedLabelStyle: const TextStyle(color: Colors.black),
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(
                Icons.home,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.person,
              ),
              label: 'Profile',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.logout,
              ),
              label: 'Logout',
            ),
          ],
        ),
      ),
    );
  }
}

// ignore: non_constant_identifier_names
Widget Headers(String image, String title, BuildContext context, double opacity) {
  var media = MediaQuery.of(context).size;

  return Container(
      width: media.width - (0.05 * media.width),
      height: media.height * 0.2,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: Colors.black,
          width: 2.0,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: Colors.black.withOpacity(opacity), // Opacity for the dark overlay
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, top: 7),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w800,
                fontFamily: 'Roboto',
              ),
            ),
          ),
        ],
      ),
  );
}

