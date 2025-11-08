import 'package:exerciseapp/exercisetypes.dart';
import 'package:exerciseapp/signup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

// ignore: camel_case_types
class signin extends StatefulWidget {
  const signin({Key? key});

  @override
  State<signin> createState() => _signinState();
}

// ignore: camel_case_types
class _signinState extends State<signin> {
  final TextEditingController _emailcontroller=TextEditingController();
  final TextEditingController _passwordcontroller=TextEditingController();
  // ignore: non_constant_identifier_names
  String ErrorMessage='';
  
  // ignore: non_constant_identifier_names
  Future SignInFirebase() async{
    try{
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: _emailcontroller.text.trim(),
      password: _passwordcontroller.text.trim()
      );
      Navigator.pushReplacement(
        context, MaterialPageRoute(
          builder: (context)=>ExercisesTypeList()
          ),
        );
    } on FirebaseAuthException catch (e) {
                      if (e.code == 'user-not-found') {
                        ErrorMessage = 'No user found for that email.';
                      } else if (e.code == 'wrong-password') {
                        ErrorMessage = 'Wrong password provided for that user.';
                      } else {
                        ErrorMessage = '${e.message}';
                      }
                      setState(() {}); 
  }
  }
  
@override
void dispose(){
  _emailcontroller.dispose();
  _passwordcontroller.dispose();
  super.dispose();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
          
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FaIcon(FontAwesomeIcons.running,
                  size: 100,),
            
                  Text('Better Yourself',
                  style: GoogleFonts.bebasNeue(
                    fontSize: 40,
                    fontWeight: FontWeight.bold
                  )
                  ),
                  SizedBox(height: 10,),
                  Text(
                     'Welcome Back to your fitness journey!',
                     style: TextStyle(fontSize: 20),
                  ),
                  SizedBox(height: 40,),
            
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        border: Border.all(color:Colors.white),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: TextField(
                          controller: _emailcontroller,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Email'
                          ),
                        ),
                      ),
                    ),
                  ),
                   
                  SizedBox(height: 10,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          border: Border.all(color:Colors.white),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: TextField(
                            controller: _passwordcontroller,
                            obscureText: true,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Password'
                            ),
                          ),
                        ),
                      ),
                    ),
                  
                  SizedBox(height: 15,),
            
                  GestureDetector(
                    onTap: SignInFirebase,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(12)),
                        child: Center(
                          child: Text('Sign In',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18
                            ),
                            ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15,),   
                  Text(ErrorMessage,
                  style: TextStyle(color: Color.fromARGB(255, 255, 0, 0)),),
                  SizedBox(height: 15,),
            
                  Row(
                    mainAxisAlignment:MainAxisAlignment.center,
                    children: [
                      Text("Don't have an account?",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),),
                      GestureDetector(
                        onTap: ()=>{
                           Navigator.pushReplacement(
                             context,
                             MaterialPageRoute(builder: (context) => signup()),
                        )
                        },
                        child: Text(' Register Now',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),),
                      )
                    ],
                  )
                ],
              ),
            ),
          )),
      );
  }
}
