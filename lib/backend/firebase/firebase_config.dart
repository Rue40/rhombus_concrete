import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAV2NkHOIeMZQCR1Gk7jq0JHOrJiKx016Q",
            authDomain: "rhombus-25b89.firebaseapp.com",
            projectId: "rhombus-25b89",
            storageBucket: "rhombus-25b89.appspot.com",
            messagingSenderId: "103130116073",
            appId: "1:103130116073:web:d1c658c00cab6b210ae578",
            measurementId: "G-EGW64PHD6E"));
  } else {
    await Firebase.initializeApp();
  }
}
