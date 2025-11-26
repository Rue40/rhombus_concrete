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

Future<int> ageAction(
  DateTime? datecreated,
  DateTime? datetested,
) async {
  if (datecreated == null || datetested == null) {
    return 0; // or handle null values as appropriate
  }

  Duration difference = datetested.difference(datecreated);
  int ageInDays = difference.inDays;

  return ageInDays;
}
