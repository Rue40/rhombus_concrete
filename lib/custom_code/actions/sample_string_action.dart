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

Future<int?> sampleStringAction(String? sampledetail) async {
  // Add your function code here!
  if (sampledetail == null) {
    throw ArgumentError('sampledetail cannot be null');
  }

  // Define a regular expression to find a number at the end of the string preceded by a dash with optional spaces around the dash
  final RegExp regExp = RegExp(r'-\s*(\d+)\s*$');
  // Check for matches
  final Match? match = regExp.firstMatch(sampledetail);

  // If a match is found and contains at least one group
  if (match != null && match.groupCount > 0) {
    // Extract the first matched group (the number) and parse it as an integer
    final String numberString = match.group(1)!;
    return int.parse(numberString);
  } else {
    // If no match is found, return null
    return null;
  }
}
