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

Future<double> strengthAction(double? load) async {
  // Ensure load is provided and valid
  if (load == null || load <= 0) {
    throw ArgumentError("Load must be provided and greater than zero.");
  }

  // Assuming cube size is 150 mm x 150 mm
  double length = 150.0; // mm
  double width = 150.0; // mm

  // Calculate area in square millimeters
  double area = length * width; // mm²

  // Calculate compressive strength in N/mm²
  double strength = (load * 1000.0) / area; // N/mm²

  // Round the strength to two decimal places
  double roundedStrength = double.parse(strength.toStringAsFixed(2));

  return roundedStrength;
}
