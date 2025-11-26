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

Future<RefIntervalStruct> createcuberefAction(
  int? oldcuberef,
  int? noofcubes,
) async {
  if (oldcuberef == null || noofcubes == null) {
    throw ArgumentError('Input parameters cannot be null');
  }

  // Calculate the new cube reference number
  int newcuberef = oldcuberef + noofcubes;

  // Create and return the RefIntervalStruct with old and new references
  return RefIntervalStruct(oldref: oldcuberef, newref: newcuberef);
}
