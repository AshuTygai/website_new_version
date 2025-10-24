import 'package:cloud_firestore/cloud_firestore.dart';

class AddDataCourseUserDetails {
  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  void bookDemo({
    required String userName,
    required String phoneNumber,
    required String occupation,
    required String courseName,
  }) {
    try {
      firebaseFirestore.collection("bookDemoClassData").add({
        "Name": userName,
        "phoneNumber": phoneNumber,
        "occupation": occupation,
        "courseName": courseName,
      });
    } catch (e) {
      print(e);
    }
  }
}

