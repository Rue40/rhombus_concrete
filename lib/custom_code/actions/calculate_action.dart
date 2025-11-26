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

Future<TestStruct> calculateAction(
  double? weightAir,
  int? load,
  DateTime? daycasted,
  DateTime? datetested,
) async {
  // Check if all necessary parameters are provided
  if (weightAir == null ||
      load == null ||
      daycasted == null ||
      datetested == null) {
    throw Exception('All parameters must be provided');
  }

  // Cube dimensions (assuming 150mm x 150mm x 150mm)
  const double length = 150.0;
  const double width = 150.0;
  const double height = 150.0;

  // Calculate volume in mm³
  double volumeMm3 = length * width * height;

  // Convert volume from mm³ to m³
  double volumeM3 = volumeMm3 * 1e-9;

  // Calculate density in kg/m³
  double density = (weightAir / volumeM3) * 1e-3;

  // Calculate area in mm²
  double areaMm2 = length * width;

  // Convert load from KN to N
  double loadN = load * 1000.0;

  // Calculate compressive strength in N/mm²
  double compressiveStrength = loadN / areaMm2;

  // Calculate age of the cube in days
  int age = datetested.difference(daycasted).inDays;

  // Create and return TestStruct
  return TestStruct(
    density: density,
    strength: compressiveStrength,
    age: age,
  );
}
