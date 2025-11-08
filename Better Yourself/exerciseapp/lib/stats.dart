import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:exerciseapp/editinfo.dart';
import 'package:exerciseapp/exercisetypes.dart';
import 'package:exerciseapp/landingpage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Stats extends StatefulWidget {
  const Stats({super.key});

  @override
  State<Stats> createState() => _StatsState();
}

class _StatsState extends State<Stats> {
  int _currentIndex=1;
  final auth=FirebaseAuth.instance;

  void _onIconTapped(int index){
    if (index == 0) {
            Navigator.pushReplacement(
                        context,
                    MaterialPageRoute(builder: (context) => const ExercisesTypeList()),
                  );
    }
    else if(index==2){
      auth.signOut().then((value) => {
                          Navigator.pushReplacement(context, MaterialPageRoute(
                            builder:(context)=>const LandingPage() ))
                        });
    }
    
    setState(() {
      _currentIndex = index;
    });

  }

  @override
  Widget build(BuildContext context) {
    final auth=FirebaseAuth.instance;
    final user=auth.currentUser;
    String? email=user!.email;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.black,
        title:const Text('Profile', style:TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        )),
        
      ),
      
      body: StreamBuilder<DocumentSnapshot>(
  stream: FirebaseFirestore.instance.collection("userdetails").doc(user.email).snapshots(),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    } else if (snapshot.hasError) {
      return const Center(
        child: Text('Error fetching data'),
      );
    } else if (!snapshot.hasData || snapshot.data == null) {
      return const Center(
        child: Text('No data available'),
      );
    } else {
      // ignore: non_constant_identifier_names
      String Weight,Height,Age,Name;
      var check=snapshot.data!.data();
      if(check==null){
       Weight='0';
       Height='0';
       Age='0';
       Name=' ';
      }
      else{  
      var userData = snapshot.data!.data() as Map<String, dynamic>;
           Weight=userData["Weight"];
           Height=userData["Height"];
           Age=userData["Age"];
           Name=userData["Name"];
      }
      
      double height=double.parse(Height);
      double weight=double.parse(Weight);
      height=height/100;
      height=height*height;
      double bmi=weight/height;
      String message='Your BMI is in the Skinny range - You might need to gain some weight';
      Color bmicolor=Colors.blue;
  
      if(bmi>=14 && bmi<=18) {
      bmicolor=const Color.fromARGB(255, 115, 187, 247);
      message='Your BMI is almost in the healthy range - Keep Pushing!';
      }
      else if(bmi>18 && bmi<=19.5){
        bmicolor=Colors.green;
        message='Your BMI is in the healthy range - Keep up the Good Work!';
      }
      else if(bmi>19.5 && bmi<=25){
        bmicolor=Colors.greenAccent;
        message='Your BMI is in the healthy range - Keep up the Good Work!';
      }
      else if(bmi>25 && bmi<=32){
        bmicolor=Colors.deepOrange;
        message='Your BMI is above the healthy range - You might need to lose some weight.';
      }
      else if(bmi>32){
        bmicolor=Colors.red;
        message='Your BMI is in the obese range. You should talk to a healthcare professional about ways to improve your health.';
      }
      bmi=bmi/100;
      return Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
              children: <Widget>[
                const SizedBox(height: 20,),
                
                DisplayData(Name,"Name" ,CupertinoIcons.person),
                const SizedBox(height: 12),
                DisplayData(email!, "Email",CupertinoIcons.mail),
                const SizedBox(height: 12),
                DisplayData(Age, "Age",Icons.cake),
                const SizedBox(height: 12),
                DisplayData('$Height cm', "Height",Icons.height),
                const SizedBox(height: 12),
                DisplayData('$Weight kg',"Weight" ,Icons.line_weight),
        
                const SizedBox(height: 20,),
                
                const SizedBox(height: 20,),

                const Padding(
                  padding: EdgeInsets.only(right: 2),
                  child: Text('BMI',style: 
                  TextStyle(fontSize: 35, fontWeight: FontWeight.bold),),
                ),

                TweenAnimationBuilder(
                  tween: Tween(begin: 0.0,end: bmi), 
                  duration: const Duration(seconds: 3), 
                  builder: (context,value,child){
                  double percentage=(value*100);

                  return Container(
                  width: 200,
                  height: 200,
                  child: Stack(
                    children: [
                      ShaderMask(
                        shaderCallback: (rect){
                          return SweepGradient(
                          colors:[bmicolor,Colors.grey.withAlpha(55)],
                          startAngle: 0.0,
                          endAngle: (3.142*2),
                          stops: [value,value],
                          center: Alignment.center,
                          ).createShader(rect);
                        },
                        child: Container(
                          width: 200,
                          height: 200,
                          decoration:const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Center(
                        child: Container(
                          width: 160,
                          height: 160,
                          decoration:const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              percentage.toStringAsFixed(2),
                              style:const TextStyle(
                                fontSize: 40
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                 );
                  }
                  
                ),
                const SizedBox(height: 10,),
                Text(message,style:const TextStyle(fontSize: 16),),

                const SizedBox(height: 30,),

                GestureDetector(
                  onTap: () => {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: 
                    (context)=>editInformation(Name,Age,Height,Weight)))
                  },
                  child: Container(
                    padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(40),
        
                      ),
                    child:const Text(
                      'Edit Information',
                      style: TextStyle(
                        color: Colors.white,
                         fontSize: 16
                      ),
                    ),
                  ),
                ),                               
              ],
          ),
        ),
      );
    }
  },
),

       bottomNavigationBar: BottomNavigationBar(
        
        backgroundColor: Colors.white, 
         selectedItemColor: Colors.black,
         unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
      
        onTap: _onIconTapped,
        
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            
            icon: Icon(
              Icons.home,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person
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
    );
  }
}

// ignore: non_constant_identifier_names
Widget DisplayData(String data,String Title,IconData icon){
  return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      offset: const Offset(0, 5),
                      color:Colors.grey.withOpacity(.2),
                      spreadRadius: 5,
                      blurRadius: 10
                    )
                  ] 
                ),
                child: ListTile(
                  title:Text(Title),
                  subtitle: Text(data),
                  leading: Icon(icon),
                  tileColor: Colors.white,
                ),
              );
}