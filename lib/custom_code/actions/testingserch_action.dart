// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/grenx_main/grenx_main_theme.dart';
import '/grenx_main/grenx_main_util.dart';
import 'index.dart'; // Imports other custom actions
import '/grenx_main/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<List<String>> testingserchAction(ConcreteCubesRecord? doc) async {
  // Initialize an empty list to hold the sample strings
  List<String> sampleStrings = [];

  // Get the collection reference
  CollectionReference collectionRef =
      FirebaseFirestore.instance.collection('concreteCubes');

  // Get all documents in the collection
  QuerySnapshot querySnapshot = await collectionRef.get();

  // Iterate through each document in the collection
  for (QueryDocumentSnapshot docSnapshot in querySnapshot.docs) {
    // Extract the value of the field called "samplestring"
    String sampleString = docSnapshot.get('samplestring');

    // Add the value to the list
    sampleStrings.add(sampleString);
  }

  // Return the list of sample strings
  return sampleStrings;
}
