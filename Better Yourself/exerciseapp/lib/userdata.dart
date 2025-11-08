import 'package:exerciseapp/signin.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserInformationPage extends StatefulWidget {
  final String email;

  // ignore: use_super_parameters
  const UserInformationPage(this.email, {Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api, no_logic_in_create_state
  _UserInformationPageState createState() => _UserInformationPageState(email);
}

class _UserInformationPageState extends State<UserInformationPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  late String email;

  _UserInformationPageState(this.email);

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    heightController.dispose();
    weightController.dispose();
    super.dispose();
  }
  
  String errorMessage = '';

  Future<void> createData() async {
    try {
      String name = nameController.text;
      String age = ageController.text;
      String height = heightController.text;
      String weight = weightController.text;

      DocumentReference documentReference =
          FirebaseFirestore.instance.collection("userdetails").doc(email);

      Map<String, dynamic> userinfo = {
        "Age": age,
        "Email": email,
        "Height": height,
        "Name": name,
        "Weight": weight
      };

      await documentReference.set(userinfo);

      setState(() {
        ageController.clear();
        heightController.clear();
        nameController.clear();
        weightController.clear();
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Invalid Data';
      }); 
    }
    // ignore: use_build_context_synchronously
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>const signin()));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title:const Text(
            'User Information',
            style: TextStyle(
              color: Colors.black,
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            physics:const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TextField(
                  controller: nameController,
                  decoration:const InputDecoration(
                    labelText: 'Name',
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: ageController,
                  keyboardType: TextInputType.number,
                  decoration:const InputDecoration(
                    labelText: 'Age',
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: heightController,
                  keyboardType: TextInputType.number,
                  decoration:const InputDecoration(
                    labelText: 'Height (cm)',
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: weightController,
                  keyboardType: TextInputType.number,
                  decoration:const InputDecoration(
                    labelText: 'Weight (kg)',
                  ),
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () {
                    createData();
                  },
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.black, 
                      borderRadius: BorderRadius.circular(8.0),                      
                    ),
                    child:const Center(
                      child: Text(
                        'Save',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                Text(
                  errorMessage,
                  style:const TextStyle(color: Colors.red),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
