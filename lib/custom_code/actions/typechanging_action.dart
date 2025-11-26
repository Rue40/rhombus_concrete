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

Future<int> typechangingAction(String? cuberef) async {
  if (cuberef == null) {
    throw ArgumentError('Input cuberef cannot be null');
  }

  // Parse the string cuberef into an integer
  int intValue = int.parse(cuberef);

  // Return the parsed integer value
  return intValue;
}
