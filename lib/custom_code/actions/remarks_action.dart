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

Future<bool> remarksAction(
  double? strength,
  int? age,
  String? grade,
) async {
  // Define target strengths for each grade at 28 days
  Map<String, int> targetStrengths = {
    'C15': 15,
    'C20': 20,
    'C25': 25,
    'C30': 30,
    'C35': 35,
    'C40': 40,
    'C45': 45,
    'C50': 50,
  };

  // Define percentage requirements for different ages
  Map<int, double> agePercentages = {
    3: 0.40,
    7: 0.65,
    14: 0.90,
    21: 0.97,
    28: 1.00,
  };

  if (grade == null || age == null || strength == null) {
    return false; // Return false if any input is null
  }

  // Get the target strength for the given grade
  int? targetStrength = targetStrengths[grade];
  if (targetStrength == null) {
    return false; // Return false if the grade is invalid
  }

  // Get the required percentage for the given age
  double? percentage = agePercentages[age];
  if (percentage == null) {
    return false; // Return false if the age is invalid
  }

  // Calculate the required strength based on age and percentage
  double requiredStrength = targetStrength * percentage;

  // Determine if the measured strength passes or fails
  return strength >= requiredStrength;
}
