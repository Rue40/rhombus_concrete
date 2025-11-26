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

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/services.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:http/http.dart' as http;

import 'dart:io';
import 'dart:typed_data';

Future<String?> printAction(
  List<ConcreteCubesRecord>? cubelist,
  String? client,
  String? site,
  String? castpoint,
  String? datecasted,
  String? location,
  String? userName,
  DateTime? dategene,
  String? supervisor,
  String? grade,
) async {
  // Add your function code here!

  // Initialize Firebase
  await Firebase.initializeApp();

  // Create a PDF document
  final pdf = pw.Document();

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4.landscape,
      build: (pw.Context context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            // Header Row
            pw.Row(
              children: [
                // First Logo (Text-Based with Blue Background)
                // First Logo (Text-Based with Blue Background)
                pw.Container(
                  color: PdfColors.blue, // Blue background
                  padding: pw.EdgeInsets.all(10),
                  width: 150, // Set width
                  height: 80, // Set height
                  child: pw.Text(
                    'R\n'
                    'RHOMBUS\n'
                    'CONCRETE', // Text for the first logo
                    style: pw.TextStyle(
                      fontSize: 18,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white, // White text color
                    ),
                  ),
                ),
                pw.Spacer(), // Pushes the second container to the right
                // Second Logo (Text-Based with Blue Background)
                pw.Container(
                  color: PdfColors.blue, // Blue background
                  padding: pw.EdgeInsets.all(10),
                  width: 150, // Set width
                  height: 80, // Set height
                  child: pw.Text(
                    'Head Office & Laboratories: \n'
                    'P.O. Box 15570-00100, Nairobi \n'
                    'Tara Rd-Ridgeways, off Kiambu \n'
                    'Tel: +254 (0) 729-200-900, (0) 705-900-000  \n',
                    style: pw.TextStyle(
                      fontSize: 9.0,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.black, // White text color
                    ),
                  ),
                ),
              ],
            ),
            pw.SizedBox(height: 20),
            // Title
            pw.Text(
              'MATERIAL TESTING & SUPPORT CENTRE',
              style: pw.TextStyle(
                fontSize: 8.8,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),
            // Center-aligned Header Texts
            pw.Align(
              alignment: pw.Alignment.center,
              child: pw.Column(
                children: [
                  pw.Text(
                    'COMPRESSIVE STRENGTH OF CONCRETE',
                    style: pw.TextStyle(
                      fontSize: 14.2,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.Text(
                    'BS EN 12390: Part 3: 2009',
                    style: pw.TextStyle(fontSize: 14.2),
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 20),

            // Client Information
            pw.SizedBox(height: 5),
            pw.Row(
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'Client: ${client ?? 'N/A'}',
                      style: pw.TextStyle(
                          fontSize: 10.9, fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Text(
                      'Date Casted: ${datecasted ?? 'N/A'}',
                      style: pw.TextStyle(
                          fontSize: 10.9, fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Text(
                      'Concrete Class: ${grade ?? 'N/A'}',
                      style: pw.TextStyle(
                          fontSize: 10.9, fontWeight: pw.FontWeight.bold),
                    ),
                  ],
                ),
                pw.Spacer(),
                //pw.SizedBox(width: 20),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'Site: ${site ?? 'N/A'}',
                      style: pw.TextStyle(
                          fontSize: 10.9, fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Text(
                      'County: ${location ?? 'N/A'}',
                      style: pw.TextStyle(
                          fontSize: 10.9, fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Text(
                      'Structure: ${castpoint ?? 'N/A'}',
                      style: pw.TextStyle(
                          fontSize: 10.9, fontWeight: pw.FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
            pw.SizedBox(height: 10),

            // Add the table here
            _generateTable(cubelist),
            // Footer

            pw.SizedBox(height: 10),

            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  'Tested by: $userName ',
                  style: pw.TextStyle(fontSize: 12),
                ),
                pw.Text(
                  'Date Reported: ${DateFormat('dd MMM yyyy').format(DateTime.now())}',
                  style: pw.TextStyle(fontSize: 12),
                ),
                pw.Text(
                  'Checked by: $supervisor',
                  style: pw.TextStyle(fontSize: 12),
                ),
              ],
            ),
            pw.SizedBox(height: 20),
            pw.Text(
              'The results presented above refer to the samples made and tested, by our Technical Team. '
              'Where the Test Specimens are made by others and submitted to our Laboratories, Rhombus Concrete Ltd '
              'take no responsibility for the manufacture of test cubes, unless undertaken by us or, indeed, the quality of the '
              'concrete represented by such. In instances where photocopies of Test Certificates have been produced by a '
              'third party it should be appreciated such documentation cannot be considered as Authentic unless subsequently '
              'certified and franked by the Laboratories Managing Director.',
              style: pw.TextStyle(fontSize: 10, fontStyle: pw.FontStyle.italic),
            ),
          ],
        );
      },
    ),
  );

  // Save PDF to bytes
  final pdfBytes = await pdf.save();

  // Upload to Firebase Storage
  final storageRef =
      FirebaseStorage.instance.ref().child('reports/example.pdf');
  final uploadTask = storageRef.putData(Uint8List.fromList(pdfBytes));
  final snapshot = await uploadTask.whenComplete(() {});

  // Get the download URL
  final downloadUrl = await snapshot.ref.getDownloadURL();

  // Trigger Print Action
  await Printing.layoutPdf(
    onLayout: (PdfPageFormat format) async => pdfBytes,
  );

  return downloadUrl;
}

// Function to download image from URL
Future<Uint8List> _downloadImage() async {
  final response = await http.get(Uri.parse(
      "https://firebasestorage.googleapis.com/v0/b/rhombus-25b89.appspot.com/o/imageone.png?alt=media&token=d4856ae3-93c7-4c12-8623-59c4debe7102"));
  if (response.statusCode == 200) {
    return response.bodyBytes;
  } else {
    throw Exception('Failed to load image');
  }
}

pw.Widget _generateTable(List<ConcreteCubesRecord>? cubelist) {
  final headers = [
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

  final data = cubelist?.map((cube) {
        return [
          (cubelist.indexOf(cube) + 1).toString(), // Item No.
          cube.cubeRef.toString(), // Cube Ref.
          cube.gradeOfConcrete, // Grade of Concrete
          cube.dateTested != null
              ? DateFormat('dd/MM/yyyy').format(cube.dateTested!)
              : '', // Date Tested
          cube.ageDays.toString(), // Age (Days)
          cube.weightInAirGrams.toString(), // Weight in Air (g)
          'N/A', // Weight in Water (Placeholder)
          cube.dimensions, // Dimension Specimens (L×W×H)
          cube.densityKgPerM3.toString(), // Density (kg/m3)
          cube.loadAtFailureKn.toString(), // Load at Failure (KN)
          cube.compressiveStrengthNmm2.toString(), // Comp Strength (N/mm2)
          cube.slumpMm.toString(), // Slump (mm)
          cube.tested ? 'Pass' : 'Fail' // Remarks
        ];
      }).toList() ??
      [];

  return pw.Table.fromTextArray(
    headers: headers,
    data: data,
    cellStyle: pw.TextStyle(fontSize: 7.9),
    headerStyle: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold),
  );
}
