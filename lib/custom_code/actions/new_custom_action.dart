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

Future<List<CubeStruct>> newCustomAction(
    List<ConcreteCubesRecord>? listofdocs) async {
  // Add your function code here!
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
// Assuming samplename is a single struct and converting to list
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
