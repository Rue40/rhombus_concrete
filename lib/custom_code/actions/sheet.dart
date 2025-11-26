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

import 'package:syncfusion_flutter_xlsio/xlsio.dart';

import 'dart:io';
import 'dart:ui'; // For Color

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_cache_manager/file.dart';
import 'package:path_provider/path_provider.dart';

Future<String?> sheet(
  List<ConcreteCubesRecord>? cubes,
  CubeStruct? cubeone,
) async {
  try {
    // Step 1: Generate the Excel Sheet
    print('Creating workbook...');
    final Workbook workbook = Workbook();
    final Worksheet sheet = workbook.worksheets[0];

    // Add headers to the Excel sheet
    sheet.getRangeByName('A1').setText('Sample Name');
    sheet.getRangeByName('B1').setText('CubeRef');
    sheet.getRangeByName('C1').setText('DateCasted');
    sheet.getRangeByName('D1').setText('DateTested');
    sheet.getRangeByName('E1').setText('AgeDays');
    sheet.getRangeByName('F1').setText('WeightInAirGrams');
    sheet.getRangeByName('G1').setText('DensityKgPerM3');
    sheet.getRangeByName('H1').setText('LoadAtFailureKn');
    sheet.getRangeByName('I1').setText('CompressiveStrengthNmm2');
    sheet.getRangeByName('J1').setText('GradeOfConcrete');
    sheet.getRangeByName('K1').setText('Dimensions');
    sheet.getRangeByName('L1').setText('SlumpMm');
    sheet.getRangeByName('M1').setText('Remarks');
    sheet.getRangeByName('N1').setText('Client Details'); // Last column

    if (cubes == null || cubes.isEmpty) {
      throw Exception('Cubes list is null or empty');
    }

    // Sort cubes by cubeRef
    cubes.sort((a, b) => a.cubeRef.compareTo(b.cubeRef));

    // Populate Excel rows with data from each ConcreteCubesRecord
    for (int i = 0; i < cubes.length; i++) {
      final cube = cubes[i];
      final clientDetailsString = cube.clientdetails
              ?.asMap()
              .entries
              .map((entry) =>
                  '${entry.key + 1} (${entry.value.toString()})') // Add index
              .join(', ') ??
          'N/A';

      sheet
          .getRangeByName('A${i + 2}')
          .setText(cube.sample?.toString() ?? 'N/A');
      sheet
          .getRangeByName('B${i + 2}')
          .setText(cube.cubeRef?.toString() ?? 'N/A');

      // DateCasted
      if (cube.dateCasted != null) {
        sheet.getRangeByName('C${i + 2}').setDateTime(cube.dateCasted!);
        sheet.getRangeByName('C${i + 2}').numberFormat = 'dd/MM/yyyy';
      } else {
        sheet.getRangeByName('C${i + 2}').setText('N/A');
      }

      // DateTested
      if (cube.dateTested != null) {
        sheet.getRangeByName('D${i + 2}').setDateTime(cube.dateTested!);
        sheet.getRangeByName('D${i + 2}').numberFormat = 'dd/MM/yyyy';
      } else {
        sheet.getRangeByName('D${i + 2}').setText('N/A');
      }

      sheet
          .getRangeByName('E${i + 2}')
          .setNumber(cube.ageDays?.toDouble() ?? 0.0);
      sheet
          .getRangeByName('F${i + 2}')
          .setNumber(cube.weightInAirGrams?.toDouble() ?? 0.0);
      sheet
          .getRangeByName('G${i + 2}')
          .setNumber(cube.densityKgPerM3?.toDouble() ?? 0.0);
      sheet
          .getRangeByName('H${i + 2}')
          .setNumber(cube.loadAtFailureKn?.toDouble() ?? 0.0);
      sheet
          .getRangeByName('I${i + 2}')
          .setNumber(cube.compressiveStrengthNmm2?.toDouble() ?? 0.0);
      sheet.getRangeByName('J${i + 2}').setText(cube.gradeOfConcrete ?? 'N/A');
      sheet.getRangeByName('K${i + 2}').setText(cube.dimensions ?? 'N/A');
      sheet
          .getRangeByName('L${i + 2}')
          .setNumber(cube.slumpMm?.toDouble() ?? 0.0);
      sheet.getRangeByName('M${i + 2}').setText(cube.remarks == null
              ? 'N/A' // Case 4: Null input
              : (cube.remarks.toLowerCase() == 'false'
                  ? 'Failed' // Case 1: Input is "false"
                  : (cube.remarks.toLowerCase() == 'true'
                      ? 'Passed' // Case 2: Input is "true"
                      : cube.remarks)) // Case 3: Other non-null input
          );
      // Generate clientDetailsString with only Client, Location, and Castpoint
      // Second declaration (line 116)
      final String clientDetailsStringNew =
          cube.clientdetails?.asMap().entries.map((entry) {
                final client = entry.value.client ?? 'N/A'; // Extract client
                final location =
                    entry.value.location ?? 'N/A'; // Extract location
                final castpoint =
                    entry.value.castpoint ?? 'N/A'; // Extract castpoint
                return '${entry.key + 1} ($client, $location, $castpoint)';
              }).join(', ') ??
              'N/A'; // Handle null clientdetails list

// Use the appropriate variable where needed
      sheet.getRangeByName('N${i + 2}').setText(clientDetailsStringNew);
    }

    // Save the Excel document to a byte array
    print('Saving workbook...');
    final List<int> bytes = workbook.saveAsStream();
    workbook.dispose();

    // Upload to Firebase Storage
    print('Uploading to Firebase Storage...');
    final Uint8List uint8list = Uint8List.fromList(bytes);
    final String timestamp =
        DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    final String filename = 'output_$timestamp.xlsx';
    final Reference storageRef =
        FirebaseStorage.instance.ref().child('excel_files').child(filename);

    final UploadTask uploadTask = storageRef.putData(
      uint8list,
      SettableMetadata(
        contentType:
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      ),
    );

    final TaskSnapshot snapshot = await uploadTask.whenComplete(() => {});
    final String downloadURL = await snapshot.ref.getDownloadURL();

    print('File uploaded successfully: $downloadURL');
    return downloadURL;
  } catch (e, stackTrace) {
    print('An error occurred: $e');
    print('Stack trace: $stackTrace');
    return Future.error('Failed to generate and upload Excel file. Error: $e');
  }
}
