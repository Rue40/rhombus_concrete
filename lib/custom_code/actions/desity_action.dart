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

Future<double> desityAction(double? weight) async {
// Ensure weight is provided and valid
  if (weight == null || weight <= 0) {
    throw ArgumentError("Weight must be provided and greater than zero.");
  }

  // Cube dimensions in millimeters
  double sideLength = 150.0; // each side is 150 mm

  // Calculate volume in cubic millimeters
  double volumeMm3 = sideLength * sideLength * sideLength; // mm³

  // Convert volume from mm³ to m³ (1 m³ = 1e9 mm³)
  double volumeM3 = volumeMm3 / 1e9;

  // Convert weight from grams to kilograms
  double weightKg = weight / 1000.0; // grams to kilograms

  // Calculate density
  double density = weightKg / volumeM3; // kg/m³

  // Round density to the nearest whole number
  double roundedDensity = density.roundToDouble();

  return roundedDensity;
}
