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

import 'dart:convert';

import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_cache_manager/file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http; // Import http package 7

import 'package:syncfusion_flutter_xlsio/xlsio.dart';

import 'dart:typed_data';
import 'package:intl/intl.dart';

// Import Firebase Database packages
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';

Future<String?> clientsheet(
  List<ConcreteCubesRecord>? cubes,
  String? client,
  String? site,
  String? castpoint,
  String? grade,
  DateTime? datecasted,
  String? editedby,
  DateTime? datenow,
  String? checkedby,
) async {
  // Add your function code here!
  try {
    // Initialize a new workbook and get the first worksheet
    final Workbook workbook = Workbook();
    final Worksheet sheet = workbook.worksheets[0];

// Add the new header section with contact information
    final String contactInfo = 'Head Office & Laboratories: \n'
        'P.O. Box 15570-00100, Nairobi \n'
        'Tara Rd-Ridgeways, off Kiambu \n'
        'Tel: +254 (0) 729-200-900, (0) 705-900-000  \n';

    // Create the style for contact info
    final Style contactStyle = workbook.styles.add('contactStyle');
    contactStyle.bold = true;
    contactStyle.fontColor = '#000000'; // black font color
    contactStyle.backColor = '#1c4494'; // Blue background color
    contactStyle.fontSize = 10;
    contactStyle.wrapText = true; // Enable text wrapping

    contactStyle.hAlign = HAlignType.right; // Align text to the left
    contactStyle.vAlign = VAlignType.center;

    // Merge cells for contact information and set text
    sheet.getRangeByName('K1:N4').merge();
    sheet.getRangeByName('K1').setText(contactInfo);
    sheet.getRangeByName('K1').cellStyle = contactStyle;

// Add the new Logo 1 section with contact information
    final String cotactInfo = 'R\n'
        'RHOMBUS\n'
        'CONCRETE';

    final Style cotactStyle = workbook.styles.add('cotactStyle');
    cotactStyle.fontSize = 10;
    cotactStyle.bold = true;
    cotactStyle.fontName = 'Wide Latin'; // Set the font to Wide Latin
    cotactStyle.fontColor = '#FFFFFF'; // White font color
    cotactStyle.backColor = '#1C4494'; // Blue background color
    cotactStyle.wrapText = true; // Enable text wrapping

// Center the text horizontally and vertically
    cotactStyle.hAlign = HAlignType.center;
    cotactStyle.vAlign = VAlignType.center;

// Merge cells for contact information and set text for logo 1
    sheet.getRangeByName('C2:E4').merge();
    sheet.getRangeByName('C2').setText(cotactInfo);
    sheet.getRangeByName('C2').cellStyle = cotactStyle;

    // Add blank rows for spacing
    sheet.getRangeByName('B5:F5').merge();
    sheet.getRangeByName('B6:F6').merge();

    // Set the main header text and merge cells
    sheet.getRangeByName('B7:F7').merge();
    sheet.getRangeByName('B7').setText('MATERIAL TESTING & SUPPORT CENTRE');
    sheet.getRangeByName('B8:F8').merge();
    sheet.getRangeByName('B8').setText('COMPRESSIVE STRENGTH TEST REPORT');
    sheet.getRangeByName('B9:F9').merge();
    sheet.getRangeByName('B9').setText('BS EN 12390: Part 3: 2009');

    // Set the header style
    final Style mainHeaderStyle = workbook.styles.add('mainHeaderStyle');
    mainHeaderStyle.fontSize = 14;
    mainHeaderStyle.bold = true;
    sheet.getRangeByName('B7:F9').cellStyle = mainHeaderStyle;

    // Add another row for spacing
    sheet.getRangeByName('B10:F10').merge();

    // Section 4: updating client information section

    // Define client information section
    sheet.getRangeByName('B11').setText('Client:');
    sheet.getRangeByName('B12').setText('Date Casted:');
    sheet.getRangeByName('B13').setText('Concrete Class:');

    sheet.getRangeByName('G11').setText('Site:');
    sheet.getRangeByName('G12').setText('County:');

    // Update the client information section
    sheet.getRangeByName('C11').setText(client ?? "Client name from import");
    sheet.getRangeByName('C12').setText(datecasted != null
        ? DateFormat('dd/MM/yyyy').format(datecasted)
        : "Date casted from import");
    sheet.getRangeByName('C13').setText(grade ?? "Concrete class from import");

    sheet.getRangeByName('H11').setText(site ?? "Site from import");
    sheet.getRangeByName('H12').setText("KIAMBU"); // Can leave as is for now

    // Section 6: Add spacing before table headers
    sheet.getRangeByName('B14:F14').merge();

    // Define table headers
    final List<String> headers = [
      'Item No.',
      'Cube Ref.',
      'Grade of Concrete (N/mm2)',
      'Date Tested',
      'Age (Days)',
      'Weight in Air (g)',
      'Weight in Water',
      'Dimension Specimens (L×W×H)',
      'Density (kg/m3)',
      'Load at Failure (KN)',
      'Comp Strength (N/mm2)',
      'Slump (mm)',
      'Remarks'
    ];

    // Set header style
    final Style tableHeaderStyle = workbook.styles.add('tableHeaderStyle');
    tableHeaderStyle.fontSize = 12;
    tableHeaderStyle.bold = true;
    tableHeaderStyle.hAlign = HAlignType.center;
    tableHeaderStyle.backColor = '#1C4494'; // Blue background color
    tableHeaderStyle.fontColor = '#FFFFFF'; // White font color

    // Set headers in row 15 with appropriate width
    for (int i = 0; i < headers.length; i++) {
      final Range headerCell = sheet.getRangeByIndex(15, i + 2);
      headerCell.setText(headers[i]);
      headerCell.cellStyle = tableHeaderStyle;
      headerCell.columnWidth = 10; // Adjust width as needed
    }

    // Add spacing before data rows
    sheet.getRangeByName('B16:F16').merge();

    // Define global style for table cells
    final Style dataStyle = workbook.styles.add('dataStyle');
    dataStyle.hAlign = HAlignType.center;
    dataStyle.vAlign = VAlignType.center;

    // Define global style for borders
    final Style borderStyle = workbook.styles.add('borderStyle');
    borderStyle.borders.all.lineStyle = LineStyle.thick;
    borderStyle.borders.all.color = '#000000'; // Black border color

    // SECTION 7: Populate Excel rows with data from each ConcreteCubesRecord
    if (cubes != null) {
      for (int i = 0; i < cubes.length; i++) {
        final cube = cubes[i];

        // Populate row data starting from row 17
        for (int j = 0; j < 13; j++) {
          final Range cell = sheet.getRangeByIndex(i + 17, j + 2);
          cell.cellStyle = dataStyle;
          cell.cellStyle = borderStyle; // Apply border style to all cells
        }

        sheet
            .getRangeByIndex(i + 17, 2)
            .setText((i + 1).toString()); // Item No.
        sheet
            .getRangeByIndex(i + 17, 3)
            .setText(cube.cubeRef.toString()); // Cube Ref.
        sheet
            .getRangeByIndex(i + 17, 4)
            .setText(cube.gradeOfConcrete); // Grade of Concrete
        if (cube.dateTested != null) {
          sheet
              .getRangeByIndex(i + 17, 5)
              .setDateTime(cube.dateTested!); // Date Tested
          sheet.getRangeByIndex(i + 17, 5).numberFormat = 'dd/MM/yyyy';
        }
        sheet
            .getRangeByIndex(i + 17, 6)
            .setNumber(cube.ageDays.toDouble()); // Age (Days)
        sheet
            .getRangeByIndex(i + 17, 7)
            .setNumber(cube.weightInAirGrams.toDouble()); // Weight in Air (g)
        sheet
            .getRangeByIndex(i + 17, 8)
            .setText('N/A'); // Weight in Water (Placeholder)
        sheet
            .getRangeByIndex(i + 17, 9)
            .setText(cube.dimensions); // Dimension Specimens (L×W×H)
        sheet
            .getRangeByIndex(i + 17, 10)
            .setNumber(cube.densityKgPerM3.toDouble()); // Density (kg/m3)
        sheet
            .getRangeByIndex(i + 17, 11)
            .setNumber(cube.loadAtFailureKn.toDouble()); // Load at Failure (KN)
        sheet.getRangeByIndex(i + 17, 12).setNumber(
            cube.compressiveStrengthNmm2.toDouble()); // Comp Strength (N/mm2)
        sheet
            .getRangeByIndex(i + 17, 13)
            .setNumber(cube.slumpMm.toDouble()); // Slump (mm)
        sheet
            .getRangeByIndex(i + 17, 14)
            .setText(cube.tested ? 'Tested' : 'Untested'); // Remarks
      }

      // Apply thick outer border to the table
      final Range tableRange =
          sheet.getRangeByName('B15:N${16 + cubes.length}');
      tableRange.cellStyle = borderStyle;

      // Add spacing before the conclusion section
      final int footerRow = 17 + cubes.length;
      sheet.getRangeByName('B${footerRow}:F${footerRow}').merge();

      // Add conclusion text after data entries
      sheet
          .getRangeByIndex(footerRow + 1, 2)
          .setText("Tested by:"); // Column B for "Tested by"
      sheet
          .getRangeByIndex(footerRow + 1, 3)
          .setText(editedby ?? ""); // Column C for the value of "Tested by"

      sheet
          .getRangeByIndex(footerRow + 1, 7)
          .setText("Date Reported:"); // Column G for "Date Reported"
      sheet.getRangeByIndex(footerRow + 1, 8).setText(
          datenow?.toLocal().toString().split(' ')[0] ??
              ""); // Column H for the date value

      sheet
          .getRangeByIndex(footerRow + 1, 12)
          .setText("Checked by:"); // Column L for "Checked by"
      sheet
          .getRangeByIndex(footerRow + 1, 13)
          .setText(checkedby ?? ""); // Column M for the value of "Checked by"
      ;

      // Apply style to conclusion text
      final Style conclusionStyle = workbook.styles.add('conclusionStyle');
      conclusionStyle.fontSize = 10;
      conclusionStyle.bold = true;

      sheet.getRangeByIndex(footerRow + 1, 2).cellStyle = conclusionStyle;
      sheet.getRangeByIndex(footerRow + 1, 10).cellStyle = conclusionStyle;
      sheet.getRangeByIndex(footerRow + 1, 12).cellStyle = conclusionStyle;

      // Add spacing before footer
      sheet
          .getRangeByIndex(footerRow + 2, 2)
          .setText(''); // Blank row for spacing

      // Footer style and merging
      final Style footerStyle = workbook.styles.add('footerStyle');
      footerStyle.italic = true;
      footerStyle.wrapText = true; // Enable text wrapping
      footerStyle.hAlign = HAlignType.left;
      footerStyle.vAlign = VAlignType.top;

      // Merge and apply footer style
      sheet.getRangeByName('B${footerRow + 3}:N${footerRow + 7}').merge();
      sheet.getRangeByName('B${footerRow + 3}').setText(
          'The results presented above refer to the samples made and tested, by our Technical Team. Where the Test Specimens are made by others and submitted to our Laboratories, Rhombus Concrete Ltd take no responsibility for the manufacture of test cubes, unless undertaken by us.\n'
          'NB: Specific gravity of water = 1000kg/m³');
      sheet.getRangeByName('B${footerRow + 3}').cellStyle = footerStyle;
    }

    // Save the workbook as bytes
    final List<int> bytes = workbook.saveAsStream();
    workbook.dispose(); // Dispose of the workbook to free resources

    // Create a Uint8List from the bytes for upload
    final Uint8List uint8list = Uint8List.fromList(bytes);

    // Generate a unique filename using the current timestamp
    final String timestamp =
        DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    final String filename = 'output_$timestamp.xlsx';

    // Get a reference to the Firebase storage folder 'ClientExcelSheet'
    final Reference storageRef =
        FirebaseStorage.instance.ref().child('ClientExcelSheet');

    // List all existing files and delete them before saving the new file
    final ListResult existingFiles = await storageRef.listAll();
    for (final Reference ref in existingFiles.items) {
      await ref.delete();
    }

    // Upload the Excel file to Firebase Storage
    final UploadTask uploadTask = storageRef.child(filename).putData(
          uint8list,
          SettableMetadata(
              contentType:
                  'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'),
        );

    // Wait for the upload to complete and get the download URL
    final TaskSnapshot snapshot = await uploadTask.whenComplete(() => {});
    final String downloadURL = await snapshot.ref.getDownloadURL();

    // Return the download URL
    return downloadURL;
  } catch (e) {
    // Handle any errors that occur during the process
    print('An error occurred: $e');
    throw Exception('Failed to upload and get download URL');
  }
}
