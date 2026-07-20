import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MaterialApp(
      home: MyApp(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.amber[500],
      ),
    ),
  );
}

class Student {
  String stdName = '';
  String stdID = '';
  String programID = '';
  double stdGPA = 0.0;

  Student(this.stdName, this.stdID, this.programID, this.stdGPA);
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController idController = TextEditingController();
  final TextEditingController programController = TextEditingController();
  final TextEditingController gpaController = TextEditingController();
  final TextEditingController controller = TextEditingController();
  final _studentList = <Student>[];
  String currentDocId = '';

  String stdName = '';
  String stdID = '';
  String programID = '';
  double stdGPA = 0.0;

  getStudentName(String name) {
    stdName = name;
  }

  getStudentID(String id) {
    stdID = id;
  }

  getStudyProgramID(String pid) {
    programID = pid;
  }

  getStudentCGPA(String result) {
    stdGPA = double.tryParse(result) ?? 0.0;
  }

  bool isAdding = false;

  void _create(Student student) async {
    final String title = nameController.text.trim();

    if (title.isEmpty || isAdding) {
      return;
    }

    setState(() {
      isAdding = true;
    });

    try {
      await FirebaseFirestore.instance.collection('students').add({
        'stdName': student.stdName,
        'stdID': student.stdID,
        'programID': student.programID,
        'stdGPA': student.stdGPA,
      });
    } finally {
      setState(() {
        isAdding = false;
      });
      nameController.clear();
      idController.clear();
      programController.clear();
      gpaController.clear();
    }
  }

  void _update(Student student) async {
    try {
      await FirebaseFirestore.instance
          .collection('students')
          .doc(currentDocId)
          .update({
            'stdName': student.stdName,
            'stdID': student.stdID,
            'programID': student.programID,
            'stdGPA': student.stdGPA,
          });
    } 
    finally {
      nameController.clear();
      idController.clear();
      programController.clear();
      gpaController.clear();

      setState(() {
        currentDocId = '';
        stdName = '';
        stdID = '';
        programID = '';
        stdGPA = 0.0;
      });
    }
  }

  void _delete() async {
    try {
      await FirebaseFirestore.instance
          .collection('students')
          .doc(currentDocId)
          .delete();
      
    } finally {
      nameController.clear();
      idController.clear();
      programController.clear();
      gpaController.clear();
      
      setState(() {
        currentDocId = ''; 
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('CRUD App (YES!! Firebase)'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(12.0),
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                style: simpleTextStyle(),
                decoration: textFieldInputDecoration(
                  'Name',
                  Icon(Icons.account_circle_outlined),
                ),
                onChanged: (String name) {
                  setState(() {
                    getStudentName(name);
                  });
                },
              ),
              SizedBox(height: 10.0),
              TextFormField(
                controller: idController,
                style: simpleTextStyle(),
                decoration: textFieldInputDecoration(
                  'Student ID',
                  Icon(Icons.perm_identity_outlined),
                ),
                onChanged: (String sID) {
                  getStudentID(sID);
                },
              ),
              SizedBox(height: 10.0),
              TextFormField(
                controller: programController,
                style: simpleTextStyle(),
                decoration: textFieldInputDecoration(
                  'Study Program ID',
                  Icon(Icons.school_outlined),
                ),
                onChanged: (String pID) {
                  getStudyProgramID(pID);
                },
              ),
              SizedBox(height: 10.0),
              TextFormField(
                controller: gpaController,
                style: simpleTextStyle(),
                decoration: textFieldInputDecoration(
                  'CGPA',
                  Icon(Icons.confirmation_number_outlined),
                ),
                onChanged: (String gpa) {
                  getStudentCGPA(gpa);
                },
              ),
              SizedBox(height: 15.0),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 15.0),
                        elevation: 8.0,
                        backgroundColor: Colors.grey,
                        shape: raisedButtonBorder(),
                      ),
                      onPressed: () {
                        _create(Student(stdName, stdID, programID, stdGPA));
                      },
                      child: Text(
                        'Create',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 15.0),
                        elevation: 8.0,
                        backgroundColor: Colors.grey,
                        shape: raisedButtonBorder(),
                      ),
                      onPressed: () {
                        print("Read: $stdName, $stdID, $programID, $stdGPA");
                      },
                      child: Text(
                        'Read',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 15.0),
                        backgroundColor: Colors.grey,
                        elevation: 8.0,
                        shape: raisedButtonBorder(),
                      ),
                      onPressed: () {
                        Student updatedStudent = Student(
                          nameController.text.trim(),
                          idController.text.trim(),
                          programController.text.trim(),
                          double.tryParse(gpaController.text.trim()) ?? 0.0,
                        );
                        _update(updatedStudent);
                      },
                      child: Text(
                        'Update',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 15.0),
                        elevation: 8.0,
                        backgroundColor: Colors.grey,
                        shape: raisedButtonBorder(),
                      ),
                      onPressed: () {
                        _delete();
                      },
                      child: Text(
                        'Delete',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Divider(thickness: 1.0, height: 25.0, color: Colors.green),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Name',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Student ID',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Program ID',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'CGPA',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.0),
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('students')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Padding(
                      padding: EdgeInsets.all(20.0),
                      child: CircularProgressIndicator(),
                    );
                  }
                  if (snapshot.hasError ||
                      !snapshot.hasData ||
                      snapshot.data!.docs.isEmpty) {
                    return Padding(
                      padding: EdgeInsets.all(20.0),
                      child: Text(
                        '등록된 학생 데이터가 없습니다.',
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          color: Colors.grey,
                        ),
                      ),
                    );
                  }
                  return ListView.builder(
                    shrinkWrap: true,
                    
                    itemCount: snapshot.data!.docs.length,
                    itemBuilder: (context, index) {
                      var makelist = snapshot.data!.docs[index];

                      return ListView.builder(
                        shrinkWrap: true,
                        itemCount: snapshot.data!.docs.length,
                        itemBuilder: (context, index) {
                          var doc = snapshot.data!.docs[index];

                          return InkWell(
                            onTap: () {
                              currentDocId = doc.id;
                              nameController.text =
                                  doc['stdName']?.toString() ?? '';
                              idController.text =
                                  doc['stdID']?.toString() ?? '';
                              programController.text =
                                  doc['programID']?.toString() ?? '';
                              gpaController.text =
                                  doc['stdGPA']?.toString() ?? '';
                              setState(() {
                                stdName = nameController.text;
                                stdID = idController.text;
                                programID = programController.text;
                                stdGPA =
                                    double.tryParse(gpaController.text) ?? 0.0;
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8.0,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      doc['stdName']?.toString() ?? '',
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      doc['stdID']?.toString() ?? '',
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      doc['programID']?.toString() ?? '',
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      doc['stdGPA']?.toString() ?? '',
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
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

InputDecoration textFieldInputDecoration(String labelText, Icon iconType) {
  return InputDecoration(
    fillColor: Colors.grey.withOpacity(0.1),
    filled: true,
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(20.0)),
      borderSide: BorderSide(
        color: const Color.fromARGB(255, 176, 154, 216),
        width: 2.0,
      ),
    ),
    prefixIcon: iconType,
    labelText: labelText,
    labelStyle: TextStyle(fontSize: 16.0),
  );
}

TextStyle simpleTextStyle() {
  return TextStyle(fontSize: 17.0);
}

RoundedRectangleBorder raisedButtonBorder() {
  return RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0));
}
