import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'dart:async';

class CountdownTimer extends StatefulWidget {
  @override
  _CountdownTimerState createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  int _seconds = 60;
  late Timer _timer;
  bool end = true;
  bool start = true;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_seconds == 60) {
          start = false;
          _seconds--;
        } else if (_seconds > 0 && _seconds != 60) {
          start = false;
          _seconds--;
        } else {
          _timer.cancel();
          end = false;
        }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return end
        ? Column(
            children: [
              Container(
                child: start
                    ? Text(
                        '01:00',
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      )
                    : Text(
                        '00:$_seconds',
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),
              ),
              Container(
                child: MyHomePage(),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SizedBox.fromSize(
                  size: const Size.fromRadius(90),
                  child: Image.asset(
                    'img/running pic.gif',
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ),
            ],
          )
        : Column(
            children: [
              Text(
                'Exercise Completed',
                style: TextStyle(fontSize: 24),
              ),
              SizedBox(
                height: 10,
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox.fromSize(
                  size: const Size.fromRadius(100),
                  child: Image.asset(
                    'img/celebration pic.gif',
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ),
            ],
          );
  }
}

// ignore: camel_case_types
class indivex extends StatefulWidget {
  final int be;
  final String s;
  bool themer;
  indivex(this.be, this.s, this.themer, {super.key});

  @override
  State<indivex> createState() => Fullexercise(be, s, "idk", themer);
}

class Fullexercise extends State<indivex> {
  int be;
  bool themer;
  String s;
  String title;
  Fullexercise(this.be, this.s, this.title, this.themer);
  List ne = [];
  Future<void> readJson2(String s) async {
    final jsondata = await rootBundle.loadString('resources/$s');
    final data = await jsonDecode(jsondata);
    setState(() {
      ne = data["be"];
      title = ne[be]['name'];
      title = "${title[0].toUpperCase()}${title.substring(1)}";
    });
  }

  @override
  void initState() {
    super.initState();
    // Initialization code here
    readJson2(s);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: themer ? Colors.black : Colors.white),
        title: Text(
          '${title}',
          style: const TextStyle(
            color: Color.fromARGB(255, 247, 247, 247),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor:
            themer ? Color.fromARGB(255, 84, 99, 182) : Colors.black,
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
          physics: ScrollPhysics(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                height: 300,
                width: MediaQuery.of(context).size.width,
                // Replace with your image or color
                child: ClipRRect(
                  child: SizedBox.fromSize(
                    size: Size.fromRadius(50),
                    child: Image.asset(
                      '${ne[be]['gifUrl']}',
                      fit: BoxFit.fitWidth,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 50,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Equipment needed: ',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: themer ? Colors.black : Colors.white),
                  ),
                  Text(
                    '${ne[be]['equipment']}'[0].toUpperCase() +
                        '${ne[be]['equipment']}'.substring(1),
                    style: TextStyle(
                        fontWeight: FontWeight.w300,
                        fontSize: 20,
                        color: themer ? Colors.black : Colors.white),
                  )
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Target Muscles: ',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: themer ? Colors.black : Colors.white),
                  ),
                  Text(
                    '${ne[be]['target']}'[0].toUpperCase() +
                        '${ne[be]['target']}'.substring(1),
                    style: TextStyle(
                        fontWeight: FontWeight.w300,
                        fontSize: 20,
                        color: themer ? Colors.black : Colors.white),
                  )
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                width: 200,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => Timer1(ne, be)));
                  },
                  child: Text(
                    'Start',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: themer ? Colors.white : Colors.black,
                        fontSize: 18),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: themer ? Colors.black : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    elevation: 10,
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'Secondary Muscles Targeted: ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: themer ? Colors.black : Colors.white,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: ne[be]['secondaryMuscles'].length,
                itemBuilder: (context, int index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.fromLTRB(30, 0, 0, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              '${index + 1}. ',
                              style: TextStyle(
                                  fontSize: 20,
                                  color: themer ? Colors.black : Colors.white),
                            ),
                            Text(
                              ' ${ne[be]['secondaryMuscles'][index]}'
                                  .toUpperCase(),
                              style: TextStyle(
                                  fontSize: 18,
                                  color: themer ? Colors.black : Colors.white),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      )
                    ],
                  );
                },
              ),
              Text(
                'Instructions',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: themer ? Colors.black : Colors.white,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: ne[be]['instructions'].length,
                itemBuilder: (context, int index) {
                  return Padding(
                    padding: EdgeInsets.fromLTRB(30, 10, 30, 0),
                    child: Column(
                      children: [
                        Text(
                          '${index + 1}. ${ne[be]['instructions'][index]}',
                          style: TextStyle(
                              fontSize: 18,
                              color: themer ? Colors.black : Colors.white),
                        ),
                        SizedBox(
                          height: 10,
                        )
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with TickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    duration: const Duration(seconds: 2),
    vsync: this,
  )..repeat(reverse: true);

  late final Animation<double> _animation = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeIn,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FadeTransition(
          opacity: _animation,
          child: const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              'Keep it up. Great Job!.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }
}

// ignore: must_be_immutable
class Timer1 extends StatefulWidget {
  List ne = [];
  int be;
  Timer1(this.ne, this.be);
  @override
  Timer2 createState() => Timer2(ne, be);
}

class Timer2 extends State<Timer1> {
  List ne = [];
  int be;
  Timer2(this.ne, this.be);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
        title: Text(
          '${ne[be]['name']}',
          style: const TextStyle(
            color: Color.fromARGB(255, 247, 247, 247),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(10.0), // Adjust the value as needed
        ),
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox.fromSize(
                size: const Size.fromRadius(170),
                child: Image.asset(
                  '${ne[be]['gifUrl']}',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Text(
              '${ne[be]['name'][0].toUpperCase()}${ne[be]['name'].substring(1)}',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              child: CountdownTimer(),
            ),
          ],
        ),
      ),
    );
  }
}
