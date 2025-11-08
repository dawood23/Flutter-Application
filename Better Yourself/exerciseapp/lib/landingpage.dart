import 'package:exerciseapp/signin.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  PageController controller = PageController();
 
   @override
  void initState(){
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
  }
  @override
  void dispose(){
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
    overlays: SystemUiOverlay.values);
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Container(
                width: media.width,
                height: media.height,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      "img/Welcome.png",
                      width: media.width,
                      fit: BoxFit.fitWidth,
                    ),
                    Container(
                      width: media.width,
                      height: 0.1,
                      color: Colors.black,
                    ),
                    SizedBox(height: media.height * 0.03),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Text(
                        "Better Yourself",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 24,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                    SizedBox(height: media.height * 0.01),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Text(
                        "Step into a stronger, fitter, and better version of yourself with Better Yourself - your ultimate fitness companion on the journey to wellness!",
                        style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                    const Spacer(),
                    Center( 
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                        context,
                    MaterialPageRoute(builder: (context) => signin()),
                  );
                  },
                        style: ElevatedButton.styleFrom(
                          primary: Colors.black, // Button color
                          onPrimary: Colors.white, // Text color
                          padding:const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                  child: const Text(
                          'Get Started',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: media.height * 0.25), // Adjust spacing as needed
                  ],
                ),
              ),
            
        ],
      ),
    );
  }
}