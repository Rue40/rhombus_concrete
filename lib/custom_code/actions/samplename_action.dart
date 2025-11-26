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

Future<int> samplenameAction(int? sampleNo) async {
  print('Received sampleNo: $sampleNo');
  if (sampleNo == null) {
    print('Returning: 1');
    return 1; // Start from 1 if sampleNo is null
  } else {
    int newValue = sampleNo + 1;
    print('Returning: $newValue');
    return newValue;
  }
}
