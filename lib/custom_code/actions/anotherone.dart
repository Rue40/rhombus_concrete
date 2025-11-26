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

Future<int> anotherone(int? oldref) async {
  // Check if oldref is null, return 1 if it is, otherwise return oldref + 1
  if (oldref == null) {
    return 1;
  } else {
    return oldref + 1;
  }
}
