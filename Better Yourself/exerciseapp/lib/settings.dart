import 'package:exerciseapp/exercisetypes.dart';
import 'package:exerciseapp/landingpage.dart';
import 'package:exerciseapp/stats.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserSettings extends StatefulWidget {
  const UserSettings({super.key});

  @override
  State<UserSettings> createState() => _UserSettingsState();
}

class _UserSettingsState extends State<UserSettings> {

  int _currentIndex=2;
  final auth=FirebaseAuth.instance;

  void _onIconTapped(int index){
    if (index == 0) {
            Navigator.push(
                        context,
                    MaterialPageRoute(builder: (context) => const ExercisesTypeList()),
                  );
    }
    else if(index==1){
      Navigator.push(
                        context,
                    MaterialPageRoute(builder: (context) =>const Stats()),
      );
    }
    
    setState(() {
      _currentIndex = index;
    });

  }


  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title:const Text('Settings',
        style: TextStyle(
          fontWeight: FontWeight.w800,
          fontSize: 26  
        ),
        ),
      ),
      body: Container(
        width: media.width,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 20,),
                            
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                     Text('Logout',style: TextStyle(fontSize: 26),),
                     GestureDetector(
                      onTap: () => {
                        auth.signOut().then((value) => {
                          Navigator.push(context, MaterialPageRoute(
                            builder:(context)=>const LandingPage() ))
                        },)

                      },
                      child: Icon(Icons.logout,size: 35,))
                  ],
                                  
                ),
              
            ],
          ),
        ),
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
              Icons.settings,
            ),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}