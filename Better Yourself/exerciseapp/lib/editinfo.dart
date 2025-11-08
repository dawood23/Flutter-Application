import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:exerciseapp/stats.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// ignore: camel_case_types
class editInformation extends StatefulWidget {
  final String name,age,weight,height;
  const editInformation(this.name,this.age,this.height,this.weight,{super.key});

  @override
  // ignore: no_logic_in_create_state
  State<editInformation> createState() => _editInformationState(name,age,height,weight);
}

// ignore: camel_case_types
class _editInformationState extends State<editInformation> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  String? email;
  final auth=FirebaseAuth.instance;
  late String name,age,weight,height;
  _editInformationState(this.name,this.age,this.height,this.weight);
  
  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    heightController.dispose();
    weightController.dispose();
    super.dispose();
  }
  String errorMessage='';
  
    Future<void> updateData() async {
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
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>const Stats()));
 
  }

  @override
  Widget build(BuildContext context) {
    final user=auth.currentUser;
    email=user?.email;
    nameController.text=name;
    ageController.text=age;
    heightController.text=height;
    weightController.text=weight;
  

    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title:const Text(
            'Edit Your Information',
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
                    updateData();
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
      );
  }
}