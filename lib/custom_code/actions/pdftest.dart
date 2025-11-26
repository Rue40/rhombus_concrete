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
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'dart:typed_data';
import 'package:http/http.dart' as http;

import 'dart:io';

Future<String> pdftest(String? imageurl) async {
  // Add your function code here!
  try {
    // Fixed URL for the image
    const imageUrl =
        'https://firebasestorage.googleapis.com/v0/b/rhombus-25b89.appspot.com/o/imageone.png?alt=media&token=d4856ae3-93c7-4c12-8623-59c4debe7102';

    // Fetch image data from URL
    var response = await http.get(Uri.parse(imageUrl));
    if (response.statusCode != 200) {
      throw Exception(
          'Failed to load image. Status code: ${response.statusCode}');
    }
    var data = response.bodyBytes;

    // Create a new PDF document
    final PdfDocument document = PdfDocument();
    final PdfPage page = document.pages.add();

    // Create a bitmap object.
    PdfBitmap image = PdfBitmap(data);

    // Draw an image to the document.
    page.graphics.drawImage(
        image,
        Rect.fromLTWH(
            0, 0, page.getClientSize().width, page.getClientSize().height));

    // Save the PDF document to bytes
    final List<int> bytes = await document.save();
    document.dispose();

    // Upload the PDF to Firebase Storage
    final storageRef = FirebaseStorage.instance.ref();
    final pdfRef = storageRef
        .child('pdfs/my_document_${DateTime.now().millisecondsSinceEpoch}.pdf');
    final uploadTask = pdfRef.putData(Uint8List.fromList(bytes));

    // Wait for the upload to complete and get the download URL
    final snapshot = await uploadTask.whenComplete(() => {});

    if (snapshot.state == TaskState.success) {
      final downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } else {
      throw Exception('Failed to upload PDF. TaskState: ${snapshot.state}');
    }
  } catch (e) {
    print('Error: $e');
    throw Exception(
        'An error occurred while creating and uploading the PDF: $e');
  }
}
