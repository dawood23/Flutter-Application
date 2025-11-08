import 'package:exerciseapp/signin.dart';
import 'package:exerciseapp/userdata.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

// ignore: camel_case_types
class signup extends StatefulWidget {
  const signup({super.key});

  @override
  State<signup> createState() => _signupState();
}

// ignore: camel_case_types
class _signupState extends State<signup> {
  final TextEditingController _emailcontroller=TextEditingController();
  final TextEditingController _passwordcontroller=TextEditingController();
  final TextEditingController _confirmPasswordController=TextEditingController();
  
  // ignore: non_constant_identifier_names
  String ErrorMessage='';
 
  // ignore: non_constant_identifier_names
  Future<void> SignUpFirebase() async {
    if(_passwordcontroller.text.trim()==_confirmPasswordController.text.trim()){
    try {
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _emailcontroller.text.trim(),
          password: _passwordcontroller.text.trim(),
          );
          // ignore: use_build_context_synchronously
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>UserInformationPage(_emailcontroller.text.trim())));
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
           ErrorMessage='The password provided is too weak';
        } else if (e.code == 'email-already-in-use') {
          ErrorMessage='The account for this email already exists';
        } else{
          ErrorMessage='${e.message}';
        }
      } 
    }
    else{
          ErrorMessage='Passwords Dont Match'; 

    }
    setState(() {
    });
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
                  const FaIcon(FontAwesomeIcons.running,
                  size: 100,),
            
                  Text('Better Yourself',
                  style: GoogleFonts.bebasNeue(
                    fontSize: 40,
                    fontWeight: FontWeight.bold
                  )
                  ),
                  const SizedBox(height: 10,),
                  const Text(
                     'Start your fitness journey!',
                     style: TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 40,),
            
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
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Email'
                          ),
                        ),
                      ),
                    ),
                  ),
                   
                  const SizedBox(height: 10,),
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
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Password'
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10,),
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
                          controller: _confirmPasswordController,
                          obscureText: true,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Confirm Password'
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15,),
            
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: GestureDetector(
                      onTap: SignUpFirebase,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(12)),
                        child: const Center(
                          child: Text('Sign Up',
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
                  const SizedBox(height: 15,),   
                  Text(ErrorMessage,
                  style: const TextStyle(color: Color.fromARGB(255, 255, 0, 0)),),
                  const SizedBox(height: 15,),

                  Row(
                    mainAxisAlignment:MainAxisAlignment.center,
                    children: [
                      const Text("Already have an account?",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),),
                      GestureDetector(
                        onTap: ()=>{
                          Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>const signin()))
                        },
                        child: const Text(' Sign In',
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
