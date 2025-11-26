import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

int? cubeno(int? old) {
  return old! + 1;
}

int? ageFunction(
  DateTime? date,
  DateTime? date2,
) {
  if (date == null || date2 == null) {
    return null; // or handle null values as appropriate
  }

  // Calculate the difference in days
  Duration difference = date2.difference(date);
  int differenceInDays = difference.inDays;

  return differenceInDays;
}

double densityFunction(double? weight) {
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

double strengthFunction(double? load) {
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

List<String>? checksamples(List<String>? sample) {
  if (sample == null) {
    return null;
  }

  // Use a set to store unique elements
  Set<String> uniqueSamples = Set<String>();

  for (var item in sample) {
    uniqueSamples.add(item);
  }

  // Convert the set back to a list
  List<String> result = uniqueSamples.toList();

  return result;
}

int? tointrefFunction(String? stringtest) {
  if (stringtest == null) {
    throw ArgumentError('stringtest cannot be null');
  }

  // Define a regular expression to find a number at the end of the string preceded by a dash with optional spaces around the dash
  final RegExp regExp = RegExp(r'-\s*(\d+)\s*$');
  // Check for matches
  final Match? match = regExp.firstMatch(stringtest);

  // If a match is found and contains at least one group
  if (match != null && match.groupCount > 0) {
    // Extract the first matched group (the number) and parse it as an integer
    final String numberString = match.group(1)!;
    return int.parse(numberString);
  } else {
    // If no match is found, return null
    return null;
  }
}

double? notestedFunction(
  int? value,
  int? total,
) {
  if (value == null || total == null || total == 0) {
    // Handle cases where `value` or `total` is null or `total` is zero
    return null;
  }

  return value / total.toDouble(); // Convert total to double before division
}

Color? colorFunction(
  Color? colorone,
  Color? colortwo,
  Color? colorthree,
  Color? colorfour,
  Color? colorfive,
  int? indeinlist,
) {
  // Ensure indeinlist is not null
  if (indeinlist == null) return null;

  // Calculate the color index using modulo operation
  int colorIndex = indeinlist % 5;

  // Return the corresponding color based on the index
  switch (colorIndex) {
    case 0:
      return colorone;
    case 1:
      return colortwo;
    case 2:
      return colorthree;
    case 3:
      return colorfour;
    case 4:
      return colorfive;
    default:
      return null; // This should never be reached
  }
}

StrengthStruct? passfailFunction(
  String? grade,
  int? age,
  double? cstrength,
) {
  // Define target strengths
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

  if (grade == null || age == null || cstrength == null) {
    return null; // Return null if any input is null
  }

  // Check if the grade is in the targetStrengths map
  int? baseStrength = targetStrengths[grade];
  if (baseStrength == null) {
    return StrengthStruct(
      cStrength: 0.0, // Set to 0.0 if the grade is invalid
      exStrength: 0.0, // Return 0.0 for exStrength
      isPassed: false,
    );
  }

  // Check if the age is in the agePercentages map
  double? ageMultiplier = agePercentages[age];
  if (ageMultiplier == null) {
    return StrengthStruct(
      cStrength: cstrength,
      exStrength: 0.0, // Return 0.0 if the age is not defined
      isPassed: false,
    );
  }

  // Calculate the new exStrength
  double exStrength = baseStrength * ageMultiplier;

  // Determine if the strength test is passed
  bool isPassed = cstrength >= exStrength;

  return StrengthStruct(
    cStrength: cstrength, // Set cStrength to the input cStrength
    exStrength: exStrength,
    isPassed: isPassed,
  );
}

DateTime? dateFunction(DateTime? currentdate) {
  if (currentdate == null) {
    return null;
  }
  return currentdate.subtract(Duration(days: 31));
}

List<CubeStruct>? newCustomFunction(List<ConcreteCubesRecord>? listofdocs) {
  // Initialize an empty list of CubeStruct
  List<CubeStruct> cubeStructList = [];

  if (listofdocs == null || listofdocs.isEmpty) {
    return cubeStructList; // Return an empty list if input list is null or empty
  }

  // Iterate over each document in the list
  for (var doc in listofdocs) {
    // Directly use clientdetails as the list of SamplenamexStruct
    List<SamplenamexStruct> clientList = doc.clientdetails ?? [];

    // Create a new CubeStruct and populate its fields with data from the Firestore document
    CubeStruct cubeStruct = CubeStruct(
      cubeRef: doc.cubeRef,
      gradeofConcrete: doc.gradeOfConcrete,
      dateTested: doc.dateTested,
      ageDays: doc.ageDays,
      dimensions: doc.dimensions,
      density: doc.densityKgPerM3
          ?.toDouble(), // Assuming density is stored in kg/m3 and converting to int
      load: doc.loadAtFailureKn
          ?.toDouble(), // Assuming load is stored in kN and converting to int
      slumpmm: doc.slumpMm
          ?.toString(), // Assuming slump is stored in mm and converting to string
      datecasted: doc.dateCasted,
      edited: doc.editedby,
      remarks: doc.remarks != null &&
          doc.remarks
              .isNotEmpty, // Assuming remarks is a non-empty string for true
      istested: doc.tested,
      clientlist: clientList, // Use the list of SamplenamexStruct directly
      copressedStrength: doc.compressiveStrengthNmm2,
      expectedStrength:
          null, // This will need to be calculated or set elsewhere
      sample: doc.sample,
      weight: doc.weightInAirGrams
          ?.toDouble(), // Assuming weight is in grams and converting to double
      docref: doc.reference, // Use the DocumentReference
      indexinlist: cubeStructList.length,
    );

    // Add the populated CubeStruct to the list
    cubeStructList.add(cubeStruct);
  }

  // Return the populated list of CubeStruct
  return cubeStructList;
}

int? pageation(
  int? old,
  int? tab,
  int? addby,
  int? max,
) {
  if (old == null || addby == null) {
    return null; // Return null if old or addby is null
  }
  if (old >= max!) {
    return max; // Return max if old is greater than or equal to max
  }
  int newValue = old + addby;
  return newValue > max
      ? max
      : newValue; // Return the new value or max, whichever is smaller
}
