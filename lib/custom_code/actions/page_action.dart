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

Future<int> pageAction(
  int old,
  int? tab,
  int addby,
  int max,
) async {
  // Add your function code here!

  if (old >= max) {
    return max; // Return max if old is greater than or equal to max
  }
  int newValue = old + addby;
  return newValue > max
      ? max
      : newValue; // Return the new value or max, whichever is smaller
}
